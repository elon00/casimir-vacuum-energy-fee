import LeanVerify.Transitions
namespace LeanVerify
def casimir_vacuum_energy_feeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= casimir_vacuum_energy_feeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
