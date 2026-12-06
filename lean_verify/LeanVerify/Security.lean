import LeanVerify.Invariants
namespace LeanVerify
theorem melanocetus_black_angler_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : melanocetus_black_anglerMint st amt val = none := by
  simp [melanocetus_black_anglerMint, hLock]

theorem melanocetus_black_angler_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * melanocetus_black_anglerUnitCostWei) : melanocetus_black_anglerMint st amt val = none := by
  unfold melanocetus_black_anglerMint
  simp [Nat.not_le_of_lt hUnder]

theorem melanocetus_black_angler_zero_owner_rejected (st : ContractState) :
    melanocetus_black_anglerAcceptOwner st 0 = none := by
  simp [melanocetus_black_anglerAcceptOwner]
end LeanVerify
