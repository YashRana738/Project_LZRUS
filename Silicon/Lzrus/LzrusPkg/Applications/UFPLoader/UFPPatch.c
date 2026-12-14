#include <Library/AssemblyUtilsLib.h>
#include <Library/CacheMaintenanceLib.h>
#include <Library/DebugLib.h>

VOID
RemoveSecureBootCheck (
  IN EFI_PHYSICAL_ADDRESS Base,
  IN EFI_PHYSICAL_ADDRESS End)
{
  // Keep every read inside [Base, End): the scan touches Current-4 (padding check)
  // and Current+264..Current+271 (function-end check).
  for (EFI_PHYSICAL_ADDRESS Current = Base + ARM64_TOTAL_INSTRUCTION_LENGTH (1);
       Current + ARM64_TOTAL_INSTRUCTION_LENGTH (66) + sizeof (UINT64) <= End;
       Current += ARM64_INSTRUCTION_LENGTH) {
    // Verify Function Start
    if (*(UINT64 *)(Current + ARM64_TOTAL_INSTRUCTION_LENGTH (0))  != 0xA9015BF5A9BE53F3) {
      continue;
    }

    // Verify Function End
    if (*(UINT64 *)(Current + ARM64_TOTAL_INSTRUCTION_LENGTH (66)) != 0xD65F03C0A8C253F3) {
      continue;
    }

    // Verify Padding
    if (ARM64_INSTRUCTION (Current - ARM64_TOTAL_INSTRUCTION_LENGTH (1)) != 0x0) {
      continue;
    }

    // Force Disable Function
    ARM64_INSTRUCTION (Current + ARM64_TOTAL_INSTRUCTION_LENGTH (0)) = 0x2A1F03E0;
    ARM64_INSTRUCTION (Current + ARM64_TOTAL_INSTRUCTION_LENGTH (1)) = 0xD65F03C0;

    // Exit Loop
    return;
  }

  DEBUG ((DEBUG_WARN, "%a: secure-boot-check signature not found; UFP image left unpatched\n", __FUNCTION__));
}

VOID
ApplyUfpPatches (
  IN EFI_PHYSICAL_ADDRESS Base,
  IN UINT64               Length)
{
  // Apply Secure Boot Check Patch
  RemoveSecureBootCheck (Base, (EFI_PHYSICAL_ADDRESS)(Base + Length));

  // Flush Cache
  WriteBackInvalidateDataCacheRange ((VOID *)Base, Length);
  InvalidateInstructionCacheRange   ((VOID *)Base, Length);
}
