import LeanVerify.Invariants
namespace LeanVerify
theorem fhex_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fhex_gateMint st amt val = none := by
  simp [fhex_gateMint, hLock]

theorem fhex_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fhex_gateUnitCostWei) : fhex_gateMint st amt val = none := by
  unfold fhex_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem fhex_gate_zero_owner_rejected (st : ContractState) :
    fhex_gateAcceptOwner st 0 = none := by
  simp [fhex_gateAcceptOwner]
end LeanVerify
