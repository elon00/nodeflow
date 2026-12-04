import LeanVerify.Correctness
namespace LeanVerify
def nodeflowInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nodeflowMint nodeflowInit 2 (2 * nodeflowUnitCostWei)).isSome = true := by decide
example : nodeflowMint { nodeflowInit with locked := 2 } 1 nodeflowUnitCostWei = none := by decide
example : nodeflowAcceptOwner nodeflowInit 0 = none := by decide
end LeanVerify
