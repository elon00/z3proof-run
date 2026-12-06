import LeanVerify.Invariants
namespace LeanVerify
theorem z3proof_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : z3proof_runMint st amt val = none := by
  simp [z3proof_runMint, hLock]

theorem z3proof_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * z3proof_runUnitCostWei) : z3proof_runMint st amt val = none := by
  unfold z3proof_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem z3proof_run_zero_owner_rejected (st : ContractState) :
    z3proof_runAcceptOwner st 0 = none := by
  simp [z3proof_runAcceptOwner]
end LeanVerify
