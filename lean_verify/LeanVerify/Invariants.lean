import LeanVerify.Transitions
namespace LeanVerify
def nodeflowSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nodeflowMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
