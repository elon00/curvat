-- Grounded in curvat (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def curvatUnitCostWei : Nat := 1
def curvatMaxCap : Nat := 10000
def curvatDecimals : Nat := 9
inductive CurvatErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
