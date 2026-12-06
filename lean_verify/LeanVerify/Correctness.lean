import LeanVerify.Security
namespace LeanVerify
theorem banach_tarski_multiplier_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : banach_tarski_multiplierMint st amt val = some st') :
    st'.totalSupply <= banach_tarski_multiplierMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold banach_tarski_multiplierMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem banach_tarski_multiplier_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : banach_tarski_multiplierMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold banach_tarski_multiplierMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
