-- Grounded in referx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def referxUnitCostWei : Nat := 1
def referxMaxCap : Nat := 10000
def referxDecimals : Nat := 9
inductive ReferxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
