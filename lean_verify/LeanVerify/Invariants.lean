import LeanVerify.Transitions
namespace LeanVerify
def rebalancr_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rebalancr_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
