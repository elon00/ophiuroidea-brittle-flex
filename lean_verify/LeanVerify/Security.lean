import LeanVerify.Invariants
namespace LeanVerify
theorem ophiuroidea_brittle_flex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ophiuroidea_brittle_flexMint st amt val = none := by
  simp [ophiuroidea_brittle_flexMint, hLock]

theorem ophiuroidea_brittle_flex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ophiuroidea_brittle_flexUnitCostWei) : ophiuroidea_brittle_flexMint st amt val = none := by
  unfold ophiuroidea_brittle_flexMint
  simp [Nat.not_le_of_lt hUnder]

theorem ophiuroidea_brittle_flex_zero_owner_rejected (st : ContractState) :
    ophiuroidea_brittle_flexAcceptOwner st 0 = none := by
  simp [ophiuroidea_brittle_flexAcceptOwner]
end LeanVerify
