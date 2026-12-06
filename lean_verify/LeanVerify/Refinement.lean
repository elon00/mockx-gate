import LeanVerify.Correctness
namespace LeanVerify
def mockx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mockx_gateMint mockx_gateInit 2 (2 * mockx_gateUnitCostWei)).isSome = true := by decide
example : mockx_gateMint { mockx_gateInit with locked := 2 } 1 mockx_gateUnitCostWei = none := by decide
example : mockx_gateAcceptOwner mockx_gateInit 0 = none := by decide
end LeanVerify
