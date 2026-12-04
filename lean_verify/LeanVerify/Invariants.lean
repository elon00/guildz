import LeanVerify.Transitions
namespace LeanVerify
def guildzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= guildzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
