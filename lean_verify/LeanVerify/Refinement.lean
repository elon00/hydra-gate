import LeanVerify.Correctness
namespace LeanVerify
def hydra_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hydra_gateMint hydra_gateInit 2 (2 * hydra_gateUnitCostWei)).isSome = true := by decide
example : hydra_gateMint { hydra_gateInit with locked := 2 } 1 hydra_gateUnitCostWei = none := by decide
example : hydra_gateAcceptOwner hydra_gateInit 0 = none := by decide
end LeanVerify
