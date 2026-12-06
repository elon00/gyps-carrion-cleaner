import LeanVerify.Security
namespace LeanVerify
theorem gyps_carrion_cleaner_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : gyps_carrion_cleanerMint st amt val = some st') :
    st'.totalSupply <= gyps_carrion_cleanerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold gyps_carrion_cleanerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem gyps_carrion_cleaner_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : gyps_carrion_cleanerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold gyps_carrion_cleanerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
