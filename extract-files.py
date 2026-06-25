#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: 2025 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

from extract_utils.extract import extract_fns_user_type
from extract_utils.extract_star import (
    extract_star_firmware,
    star_firmware_regex,
)
from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.fixups_lib import lib_fixups
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'device/motorola/sm8650-common',
    'vendor/motorola/sm8650-common',
    'hardware/motorola',
    'hardware/qcom-caf/sm8650',
    'vendor/qcom/opensource/commonsys-intf/display',
]

blob_fixups: blob_fixups_user_type = {
    'vendor/bin/hw/android.hardware.biometrics.fingerprint-service.fpc': blob_fixup()
        .replace_needed('android.hardware.biometrics.common-V3-ndk', 'android.hardware.biometrics.common-V4-ndk')
        .replace_needed('android.hardware.biometrics.fingerprint-V3-ndk', 'android.hardware.biometrics.fingerprint-V4-ndk'),
    'vendor/lib64/libmot_chi_desktop_helper.so': blob_fixup()
        .add_needed('libgui_buffer_shim_vendor.so'),
    'vendor/lib64/libcamera2ndk_vendor.so': blob_fixup()
        .replace_needed('android.frameworks.cameraservice.device-V1-ndk', 'android.frameworks.cameraservice.device-V3-ndk')
        .replace_needed('android.frameworks.cameraservice.service-V1-ndk', 'android.frameworks.cameraservice.service-V3-ndk'),
    (
        'vendor/lib64/hw/camera.qcom.so',
        'vendor/lib64/hw/camera.qcom.sm8650.so',
        'vendor/lib64/hw/com.qti.chi.offline.so',
        'vendor/lib64/libipebpsstriping.so',
        'vendor/lib64/libipebpsstriping170.so',
        'vendor/lib64/libipebpsstriping480.so',
        'vendor/lib64/com.qti.feature2.generic.so',
        'vendor/lib64/camera/components/com.vidhance.node.gme.so',
        'vendor/lib64/camera/components/com.vidhance.node.preview.so',
        'vendor/lib64/camera/components/com.vidhance.node.video.so',
        'vendor/lib64/libcommonchiutils.so',
        'vendor/lib64/libopestriping.so',
        'vendor/lib64/libisphwsetting.so',
        'vendor/lib64/libubifocus.so',
        'vendor/lib64/libjpege.so',
        'vendor/lib64/libcamxifestriping.so',
        'vendor/lib64/libcamxhwnodecontext.so',
        'vendor/lib64/libcamxncsdatafactory.so',
        'vendor/lib64/camera/components/libcamxevainterface.so',
        'vendor/lib64/com.qti.qseeutils.so',
        'vendor/lib64/libchifeature2.so',
        'vendor/lib64/hw/com.qti.chi.override.so',
        'vendor/lib64/libcamximageformatutils.so',
        'vendor/lib64/libhme.so',
        'vendor/lib64/libmfec.so',
        'vendor/lib64/libtfestriping.so',
        'vendor/lib64/libmmcamera_cac.so',
        'vendor/lib64/libmmcamera_mfnr.so',
        'vendor/lib64/libmmcamera_mfnr_t4.so',
        'vendor/lib64/libmmcamera_lscv35.so',
        'vendor/lib64/libmmcamera_bestats.so',
        'vendor/lib64/libmmcamera_pdpc.so',
        'vendor/lib64/libmctfengine_stub.so',
        'vendor/lib64/com.qti.camx.chiiqutils.so',
        'vendor/lib64/com.qti.feature2.rt.so',
        'vendor/lib64/com.qti.feature2.arcoffline.so',
        'vendor/lib64/com.qti.feature2.serializer.so',
        'vendor/lib64/com.qti.feature2.hdr.so',
        'vendor/lib64/com.qti.feature2.mfsr.so',
        'vendor/lib64/com.qti.feature2.ml.so',
        'vendor/lib64/com.qti.feature2.derivedoffline.so',
        'vendor/lib64/com.qti.feature2.gs.sm8650.so',
        'vendor/lib64/com.qti.feature2.rawhdr.so',
        'vendor/lib64/com.qti.feature2.demux.so',
        'vendor/lib64/com.qti.feature2.arcrawpro.so',
        'vendor/lib64/com.qti.feature2.fusion.so',
        'vendor/lib64/com.qti.feature2.memcpy.so',
        'vendor/lib64/com.qti.feature2.afbrckt.so',
        'vendor/lib64/com.qti.feature2.swmf.so',
        'vendor/lib64/com.qti.feature2.anchorsync.so',
        'vendor/lib64/com.qti.feature2.stub.so',
        'vendor/lib64/com.qti.feature2.mux.so',
        'vendor/lib64/com.qti.feature2.rtmcx.so',
        'vendor/lib64/com.qti.feature2.mcreprocrt.so',
        'vendor/lib64/com.qti.feature2.metadataserializer.so',
        'vendor/lib64/com.qti.feature2.statsregeneration.so',
        'vendor/lib64/com.qti.feature2.qcfa.so',
        'vendor/lib64/com.qti.feature2.realtimeserializer.so',
        'vendor/lib64/com.qti.chiusecaseselector.so',
        'vendor/lib64/com.qualcomm.mcx.distortionmapper.so',
        'vendor/lib64/com.qualcomm.mcx.linearmapper.so',
        'vendor/lib64/com.qualcomm.mcx.nonlinearmapper.so',
        'vendor/lib64/com.qualcomm.mcx.policy.mfl.so',
        'vendor/lib64/com.qualcomm.qti.mcx.usecase.extension.so',
        'vendor/lib64/camera/com.qti.ois.mot_dw9784.so',
        'vendor/lib64/camera/com.qti.sensor.mot_s5kgn8.so',
        'vendor/lib64/camera/com.qti.sensor.mot_ov32b40.so',
        'vendor/lib64/camera/com.mot.eeprom.mot_gt24p64e_ov32b40_eeprom.so',
        'vendor/lib64/camera/com.mot.eeprom.mot_gt24p128f_s5kjn5_eeprom.so',
        'vendor/lib64/camera/com.mot.eeprom.mot_gt24p128f_s5kgn8_eeprom.so',
        'vendor/lib64/camera/com.mot.eeprom.mot_gt24p128f_s5kjn1_eeprom.so',
        'vendor/lib64/camera/com.mot.eeprom.mot_gt24p128f_s5kjn1_cli_eeprom.so',
        'vendor/lib64/camera/com.qti.sensor.mot_s5kjn1.so',
        'vendor/lib64/camera/com.qti.sensor.mot_s5kjn5.so',
        'vendor/lib64/camera/com.qti.sensor.mot_s5kjn5_cli.so',
        'vendor/lib64/camera/com.qti.sensor.mot_s5kgn8_cli.so',
        'vendor/lib64/camera/com.qti.sensor.mot_s5kjn1_cli.so',
        'vendor/lib64/camera/com.mot.eeprom.mot_gt24p128f_s5kgn8_cli_eeprom.so',
        'vendor/lib64/camera/com.mot.eeprom.mot_gt24p128f_s5kjn5_cli_eeprom.so',
        'vendor/lib64/camera/com.qti.stats.cnndriver.so',
        'vendor/lib64/camera/components/com.qti.stats.cnndriver.so',
        'vendor/lib64/camera/components/libdepthmapwrapper_itof.so',
        'vendor/lib64/camera/components/libdepthmapwrapper_secure.so',
        'vendor/lib64/camera/components/com.qti.node.aon.so',
        'vendor/lib64/camera/components/com.qti.node.dewarp.so',
        'vendor/lib64/camera/components/com.qti.node.hdr10phist.so',
        'vendor/lib64/camera/components/com.qti.node.swec.so',
        'vendor/lib64/camera/components/com.qti.node.eisv3.so',
        'vendor/lib64/camera/components/com.qti.node.eisv2.so',
        'vendor/lib64/camera/components/com.qti.node.ml.so',
        'vendor/lib64/camera/components/com.qti.node.seg.so',
        'vendor/lib64/camera/components/com.qti.node.depth.so',
        'vendor/lib64/camera/components/com.qti.node.depthprovider.so',
        'vendor/lib64/camera/components/com.qti.node.itofpreprocess.so',
        'vendor/lib64/camera/components/com.qti.node.evadepth.so',
        'vendor/lib64/camera/components/com.qti.node.gme.so',
        'vendor/lib64/camera/components/com.qti.node.gyrornn.so',
        'vendor/lib64/camera/components/com.qti.node.mlinference.so',
        'vendor/lib64/camera/components/com.qti.node.swregistration.so',
        'vendor/lib64/camera/components/com.qti.node.hdr10pgen.so',
        'vendor/lib64/vendor.qti.hardware.camera.aon-service-impl.so',
        'vendor/lib64/vendor.qti.hardware.camera.postproc@1.0-service-impl.so',
        'vendor/lib64/vendor.qti.hardware.camera.offlinecamera-service-impl.so',
        'vendor/lib64/libcamerapostproc.so',
        'vendor/lib64/libarccamerapostproc_aidl.so',
    ): blob_fixup()
        .replace_needed('android.hardware.graphics.allocator-V1-ndk', 'android.hardware.graphics.allocator-V2-ndk'),
}

extract_fns: extract_fns_user_type = {
    star_firmware_regex: extract_star_firmware,
}

module = ExtractUtilsModule(
    'arcfox',
    'motorola',
    blob_fixups=blob_fixups,
    lib_fixups=lib_fixups,
    namespace_imports=namespace_imports,
    extract_fns=extract_fns,
)

if __name__ == '__main__':
    utils = ExtractUtils.device(module)
    utils.run()
