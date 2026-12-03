/*
 * SPDX-FileCopyrightText: The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

#define LOG_TAG "fpsnav"

#include <aidl/com/motorola/hardware/biometric/fingerprint/IMotoFpsNavigate.h>
#include <android-base/logging.h>
#include <android/binder_manager.h>
#include <android/binder_process.h>

#include <string>

using aidl::com::motorola::hardware::biometric::fingerprint::IMotoFpsNavigate;

int main() {
    ABinderProcess_setThreadPoolMaxThreadCount(0);

    const std::string instance = std::string(IMotoFpsNavigate::descriptor) + "/default";
    auto navigation = IMotoFpsNavigate::fromBinder(
            ndk::SpAIBinder(AServiceManager_waitForService(instance.c_str())));
    if (navigation == nullptr) {
        LOG(ERROR) << "Failed to get " << instance;
        return 1;
    }

    // In key event mode, uinput-fpc reports swipes as navigation keys.
    constexpr int32_t kModeKeyEvent = 1;
    bool enabled = false;
    const auto status = navigation->setFpsNavigationMode(kModeKeyEvent, &enabled);
    if (!status.isOk()) {
        LOG(ERROR) << "Failed to set fingerprint navigation mode: " << status.getDescription();
        return 1;
    }
    if (!enabled) {
        LOG(ERROR) << "Fingerprint HAL rejected key event mode";
        return 1;
    }

    LOG(INFO) << "Fingerprint navigation enabled";
    return 0;
}
