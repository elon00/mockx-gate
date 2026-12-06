-- Grounded in mockx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mockx_gateUnitCostWei : Nat := 100000
def mockx_gateMaxCap : Nat := 10000
def mockx_gateDecimals : Nat := 18
inductive MockxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
