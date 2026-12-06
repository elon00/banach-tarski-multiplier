import LeanVerify.Correctness
namespace LeanVerify
def banach_tarski_multiplierInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (banach_tarski_multiplierMint banach_tarski_multiplierInit 2 (2 * banach_tarski_multiplierUnitCostWei)).isSome = true := by decide
example : banach_tarski_multiplierMint { banach_tarski_multiplierInit with locked := 2 } 1 banach_tarski_multiplierUnitCostWei = none := by decide
example : banach_tarski_multiplierAcceptOwner banach_tarski_multiplierInit 0 = none := by decide
end LeanVerify
