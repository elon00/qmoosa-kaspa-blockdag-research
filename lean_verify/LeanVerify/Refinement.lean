import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_kaspa_blockdag_researchInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_kaspa_blockdag_researchMint qmoosa_kaspa_blockdag_researchInit 2 (2 * qmoosa_kaspa_blockdag_researchUnitCostWei)).isSome = true := by decide
example : qmoosa_kaspa_blockdag_researchMint { qmoosa_kaspa_blockdag_researchInit with locked := 2 } 1 qmoosa_kaspa_blockdag_researchUnitCostWei = none := by decide
example : qmoosa_kaspa_blockdag_researchAcceptOwner qmoosa_kaspa_blockdag_researchInit 0 = none := by decide
end LeanVerify
