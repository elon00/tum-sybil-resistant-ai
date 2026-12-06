import LeanVerify.Transitions
namespace LeanVerify
def tum_sybil_resistant_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_sybil_resistant_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
