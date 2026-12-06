import LeanVerify.Correctness
namespace LeanVerify
def bifrost_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bifrost_kitMint bifrost_kitInit 2 (2 * bifrost_kitUnitCostWei)).isSome = true := by decide
example : bifrost_kitMint { bifrost_kitInit with locked := 2 } 1 bifrost_kitUnitCostWei = none := by decide
example : bifrost_kitAcceptOwner bifrost_kitInit 0 = none := by decide
end LeanVerify
