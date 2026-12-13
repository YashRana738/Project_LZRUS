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
  PLATFORM_NAME                  = miatoll
  PLATFORM_GUID                  = 3BFFEB18-3948-4022-888F-608530C61CDD
  PLATFORM_VERSION               = 0.1
  DSC_SPECIFICATION              = 0x00010005
  OUTPUT_DIRECTORY               = Build/miatollPkg
  SUPPORTED_ARCHITECTURES        = AARCH64
  BUILD_TARGETS                  = RELEASE|DEBUG
  SKUID_IDENTIFIER               = DEFAULT
  FLASH_DEFINITION               = miatollPkg/miatoll.fdf
  USE_CUSTOM_DISPLAY_DRIVER      = 1

!include RennellPkg/RennellPkg.dsc.inc

[PcdsFixedAtBuild]
  #
  # DDR Memory
  #
  gArmTokenSpaceGuid.PcdSystemMemoryBase|0x80000000

  #
  # UEFI Stack
  #
  gArmPlatformTokenSpaceGuid.PcdCPUCoresStackBase|0x9FF90000
  gArmPlatformTokenSpaceGuid.PcdCPUCorePrimaryStackSize|0x40000

  #
  # SMBIOS
  #
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemManufacturer|"Xiaomi"
!if $(DEVICE_MODEL) == 0
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemModel|"Redmi Note 9S"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"curtana"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"M2003J6A1G"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"J6A1G"
!elseif $(DEVICE_MODEL) == 1
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemModel|"Redmi Note 9 Pro India"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"curtana"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"M2003J6A1I"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"J6A1I"
!elseif $(DEVICE_MODEL) == 2
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemModel|"Redmi Note 10 Lite"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"curtana"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"M2002F4LG"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"F4LG"
!elseif $(DEVICE_MODEL) == 3
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemModel|"Redmi Note 9 Pro Global"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"joyeuse"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"M2003J6B2G"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"J6B2G"
!elseif $(DEVICE_MODEL) == 4
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemModel|"Redmi Note 9 Pro Max"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"excalibur"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"M2003J6B1I"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"J6B1I"
!elseif $(DEVICE_MODEL) == 5
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemModel|"POCO M2 Pro"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"gram"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"M2003J6CI"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"J6CI"
!endif

  #
  # Simple Frame Buffer
  #
  gLzrusPkgTokenSpaceGuid.PcdFrameBufferWidth|1080
  gLzrusPkgTokenSpaceGuid.PcdFrameBufferHeight|2400
  gLzrusPkgTokenSpaceGuid.PcdFrameBufferColorDepth|32

  #
  # Platform PEI
  #
  gQcomPkgTokenSpaceGuid.PcdPlatformType|"WP"

[LibraryClasses]
  #
  # Memory Libraries
  #
  MemoryMapLib|miatollPkg/Library/MemoryMapLib/MemoryMapLib.inf

  #
  # QCOM Libraries
  #
  ConfigurationMapLib|miatollPkg/Library/ConfigurationMapLib/ConfigurationMapLib.inf

[Components]
  #
  # ACPI Tables
  #
  miatoll/AcpiTables.inf
