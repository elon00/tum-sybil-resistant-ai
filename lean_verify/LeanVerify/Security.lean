import LeanVerify.Invariants
namespace LeanVerify
theorem tum_sybil_resistant_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_sybil_resistant_aiMint st amt val = none := by
  simp [tum_sybil_resistant_aiMint, hLock]

theorem tum_sybil_resistant_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_sybil_resistant_aiUnitCostWei) : tum_sybil_resistant_aiMint st amt val = none := by
  unfold tum_sybil_resistant_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_sybil_resistant_ai_zero_owner_rejected (st : ContractState) :
    tum_sybil_resistant_aiAcceptOwner st 0 = none := by
  simp [tum_sybil_resistant_aiAcceptOwner]
end LeanVerify
