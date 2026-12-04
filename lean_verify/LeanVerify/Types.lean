-- Grounded in anchorz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def anchorzUnitCostWei : Nat := 1
def anchorzMaxCap : Nat := 10000
def anchorzDecimals : Nat := 9
inductive AnchorzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
