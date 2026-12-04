-- Grounded in liquidst (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def liquidstUnitCostWei : Nat := 100000
def liquidstMaxCap : Nat := 10000
def liquidstDecimals : Nat := 18
inductive LiquidstErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
