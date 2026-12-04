-- Grounded in siege (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def siegeUnitCostWei : Nat := 1
def siegeMaxCap : Nat := 10000
def siegeDecimals : Nat := 9
inductive SiegeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
