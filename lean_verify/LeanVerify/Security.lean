import LeanVerify.Invariants
namespace LeanVerify
theorem mockx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mockx_gateMint st amt val = none := by
  simp [mockx_gateMint, hLock]

theorem mockx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mockx_gateUnitCostWei) : mockx_gateMint st amt val = none := by
  unfold mockx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem mockx_gate_zero_owner_rejected (st : ContractState) :
    mockx_gateAcceptOwner st 0 = none := by
  simp [mockx_gateAcceptOwner]
end LeanVerify
