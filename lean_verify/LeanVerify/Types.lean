-- Grounded in hydra-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hydra_gateUnitCostWei : Nat := 100000
def hydra_gateMaxCap : Nat := 10000
def hydra_gateDecimals : Nat := 18
inductive HydraGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
