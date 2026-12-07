import LeanVerify.Invariants
namespace LeanVerify
theorem vacuum_decay_circuit_break_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vacuum_decay_circuit_breakMint st amt val = none := by
  simp [vacuum_decay_circuit_breakMint, hLock]

theorem vacuum_decay_circuit_break_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vacuum_decay_circuit_breakUnitCostWei) : vacuum_decay_circuit_breakMint st amt val = none := by
  unfold vacuum_decay_circuit_breakMint
  simp [Nat.not_le_of_lt hUnder]

theorem vacuum_decay_circuit_break_zero_owner_rejected (st : ContractState) :
    vacuum_decay_circuit_breakAcceptOwner st 0 = none := by
  simp [vacuum_decay_circuit_breakAcceptOwner]
end LeanVerify
