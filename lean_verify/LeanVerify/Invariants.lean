import LeanVerify.Transitions
namespace LeanVerify
def combxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= combxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
