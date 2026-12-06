-- Grounded in bifrost-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bifrost_kitUnitCostWei : Nat := 100000
def bifrost_kitMaxCap : Nat := 10000
def bifrost_kitDecimals : Nat := 18
inductive BifrostKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
