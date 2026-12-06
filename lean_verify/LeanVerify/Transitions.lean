import LeanVerify.State
namespace LeanVerify
def casimir_vacuum_energy_feeMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * casimir_vacuum_energy_feeUnitCostWei then none
  else if st.totalSupply + amount > casimir_vacuum_energy_feeMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def casimir_vacuum_energy_feeAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
