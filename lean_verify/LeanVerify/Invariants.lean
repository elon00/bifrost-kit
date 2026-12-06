import LeanVerify.Transitions
namespace LeanVerify
def bifrost_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bifrost_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
