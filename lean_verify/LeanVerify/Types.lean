-- Grounded in qmoosa-kaspa-blockdag-research (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, src/main.rs)
namespace LeanVerify
def qmoosa_kaspa_blockdag_researchUnitCostWei : Nat := 100000
def qmoosa_kaspa_blockdag_researchMaxCap : Nat := 10000
def qmoosa_kaspa_blockdag_researchDecimals : Nat := 9
inductive QmoosaKaspaBlockdagResearchErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
