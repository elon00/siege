import LeanVerify.Invariants
namespace LeanVerify
theorem siege_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : siegeMint st amt val = none := by
  simp [siegeMint, hLock]

theorem siege_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * siegeUnitCostWei) : siegeMint st amt val = none := by
  unfold siegeMint
  simp [Nat.not_le_of_lt hUnder]

theorem siege_zero_owner_rejected (st : ContractState) :
    siegeAcceptOwner st 0 = none := by
  simp [siegeAcceptOwner]
end LeanVerify
