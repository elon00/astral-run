import LeanVerify.Transitions
namespace LeanVerify
def astral_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= astral_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
