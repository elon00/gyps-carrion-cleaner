import LeanVerify.Invariants
namespace LeanVerify
theorem gyps_carrion_cleaner_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gyps_carrion_cleanerMint st amt val = none := by
  simp [gyps_carrion_cleanerMint, hLock]

theorem gyps_carrion_cleaner_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gyps_carrion_cleanerUnitCostWei) : gyps_carrion_cleanerMint st amt val = none := by
  unfold gyps_carrion_cleanerMint
  simp [Nat.not_le_of_lt hUnder]

theorem gyps_carrion_cleaner_zero_owner_rejected (st : ContractState) :
    gyps_carrion_cleanerAcceptOwner st 0 = none := by
  simp [gyps_carrion_cleanerAcceptOwner]
end LeanVerify
