import LeanVerify.Correctness
namespace LeanVerify
def vacuum_decay_circuit_breakInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vacuum_decay_circuit_breakMint vacuum_decay_circuit_breakInit 2 (2 * vacuum_decay_circuit_breakUnitCostWei)).isSome = true := by decide
example : vacuum_decay_circuit_breakMint { vacuum_decay_circuit_breakInit with locked := 2 } 1 vacuum_decay_circuit_breakUnitCostWei = none := by decide
example : vacuum_decay_circuit_breakAcceptOwner vacuum_decay_circuit_breakInit 0 = none := by decide
end LeanVerify
