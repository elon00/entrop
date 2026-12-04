import LeanVerify.Transitions
namespace LeanVerify
def entropSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= entropMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
