import LeanVerify.Correctness
namespace LeanVerify
def rebalancr_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rebalancr_lensMint rebalancr_lensInit 2 (2 * rebalancr_lensUnitCostWei)).isSome = true := by decide
example : rebalancr_lensMint { rebalancr_lensInit with locked := 2 } 1 rebalancr_lensUnitCostWei = none := by decide
example : rebalancr_lensAcceptOwner rebalancr_lensInit 0 = none := by decide
end LeanVerify
