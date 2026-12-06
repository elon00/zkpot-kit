import LeanVerify.Invariants
namespace LeanVerify
theorem zkpot_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkpot_kitMint st amt val = none := by
  simp [zkpot_kitMint, hLock]

theorem zkpot_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkpot_kitUnitCostWei) : zkpot_kitMint st amt val = none := by
  unfold zkpot_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkpot_kit_zero_owner_rejected (st : ContractState) :
    zkpot_kitAcceptOwner st 0 = none := by
  simp [zkpot_kitAcceptOwner]
end LeanVerify
