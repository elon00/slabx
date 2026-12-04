import LeanVerify.Transitions
namespace LeanVerify
def slabxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= slabxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
