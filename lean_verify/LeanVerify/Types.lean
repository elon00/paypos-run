-- Grounded in paypos-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def paypos_runUnitCostWei : Nat := 100000
def paypos_runMaxCap : Nat := 10000
def paypos_runDecimals : Nat := 18
inductive PayposRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
