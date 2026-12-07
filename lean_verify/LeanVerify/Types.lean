-- Grounded in garuda-wings-teleport (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def garuda_wings_teleportUnitCostWei : Nat := 100000
def garuda_wings_teleportMaxCap : Nat := 10000
def garuda_wings_teleportDecimals : Nat := 18
inductive GarudaWingsTeleportErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
