-- Grounded in entrop (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def entropUnitCostWei : Nat := 1
def entropMaxCap : Nat := 10000
def entropDecimals : Nat := 9
inductive EntropErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
