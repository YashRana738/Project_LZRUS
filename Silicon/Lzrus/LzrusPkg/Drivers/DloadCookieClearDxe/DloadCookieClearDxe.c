/** @file
  DloadCookieClearDxe - clear the Qualcomm download-mode cookie on boot.

  On a RAM boot (fastboot boot -> UEFI -> loader -> kernel) nothing clears the
  platform download cookie the way Android's qcom-dload-mode driver does
  (kernel cmdline qcom_dload_mode.download_mode=0). If the cookie is left set,
  a later reset - e.g. the hypervisor watchdog bite - lands in XBL's Sahara
  RAM-dump mode (USB 05C6:900E, ~22 s dwell) instead of rebooting to Android,
  which is the flaky-boot / "stuck in 900E" symptom.

  TCSR_BOOT_MISC_DETECT bits [5:4] select download mode (0 = off, 1 = full dump
  = 0x10, 2 = minidump; Linux QCOM_DLOAD_MASK). We clear those bits early in
  DXE so any reset after us reboots plainly. Surgical read-modify-write; all
  other bits in the word are preserved. See notes/crashdump_overnight.md.

  Copyright (c) 2026, Project LZRUS. All rights reserved.
  SPDX-License-Identifier: BSD-2-Clause-Patent
**/

#include <PiDxe.h>
#include <Library/IoLib.h>
#include <Library/DebugLib.h>

#define TCSR_BOOT_MISC_DETECT  0x01FD3000  // pong: tcsr 0x1fc0000 + 0x13000
#define QCOM_DLOAD_MASK        0x30        // bits [5:4]: download mode select

EFI_STATUS
EFIAPI
DloadCookieClearEntry (
  IN EFI_HANDLE        ImageHandle,
  IN EFI_SYSTEM_TABLE  *SystemTable
  )
{
  UINT32  Before;
  UINT32  After;

  Before = MmioRead32 (TCSR_BOOT_MISC_DETECT);
  MmioAnd32 (TCSR_BOOT_MISC_DETECT, (UINT32)~QCOM_DLOAD_MASK);
  After = MmioRead32 (TCSR_BOOT_MISC_DETECT);

  DEBUG ((
    DEBUG_INFO,
    "LZRUS: dload cookie %08x -> %08x (download mode cleared)\n",
    Before,
    After
    ));

  return EFI_SUCCESS;
}
