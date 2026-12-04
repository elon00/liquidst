import LeanVerify.Transitions
namespace LeanVerify
def liquidstSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= liquidstMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
