-- Grounded in astral-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def astral_runUnitCostWei : Nat := 100000
def astral_runMaxCap : Nat := 10000
def astral_runDecimals : Nat := 18
inductive AstralRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
