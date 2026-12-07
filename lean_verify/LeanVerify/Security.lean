import LeanVerify.Invariants
namespace LeanVerify
theorem garuda_wings_teleport_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : garuda_wings_teleportMint st amt val = none := by
  simp [garuda_wings_teleportMint, hLock]

theorem garuda_wings_teleport_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * garuda_wings_teleportUnitCostWei) : garuda_wings_teleportMint st amt val = none := by
  unfold garuda_wings_teleportMint
  simp [Nat.not_le_of_lt hUnder]

theorem garuda_wings_teleport_zero_owner_rejected (st : ContractState) :
    garuda_wings_teleportAcceptOwner st 0 = none := by
  simp [garuda_wings_teleportAcceptOwner]
end LeanVerify
