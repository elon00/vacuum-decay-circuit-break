import LeanVerify.State
namespace LeanVerify
def vacuum_decay_circuit_breakMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * vacuum_decay_circuit_breakUnitCostWei then none
  else if st.totalSupply + amount > vacuum_decay_circuit_breakMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def vacuum_decay_circuit_breakAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
