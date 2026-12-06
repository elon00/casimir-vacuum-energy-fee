import LeanVerify.Correctness
namespace LeanVerify
def casimir_vacuum_energy_feeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (casimir_vacuum_energy_feeMint casimir_vacuum_energy_feeInit 2 (2 * casimir_vacuum_energy_feeUnitCostWei)).isSome = true := by decide
example : casimir_vacuum_energy_feeMint { casimir_vacuum_energy_feeInit with locked := 2 } 1 casimir_vacuum_energy_feeUnitCostWei = none := by decide
example : casimir_vacuum_energy_feeAcceptOwner casimir_vacuum_energy_feeInit 0 = none := by decide
end LeanVerify
