-- Grounded in vacuum-decay-circuit-break (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def vacuum_decay_circuit_breakUnitCostWei : Nat := 100000
def vacuum_decay_circuit_breakMaxCap : Nat := 10000
def vacuum_decay_circuit_breakDecimals : Nat := 18
inductive VacuumDecayCircuitBreakErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
