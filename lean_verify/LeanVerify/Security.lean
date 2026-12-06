import LeanVerify.Invariants
namespace LeanVerify
theorem phoenicopterus_filter_pool_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : phoenicopterus_filter_poolMint st amt val = none := by
  simp [phoenicopterus_filter_poolMint, hLock]

theorem phoenicopterus_filter_pool_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * phoenicopterus_filter_poolUnitCostWei) : phoenicopterus_filter_poolMint st amt val = none := by
  unfold phoenicopterus_filter_poolMint
  simp [Nat.not_le_of_lt hUnder]

theorem phoenicopterus_filter_pool_zero_owner_rejected (st : ContractState) :
    phoenicopterus_filter_poolAcceptOwner st 0 = none := by
  simp [phoenicopterus_filter_poolAcceptOwner]
end LeanVerify
