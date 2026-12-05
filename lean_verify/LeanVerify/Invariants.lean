import LeanVerify.Transitions
namespace LeanVerify
def paypos_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= paypos_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
