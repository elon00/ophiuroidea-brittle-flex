import LeanVerify.Security
namespace LeanVerify
theorem ophiuroidea_brittle_flex_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : ophiuroidea_brittle_flexMint st amt val = some st') :
    st'.totalSupply <= ophiuroidea_brittle_flexMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold ophiuroidea_brittle_flexMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ophiuroidea_brittle_flex_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : ophiuroidea_brittle_flexMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold ophiuroidea_brittle_flexMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
