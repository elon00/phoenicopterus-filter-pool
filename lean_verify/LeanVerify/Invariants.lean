import LeanVerify.Transitions
namespace LeanVerify
def phoenicopterus_filter_poolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= phoenicopterus_filter_poolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
