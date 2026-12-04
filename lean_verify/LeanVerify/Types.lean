-- Grounded in spend (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spendUnitCostWei : Nat := 1
def spendMaxCap : Nat := 10000
def spendDecimals : Nat := 9
inductive SpendErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
