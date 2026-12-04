-- Grounded in nodeflow (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nodeflowUnitCostWei : Nat := 100000
def nodeflowMaxCap : Nat := 10000
def nodeflowDecimals : Nat := 18
inductive NodeflowErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
