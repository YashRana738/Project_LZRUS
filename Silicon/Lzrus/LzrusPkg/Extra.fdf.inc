  #
  # Remaining UEFI Drivers
  #
  INF MdeModulePkg/Universal/Acpi/BootGraphicsResourceTableDxe/BootGraphicsResourceTableDxe.inf
  INF MdeModulePkg/Universal/SetupBrowserDxe/SetupBrowserDxe.inf

  #
  # UEFI Applications
  #
  INF MdeModulePkg/Application/BootManagerMenuApp/BootManagerMenuApp.inf
  INF PcBdsPkg/MsBootPolicy/MsBootPolicy.inf
  INF LzrusPkg/Applications/UFPLoader/UFPLoader.inf
  INF LzrusPkg/Applications/UFP/ufpdevicefw.inf
  INF LzrusPkg/Applications/MassStorage/MassStorage.inf

  #
  # RAW Files
  #
!if $(ENABLE_SECUREBOOT) == 1
  FILE FREEFORM = PCD (gLzrusPkgTokenSpaceGuid.PcdSiPolicyFile) {
    SECTION RAW = LzrusPkg/Include/Resources/SecureBoot/SiPolicy.p7b
    SECTION UI = "SiPolicy.p7b"
  }
!endif

  FILE FREEFORM = PCD (gOemPkgTokenSpaceGuid.PcdLogoFile) {
    SECTION RAW = LzrusPkg/Include/Resources/BootLogo.bmp
    SECTION UI = "BootLogo.bmp"
  }

  FILE FREEFORM = PCD (gLzrusPkgTokenSpaceGuid.PcdNoBootOSFile) {
    SECTION RAW = LzrusPkg/Include/Resources/NoBootOS.bmp
    SECTION UI = "NoBootOS.bmp"
  }

  FILE FREEFORM = PCD (gLzrusPkgTokenSpaceGuid.PcdMassStorageBmpFile) {
    SECTION RAW = LzrusPkg/Include/Resources/MassStorage.bmp
    SECTION UI = "MassStorage.bmp"
  }
