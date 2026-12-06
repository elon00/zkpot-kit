-- Grounded in zkpot-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkpot_kitUnitCostWei : Nat := 100000
def zkpot_kitMaxCap : Nat := 10000
def zkpot_kitDecimals : Nat := 18
inductive ZkpotKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
