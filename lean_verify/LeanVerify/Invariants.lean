import LeanVerify.Transitions
namespace LeanVerify
def spendSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spendMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
