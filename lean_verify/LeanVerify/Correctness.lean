import LeanVerify.Security
namespace LeanVerify
theorem melanocetus_black_angler_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : melanocetus_black_anglerMint st amt val = some st') :
    st'.totalSupply <= melanocetus_black_anglerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold melanocetus_black_anglerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem melanocetus_black_angler_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : melanocetus_black_anglerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold melanocetus_black_anglerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
