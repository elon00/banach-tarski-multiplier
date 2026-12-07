import LeanVerify.Invariants
namespace LeanVerify
theorem banach_tarski_multiplier_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : banach_tarski_multiplierMint st amt val = none := by
  simp [banach_tarski_multiplierMint, hLock]

theorem banach_tarski_multiplier_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * banach_tarski_multiplierUnitCostWei) : banach_tarski_multiplierMint st amt val = none := by
  unfold banach_tarski_multiplierMint
  simp [Nat.not_le_of_lt hUnder]

theorem banach_tarski_multiplier_zero_owner_rejected (st : ContractState) :
    banach_tarski_multiplierAcceptOwner st 0 = none := by
  simp [banach_tarski_multiplierAcceptOwner]
end LeanVerify
