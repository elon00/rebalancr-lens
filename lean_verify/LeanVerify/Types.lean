-- Grounded in rebalancr-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rebalancr_lensUnitCostWei : Nat := 100000
def rebalancr_lensMaxCap : Nat := 10000
def rebalancr_lensDecimals : Nat := 18
inductive RebalancrLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
