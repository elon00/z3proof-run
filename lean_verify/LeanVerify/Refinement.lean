import LeanVerify.Correctness
namespace LeanVerify
def z3proof_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (z3proof_runMint z3proof_runInit 2 (2 * z3proof_runUnitCostWei)).isSome = true := by decide
example : z3proof_runMint { z3proof_runInit with locked := 2 } 1 z3proof_runUnitCostWei = none := by decide
example : z3proof_runAcceptOwner z3proof_runInit 0 = none := by decide
end LeanVerify
