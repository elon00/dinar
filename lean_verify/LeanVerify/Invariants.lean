import LeanVerify.Transitions
namespace LeanVerify
def dinarSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dinarMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
