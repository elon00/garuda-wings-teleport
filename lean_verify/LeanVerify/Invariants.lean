import LeanVerify.Transitions
namespace LeanVerify
def garuda_wings_teleportSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= garuda_wings_teleportMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
