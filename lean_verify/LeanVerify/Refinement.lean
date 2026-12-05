import LeanVerify.Correctness
namespace LeanVerify
def cloakx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cloakx_gateMint cloakx_gateInit 2 (2 * cloakx_gateUnitCostWei)).isSome = true := by decide
example : cloakx_gateMint { cloakx_gateInit with locked := 2 } 1 cloakx_gateUnitCostWei = none := by decide
example : cloakx_gateAcceptOwner cloakx_gateInit 0 = none := by decide
end LeanVerify
