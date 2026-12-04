import LeanVerify.Transitions
namespace LeanVerify
def warrantSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= warrantMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
