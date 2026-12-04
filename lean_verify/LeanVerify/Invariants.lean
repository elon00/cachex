import LeanVerify.Transitions
namespace LeanVerify
def cachexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cachexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
