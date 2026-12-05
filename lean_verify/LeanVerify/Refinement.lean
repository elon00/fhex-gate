import LeanVerify.Correctness
namespace LeanVerify
def fhex_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fhex_gateMint fhex_gateInit 2 (2 * fhex_gateUnitCostWei)).isSome = true := by decide
example : fhex_gateMint { fhex_gateInit with locked := 2 } 1 fhex_gateUnitCostWei = none := by decide
example : fhex_gateAcceptOwner fhex_gateInit 0 = none := by decide
end LeanVerify
