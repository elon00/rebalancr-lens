import LeanVerify.Invariants
namespace LeanVerify
theorem rebalancr_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rebalancr_lensMint st amt val = none := by
  simp [rebalancr_lensMint, hLock]

theorem rebalancr_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rebalancr_lensUnitCostWei) : rebalancr_lensMint st amt val = none := by
  unfold rebalancr_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem rebalancr_lens_zero_owner_rejected (st : ContractState) :
    rebalancr_lensAcceptOwner st 0 = none := by
  simp [rebalancr_lensAcceptOwner]
end LeanVerify
