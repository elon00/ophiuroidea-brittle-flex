import LeanVerify.State
namespace LeanVerify
def ophiuroidea_brittle_flexMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * ophiuroidea_brittle_flexUnitCostWei then none
  else if st.totalSupply + amount > ophiuroidea_brittle_flexMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def ophiuroidea_brittle_flexAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
