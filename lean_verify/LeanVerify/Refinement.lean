import LeanVerify.Correctness
namespace LeanVerify
def garuda_wings_teleportInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (garuda_wings_teleportMint garuda_wings_teleportInit 2 (2 * garuda_wings_teleportUnitCostWei)).isSome = true := by decide
example : garuda_wings_teleportMint { garuda_wings_teleportInit with locked := 2 } 1 garuda_wings_teleportUnitCostWei = none := by decide
example : garuda_wings_teleportAcceptOwner garuda_wings_teleportInit 0 = none := by decide
end LeanVerify
