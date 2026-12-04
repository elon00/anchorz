import LeanVerify.Transitions
namespace LeanVerify
def anchorzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= anchorzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
