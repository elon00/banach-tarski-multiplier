import LeanVerify.Transitions
namespace LeanVerify
def banach_tarski_multiplierSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= banach_tarski_multiplierMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
