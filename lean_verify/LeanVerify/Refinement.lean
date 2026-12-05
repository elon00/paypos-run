import LeanVerify.Correctness
namespace LeanVerify
def paypos_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (paypos_runMint paypos_runInit 2 (2 * paypos_runUnitCostWei)).isSome = true := by decide
example : paypos_runMint { paypos_runInit with locked := 2 } 1 paypos_runUnitCostWei = none := by decide
example : paypos_runAcceptOwner paypos_runInit 0 = none := by decide
end LeanVerify
