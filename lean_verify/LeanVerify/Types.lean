-- Grounded in ophiuroidea-brittle-flex (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ophiuroidea_brittle_flexUnitCostWei : Nat := 100000
def ophiuroidea_brittle_flexMaxCap : Nat := 10000
def ophiuroidea_brittle_flexDecimals : Nat := 18
inductive OphiuroideaBrittleFlexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
