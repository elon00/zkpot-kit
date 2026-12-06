import LeanVerify.Transitions
namespace LeanVerify
def zkpot_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkpot_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
