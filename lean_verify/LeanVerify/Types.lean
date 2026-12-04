-- Grounded in cachex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cachexUnitCostWei : Nat := 1
def cachexMaxCap : Nat := 10000
def cachexDecimals : Nat := 9
inductive CachexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
