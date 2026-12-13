##
#
#  Copyright (c) 2011 - 2022, ARM Limited. All rights reserved.
#  Copyright (c) 2014, Linaro Limited. All rights reserved.
#  Copyright (c) 2015 - 2020, Intel Corporation. All rights reserved.
#  Copyright (c) 2018, Bingxing Wang. All rights reserved.
#  Copyright (c) Microsoft Corporation.
#
#  SPDX-License-Identifier: BSD-2-Clause-Patent
#
##

################################################################################
#
# Defines Section - statements that will be processed to create a Makefile.
#
################################################################################
[Defines]
  PLATFORM_NAME                  = senna_bc
  PLATFORM_GUID                  = BD3BCA2B-A77C-41CA-9A19-52CBFAFABD82
  PLATFORM_VERSION               = 0.1
  DSC_SPECIFICATION              = 0x00010005
  OUTPUT_DIRECTORY               = Build/senna_bcPkg
  SUPPORTED_ARCHITECTURES        = AARCH64
  BUILD_TARGETS                  = RELEASE|DEBUG
  SKUID_IDENTIFIER               = DEFAULT
  FLASH_DEFINITION               = senna_bcPkg/senna_bc.fdf
  USE_CUSTOM_DISPLAY_DRIVER      = 0

  #
  # 0 = SM8475
  # 1 = SM8475    (Overclocked)
  # 2 = SM7475-AB
  #
  SOC_TYPE                       = 0

!include PalimaPkg/PalimaPkg.dsc.inc

[PcdsFixedAtBuild]
  #
  # DDR Memory
  #
  gArmTokenSpaceGuid.PcdSystemMemoryBase|0x80000000

  #
  # UEFI Stack
  #
  gArmPlatformTokenSpaceGuid.PcdCPUCoresStackBase|0xA760D000
  gArmPlatformTokenSpaceGuid.PcdCPUCorePrimaryStackSize|0x40000

  #
  # SMBIOS
  #
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemManufacturer|"Realme"
!if $(DEVICE_MODEL) == 0
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemModel|"GT Neo5 150W"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"senna_b"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"GT_Neo5_150W_senna_b"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"GT Neo5 150W"
!elseif $(DEVICE_MODEL) == 1
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemModel|"GT Neo5 240W"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"senna_c"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"GT_Neo5_240W_senna_c"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"GT Neo5 240W"
!elseif $(DEVICE_MODEL) == 2
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemModel|"GT3"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"senna_c"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"GT3_senna_c"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"GT3"
!endif

  #
  # Simple Frame Buffer
  #
  gLzrusPkgTokenSpaceGuid.PcdFrameBufferWidth|1240
  gLzrusPkgTokenSpaceGuid.PcdFrameBufferHeight|2772
  gLzrusPkgTokenSpaceGuid.PcdFrameBufferColorDepth|32

  #
  # Platform PEI
  #
  gQcomPkgTokenSpaceGuid.PcdPlatformType|"LA"

[LibraryClasses]
  #
  # Memory Libraries
  #
  MemoryMapLib|senna_bcPkg/Library/MemoryMapLib/MemoryMapLib.inf

  #
  # QCOM Libraries
  #
  ConfigurationMapLib|senna_bcPkg/Library/ConfigurationMapLib/ConfigurationMapLib.inf

[Components]
  #
  # ACPI Tables
  #
  #senna_bc/AcpiTables.inf
