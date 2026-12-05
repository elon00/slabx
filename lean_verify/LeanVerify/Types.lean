-- Grounded in slabx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def slabxUnitCostWei : Nat := 1
def slabxMaxCap : Nat := 10000
def slabxDecimals : Nat := 9
inductive SlabxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
