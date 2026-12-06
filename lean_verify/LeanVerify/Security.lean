import LeanVerify.Invariants
namespace LeanVerify
theorem casimir_vacuum_energy_fee_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : casimir_vacuum_energy_feeMint st amt val = none := by
  simp [casimir_vacuum_energy_feeMint, hLock]

theorem casimir_vacuum_energy_fee_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * casimir_vacuum_energy_feeUnitCostWei) : casimir_vacuum_energy_feeMint st amt val = none := by
  unfold casimir_vacuum_energy_feeMint
  simp [Nat.not_le_of_lt hUnder]

theorem casimir_vacuum_energy_fee_zero_owner_rejected (st : ContractState) :
    casimir_vacuum_energy_feeAcceptOwner st 0 = none := by
  simp [casimir_vacuum_energy_feeAcceptOwner]
end LeanVerify
