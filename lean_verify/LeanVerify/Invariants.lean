import LeanVerify.Transitions
namespace LeanVerify
def vacuum_decay_circuit_breakSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vacuum_decay_circuit_breakMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
