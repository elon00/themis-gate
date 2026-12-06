-- Grounded in themis-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def themis_gateUnitCostWei : Nat := 100000
def themis_gateMaxCap : Nat := 10000
def themis_gateDecimals : Nat := 18
inductive ThemisGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
