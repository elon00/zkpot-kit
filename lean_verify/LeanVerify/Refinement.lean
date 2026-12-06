import LeanVerify.Correctness
namespace LeanVerify
def zkpot_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkpot_kitMint zkpot_kitInit 2 (2 * zkpot_kitUnitCostWei)).isSome = true := by decide
example : zkpot_kitMint { zkpot_kitInit with locked := 2 } 1 zkpot_kitUnitCostWei = none := by decide
example : zkpot_kitAcceptOwner zkpot_kitInit 0 = none := by decide
end LeanVerify
