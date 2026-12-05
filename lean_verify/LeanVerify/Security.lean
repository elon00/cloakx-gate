import LeanVerify.Invariants
namespace LeanVerify
theorem cloakx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cloakx_gateMint st amt val = none := by
  simp [cloakx_gateMint, hLock]

theorem cloakx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cloakx_gateUnitCostWei) : cloakx_gateMint st amt val = none := by
  unfold cloakx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem cloakx_gate_zero_owner_rejected (st : ContractState) :
    cloakx_gateAcceptOwner st 0 = none := by
  simp [cloakx_gateAcceptOwner]
end LeanVerify
