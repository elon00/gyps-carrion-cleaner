import LeanVerify.Correctness
namespace LeanVerify
def gyps_carrion_cleanerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gyps_carrion_cleanerMint gyps_carrion_cleanerInit 2 (2 * gyps_carrion_cleanerUnitCostWei)).isSome = true := by decide
example : gyps_carrion_cleanerMint { gyps_carrion_cleanerInit with locked := 2 } 1 gyps_carrion_cleanerUnitCostWei = none := by decide
example : gyps_carrion_cleanerAcceptOwner gyps_carrion_cleanerInit 0 = none := by decide
end LeanVerify
