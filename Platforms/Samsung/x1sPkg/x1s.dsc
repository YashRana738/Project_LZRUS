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
  PLATFORM_NAME                  = x1s
  PLATFORM_GUID                  = FFFA8AF8-0C7A-4240-A68F-4F3611DB3547
  PLATFORM_VERSION               = 0.1
  DSC_SPECIFICATION              = 0x00010005
  OUTPUT_DIRECTORY               = Build/x1sPkg
  SUPPORTED_ARCHITECTURES        = AARCH64
  BUILD_TARGETS                  = RELEASE|DEBUG
  SKUID_IDENTIFIER               = DEFAULT
  FLASH_DEFINITION               = x1sPkg/x1s.fdf
  USE_CUSTOM_DISPLAY_DRIVER      = 0

!include S5E9830Pkg/S5E9830Pkg.dsc.inc

[PcdsFixedAtBuild]
  #
  # DDR Memory
  #
  gArmTokenSpaceGuid.PcdSystemMemoryBase|0x80000000

  #
  # UEFI Stack
  #
  gArmPlatformTokenSpaceGuid.PcdCPUCoresStackBase|0xEBE00000
  gArmPlatformTokenSpaceGuid.PcdCPUCorePrimaryStackSize|0x40000

  #
  # SMBIOS
  #
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemManufacturer|"Samsung"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemModel|"Galaxy S20 5G"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"x1s"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"Galaxy_S20_5G_x1s"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"Galaxy S20 5G"

  #
  # Simple Frame Buffer
  #
  gLzrusPkgTokenSpaceGuid.PcdFrameBufferWidth|1440
  gLzrusPkgTokenSpaceGuid.PcdFrameBufferHeight|3200
  gLzrusPkgTokenSpaceGuid.PcdFrameBufferColorDepth|32

[LibraryClasses]
  #
  # Memory Libraries
  #
  MemoryMapLib|x1sPkg/Library/MemoryMapLib/MemoryMapLib.inf

  #
  # Input Libraries
  #
  KeypadDeviceLib|x1sPkg/Library/KeypadDeviceLib/KeypadDeviceLib.inf

[Components]
  #
  # ACPI Tables
  #
  x1s/AcpiTables.inf

  #
  # Input
  #
  LzrusPkg/Drivers/KeypadDxe/KeypadDxe.inf
  LzrusPkg/Drivers/KeypadDeviceDxe/KeypadDeviceDxe.inf
