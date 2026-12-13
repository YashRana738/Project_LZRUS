##
#  Copyright (c) 2011 - 2022, ARM Limited. All rights reserved.
#  Copyright (c) 2014, Linaro Limited. All rights reserved.
#  Copyright (c) 2015 - 2020, Intel Corporation. All rights reserved.
#  Copyright (c) 2018, Bingxing Wang. All rights reserved.
#  Copyright (c) Microsoft Corporation.
#
#  SPDX-License-Identifier: BSD-2-Clause-Patent
##

################################################################################
#
# Defines Section - statements that will be processed to create a Makefile.
#
################################################################################
[Defines]
  PLATFORM_NAME                  = a850lc
  PLATFORM_GUID                  = A5B08F10-DBEB-42C6-A445-D31EC260A38A
  PLATFORM_VERSION               = 0.1
  DSC_SPECIFICATION              = 0x00010005
  OUTPUT_DIRECTORY               = Build/a850lcPkg
  SUPPORTED_ARCHITECTURES        = AARCH64
  BUILD_TARGETS                  = RELEASE|DEBUG
  SKUID_IDENTIFIER               = DEFAULT
  FLASH_DEFINITION               = a850lcPkg/a850lc.fdf
  USE_CUSTOM_DISPLAY_DRIVER      = 0

  #
  # 0 = MT6735
  # 1 = MT8735
  #
  SOC_TYPE                       = 1

!include MT6735Pkg/MT6735Pkg.dsc.inc

[PcdsFixedAtBuild]
  #
  # DDR Memory
  #
  gArmTokenSpaceGuid.PcdSystemMemoryBase|0x40000000

  #
  # UEFI Stack
  #
  gArmPlatformTokenSpaceGuid.PcdCPUCoresStackBase|0x40000000
  gArmPlatformTokenSpaceGuid.PcdCPUCorePrimaryStackSize|0x40000

  #
  # SMBIOS
  #
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemManufacturer|"Lenovo"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemModel|"TAB 2 A8-50LC"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"a850lc"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"Lenovo_TAB2_A850LC"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"Lenovo TAB 2 A8-50LC"

  #
  # Simple Frame Buffer
  #
  gLzrusPkgTokenSpaceGuid.PcdFrameBufferWidth|800
  gLzrusPkgTokenSpaceGuid.PcdFrameBufferHeight|1280
  gLzrusPkgTokenSpaceGuid.PcdFrameBufferColorDepth|32

[LibraryClasses]
  #
  # Memory Libraries
  #
  MemoryMapLib|a850lcPkg/Library/MemoryMapLib/MemoryMapLib.inf

  #
  # Input Libraries
  #
  KeypadDeviceLib|a850lcPkg/Library/KeypadDeviceLib/KeypadDeviceLib.inf

[Components]
  #
  # ACPI Tables
  #
  #a850lc/AcpiTables.inf

  #
  # Input
  #
  LzrusPkg/Drivers/KeypadDxe/KeypadDxe.inf
  LzrusPkg/Drivers/KeypadDeviceDxe/KeypadDeviceDxe.inf
