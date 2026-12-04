import LeanVerify.Transitions
namespace LeanVerify
def referxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= referxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
