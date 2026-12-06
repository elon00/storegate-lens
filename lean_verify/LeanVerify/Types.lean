-- Grounded in storegate-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def storegate_lensUnitCostWei : Nat := 100000
def storegate_lensMaxCap : Nat := 10000
def storegate_lensDecimals : Nat := 18
inductive StoregateLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
