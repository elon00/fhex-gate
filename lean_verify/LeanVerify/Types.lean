-- Grounded in fhex-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fhex_gateUnitCostWei : Nat := 100000
def fhex_gateMaxCap : Nat := 10000
def fhex_gateDecimals : Nat := 18
inductive FhexGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
