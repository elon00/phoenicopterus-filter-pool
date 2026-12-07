-- Grounded in phoenicopterus-filter-pool (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def phoenicopterus_filter_poolUnitCostWei : Nat := 100000
def phoenicopterus_filter_poolMaxCap : Nat := 10000
def phoenicopterus_filter_poolDecimals : Nat := 18
inductive PhoenicopterusFilterPoolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
