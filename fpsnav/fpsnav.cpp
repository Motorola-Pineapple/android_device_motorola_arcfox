/*
 * SPDX-FileCopyrightText: The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

/*
 * Puts the FPC fingerprint HAL into key-event navigation mode.
 *
 * In this mode the HAL reports swipes on the side fingerprint sensor through
 * the "uinput-fpc" input device as KEYCODE_SYSTEM_NAVIGATION_UP/DOWN, which
 * the framework uses for the "Swipe fingerprint for notifications" gesture.
 * Whether the gesture does anything is controlled by the framework setting.
 */

#define LOG_TAG "fpsnav"

#include <android-base/logging.h>
#include <android/binder_auto_utils.h>
#include <android/binder_ibinder.h>
#include <android/binder_manager.h>
#include <android/binder_parcel.h>
#include <android/binder_process.h>

namespace {

constexpr char kDescriptor[] = "com.motorola.hardware.biometric.fingerprint.IMotoFpsNavigate";
constexpr char kInstance[] =
        "com.motorola.hardware.biometric.fingerprint.IMotoFpsNavigate/default";

// IMotoFpsNavigate transactions:
//   1 registerFpsNavigationCallback
//   2 unregisterFpsNavigationCallback
//   3 setFpsNavigationMode(int mode) -> boolean
//   4 isFpsNavigationSupport(int mode) -> boolean
//   5 getFpsNavigationCapability(int) -> int
//   6 getFpsNavigationCurrentMode() -> int
constexpr transaction_code_t kSetFpsNavigationMode = FIRST_CALL_TRANSACTION + 2;

// 0: disabled, 1: key events via uinput, 2/3: callback based modes
constexpr int32_t kModeKeyEvent = 1;

void* onCreate(void*) {
    return nullptr;
}

void onDestroy(void*) {}

binder_status_t onTransact(AIBinder*, transaction_code_t, const AParcel*, AParcel*) {
    return STATUS_UNKNOWN_TRANSACTION;
}

bool setNavigationMode(AIBinder* binder, int32_t mode) {
    ndk::ScopedAParcel in;
    binder_status_t status = AIBinder_prepareTransaction(binder, in.getR());
    if (status != STATUS_OK) {
        LOG(ERROR) << "prepareTransaction failed: " << status;
        return false;
    }

    status = AParcel_writeInt32(in.get(), mode);
    if (status != STATUS_OK) {
        LOG(ERROR) << "writeInt32 failed: " << status;
        return false;
    }

    ndk::ScopedAParcel out;
    status = AIBinder_transact(binder, kSetFpsNavigationMode, in.getR(), out.getR(), 0);
    if (status != STATUS_OK) {
        LOG(ERROR) << "transact failed: " << status;
        return false;
    }

    ndk::ScopedAStatus remoteStatus;
    status = AParcel_readStatusHeader(out.get(), remoteStatus.getR());
    if (status != STATUS_OK || !remoteStatus.isOk()) {
        LOG(ERROR) << "setFpsNavigationMode failed: " << status << " "
                   << remoteStatus.getDescription();
        return false;
    }

    bool result = false;
    status = AParcel_readBool(out.get(), &result);
    if (status != STATUS_OK) {
        LOG(ERROR) << "readBool failed: " << status;
        return false;
    }

    return result;
}

}  // namespace

int main() {
    ABinderProcess_setThreadPoolMaxThreadCount(0);

    AIBinder_Class* clazz = AIBinder_Class_define(kDescriptor, onCreate, onDestroy, onTransact);
    if (clazz == nullptr) {
        LOG(ERROR) << "Failed to define binder class";
        return 1;
    }

    ndk::SpAIBinder binder(AServiceManager_waitForService(kInstance));
    if (binder.get() == nullptr) {
        LOG(ERROR) << "Failed to get " << kInstance;
        return 1;
    }

    if (!AIBinder_associateClass(binder.get(), clazz)) {
        LOG(ERROR) << "Interface descriptor mismatch for " << kInstance;
        return 1;
    }

    if (!setNavigationMode(binder.get(), kModeKeyEvent)) {
        LOG(ERROR) << "Failed to enable fingerprint navigation";
        return 1;
    }

    LOG(INFO) << "Fingerprint navigation enabled";
    return 0;
}
