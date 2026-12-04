import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_kaspa_blockdag_researchSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_kaspa_blockdag_researchMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
