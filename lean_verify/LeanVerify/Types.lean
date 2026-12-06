-- Grounded in gyps-carrion-cleaner (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gyps_carrion_cleanerUnitCostWei : Nat := 100000
def gyps_carrion_cleanerMaxCap : Nat := 10000
def gyps_carrion_cleanerDecimals : Nat := 18
inductive GypsCarrionCleanerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
