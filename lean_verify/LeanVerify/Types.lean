-- Grounded in prunex (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def prunexUnitCostWei : Nat := 100000
def prunexMaxCap : Nat := 10000
def prunexDecimals : Nat := 18
inductive PrunexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
