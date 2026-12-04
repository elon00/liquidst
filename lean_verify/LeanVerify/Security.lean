import LeanVerify.Invariants
namespace LeanVerify
theorem liquidst_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : liquidstMint st amt val = none := by
  simp [liquidstMint, hLock]

theorem liquidst_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * liquidstUnitCostWei) : liquidstMint st amt val = none := by
  unfold liquidstMint
  simp [Nat.not_le_of_lt hUnder]

theorem liquidst_zero_owner_rejected (st : ContractState) :
    liquidstAcceptOwner st 0 = none := by
  simp [liquidstAcceptOwner]
end LeanVerify
