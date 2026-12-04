import LeanVerify.Security
namespace LeanVerify
theorem slabx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : slabxMint st amt val = some st') :
    st'.totalSupply <= slabxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold slabxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem slabx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : slabxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold slabxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
