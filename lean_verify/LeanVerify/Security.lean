import LeanVerify.Invariants
namespace LeanVerify
theorem themis_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : themis_gateMint st amt val = none := by
  simp [themis_gateMint, hLock]

theorem themis_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * themis_gateUnitCostWei) : themis_gateMint st amt val = none := by
  unfold themis_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem themis_gate_zero_owner_rejected (st : ContractState) :
    themis_gateAcceptOwner st 0 = none := by
  simp [themis_gateAcceptOwner]
end LeanVerify
