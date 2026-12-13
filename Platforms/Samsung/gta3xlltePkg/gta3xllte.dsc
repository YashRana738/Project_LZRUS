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
  PLATFORM_NAME                  = gta3xllte
  PLATFORM_GUID                  = F54E121F-3F08-4971-9860-56892E7E78CB
  PLATFORM_VERSION               = 0.1
  DSC_SPECIFICATION              = 0x00010005
  OUTPUT_DIRECTORY               = Build/gta3xlltePkg
  SUPPORTED_ARCHITECTURES        = AARCH64
  BUILD_TARGETS                  = RELEASE|DEBUG
  SKUID_IDENTIFIER               = DEFAULT
  FLASH_DEFINITION               = gta3xlltePkg/gta3xllte.fdf
  USE_CUSTOM_DISPLAY_DRIVER      = 0

!include S5E7885Pkg/S5E7885Pkg.dsc.inc

[PcdsFixedAtBuild]
  #
  # DDR Memory
  #
  gArmTokenSpaceGuid.PcdSystemMemoryBase|0x80000000

  #
  # UEFI Stack
  #
  gArmPlatformTokenSpaceGuid.PcdCPUCoresStackBase|0x8F400000
  gArmPlatformTokenSpaceGuid.PcdCPUCorePrimaryStackSize|0x40000

  #
  # SMBIOS
  #
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemManufacturer|"Samsung"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemModel|"Galaxy Tab A 10.1 (2019)"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"gta3xllte"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"Galaxy_A_10_1_2019_gta3xllte"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"Galaxy Tab A 10.1 (2019)"

  #
  # Simple Frame Buffer
  #
  gLzrusPkgTokenSpaceGuid.PcdFrameBufferWidth|1200
  gLzrusPkgTokenSpaceGuid.PcdFrameBufferHeight|1920
  gLzrusPkgTokenSpaceGuid.PcdFrameBufferColorDepth|32

[LibraryClasses]
  #
  # Memory Libraries
  #
  MemoryMapLib|gta3xlltePkg/Library/MemoryMapLib/MemoryMapLib.inf

  #
  # Input Libraries
  #
  KeypadDeviceLib|gta3xlltePkg/Library/KeypadDeviceLib/KeypadDeviceLib.inf

[Components]
  #
  # ACPI Tables
  #
  gta3xllte/AcpiTables.inf

  #
  # Input
  #
  LzrusPkg/Drivers/KeypadDxe/KeypadDxe.inf
  LzrusPkg/Drivers/KeypadDeviceDxe/KeypadDeviceDxe.inf
