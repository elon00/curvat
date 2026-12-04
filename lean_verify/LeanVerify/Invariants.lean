import LeanVerify.Transitions
namespace LeanVerify
def curvatSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= curvatMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
