-- Grounded in z3proof-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def z3proof_runUnitCostWei : Nat := 100000
def z3proof_runMaxCap : Nat := 10000
def z3proof_runDecimals : Nat := 18
inductive Z3ProofRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
