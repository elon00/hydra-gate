import LeanVerify.Invariants
namespace LeanVerify
theorem hydra_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hydra_gateMint st amt val = none := by
  simp [hydra_gateMint, hLock]

theorem hydra_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hydra_gateUnitCostWei) : hydra_gateMint st amt val = none := by
  unfold hydra_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem hydra_gate_zero_owner_rejected (st : ContractState) :
    hydra_gateAcceptOwner st 0 = none := by
  simp [hydra_gateAcceptOwner]
end LeanVerify
