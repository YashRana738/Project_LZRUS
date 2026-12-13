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
  PLATFORM_NAME                  = a52q
  PLATFORM_GUID                  = 30BBFD12-6FF0-4D5E-A7F6-3969D870ADE6
  PLATFORM_VERSION               = 0.1
  DSC_SPECIFICATION              = 0x00010005
  OUTPUT_DIRECTORY               = Build/a52qPkg
  SUPPORTED_ARCHITECTURES        = AARCH64
  BUILD_TARGETS                  = RELEASE|DEBUG
  SKUID_IDENTIFIER               = DEFAULT
  FLASH_DEFINITION               = a52qPkg/a52q.fdf
  USE_CUSTOM_DISPLAY_DRIVER      = 0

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
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemManufacturer|"Samsung"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemModel|"Galaxy A52"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"a52q"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"Galaxy_A52_a52q"
  gLzrusPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"Galaxy A52"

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
  MemoryMapLib|a52qPkg/Library/MemoryMapLib/MemoryMapLib.inf

  #
  # QCOM Libraries
  #
  ConfigurationMapLib|a52qPkg/Library/ConfigurationMapLib/ConfigurationMapLib.inf

[Components]
  #
  # ACPI Tables
  #
  a52q/AcpiTables.inf
