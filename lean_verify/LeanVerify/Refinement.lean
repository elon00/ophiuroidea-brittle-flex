import LeanVerify.Correctness
namespace LeanVerify
def ophiuroidea_brittle_flexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ophiuroidea_brittle_flexMint ophiuroidea_brittle_flexInit 2 (2 * ophiuroidea_brittle_flexUnitCostWei)).isSome = true := by decide
example : ophiuroidea_brittle_flexMint { ophiuroidea_brittle_flexInit with locked := 2 } 1 ophiuroidea_brittle_flexUnitCostWei = none := by decide
example : ophiuroidea_brittle_flexAcceptOwner ophiuroidea_brittle_flexInit 0 = none := by decide
end LeanVerify
