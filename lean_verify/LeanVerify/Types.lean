-- Grounded in cloakx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cloakx_gateUnitCostWei : Nat := 100000
def cloakx_gateMaxCap : Nat := 10000
def cloakx_gateDecimals : Nat := 18
inductive CloakxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
