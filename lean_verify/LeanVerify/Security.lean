import LeanVerify.Invariants
namespace LeanVerify
theorem paypos_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : paypos_runMint st amt val = none := by
  simp [paypos_runMint, hLock]

theorem paypos_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * paypos_runUnitCostWei) : paypos_runMint st amt val = none := by
  unfold paypos_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem paypos_run_zero_owner_rejected (st : ContractState) :
    paypos_runAcceptOwner st 0 = none := by
  simp [paypos_runAcceptOwner]
end LeanVerify
