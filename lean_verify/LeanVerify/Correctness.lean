import LeanVerify.Security
namespace LeanVerify
theorem casimir_vacuum_energy_fee_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : casimir_vacuum_energy_feeMint st amt val = some st') :
    st'.totalSupply <= casimir_vacuum_energy_feeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold casimir_vacuum_energy_feeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem casimir_vacuum_energy_fee_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : casimir_vacuum_energy_feeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold casimir_vacuum_energy_feeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
