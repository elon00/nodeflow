import LeanVerify.Invariants
namespace LeanVerify
theorem nodeflow_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nodeflowMint st amt val = none := by
  simp [nodeflowMint, hLock]

theorem nodeflow_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nodeflowUnitCostWei) : nodeflowMint st amt val = none := by
  unfold nodeflowMint
  simp [Nat.not_le_of_lt hUnder]

theorem nodeflow_zero_owner_rejected (st : ContractState) :
    nodeflowAcceptOwner st 0 = none := by
  simp [nodeflowAcceptOwner]
end LeanVerify
