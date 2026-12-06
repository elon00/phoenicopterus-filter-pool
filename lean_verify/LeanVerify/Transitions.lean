import LeanVerify.State
namespace LeanVerify
def phoenicopterus_filter_poolMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * phoenicopterus_filter_poolUnitCostWei then none
  else if st.totalSupply + amount > phoenicopterus_filter_poolMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def phoenicopterus_filter_poolAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
