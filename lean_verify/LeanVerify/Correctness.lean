import LeanVerify.Security
namespace LeanVerify
theorem demis_hassabis_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : demis_hassabis_aiMint st amt val = some st') :
    st'.totalSupply <= demis_hassabis_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold demis_hassabis_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem demis_hassabis_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : demis_hassabis_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold demis_hassabis_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
