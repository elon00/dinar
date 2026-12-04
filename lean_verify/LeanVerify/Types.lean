-- Grounded in dinar (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dinarUnitCostWei : Nat := 1
def dinarMaxCap : Nat := 10000
def dinarDecimals : Nat := 9
inductive DinarErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
