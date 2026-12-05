-- Grounded in warrant (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def warrantUnitCostWei : Nat := 1
def warrantMaxCap : Nat := 10000
def warrantDecimals : Nat := 9
inductive WarrantErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
