import LeanVerify.Correctness
namespace LeanVerify
def phoenicopterus_filter_poolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (phoenicopterus_filter_poolMint phoenicopterus_filter_poolInit 2 (2 * phoenicopterus_filter_poolUnitCostWei)).isSome = true := by decide
example : phoenicopterus_filter_poolMint { phoenicopterus_filter_poolInit with locked := 2 } 1 phoenicopterus_filter_poolUnitCostWei = none := by decide
example : phoenicopterus_filter_poolAcceptOwner phoenicopterus_filter_poolInit 0 = none := by decide
end LeanVerify
