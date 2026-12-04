import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_kaspa_blockdag_research_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_kaspa_blockdag_researchMint st amt val = none := by
  simp [qmoosa_kaspa_blockdag_researchMint, hLock]

theorem qmoosa_kaspa_blockdag_research_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_kaspa_blockdag_researchUnitCostWei) : qmoosa_kaspa_blockdag_researchMint st amt val = none := by
  unfold qmoosa_kaspa_blockdag_researchMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_kaspa_blockdag_research_zero_owner_rejected (st : ContractState) :
    qmoosa_kaspa_blockdag_researchAcceptOwner st 0 = none := by
  simp [qmoosa_kaspa_blockdag_researchAcceptOwner]
end LeanVerify
