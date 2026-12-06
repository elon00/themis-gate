import LeanVerify.Correctness
namespace LeanVerify
def themis_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (themis_gateMint themis_gateInit 2 (2 * themis_gateUnitCostWei)).isSome = true := by decide
example : themis_gateMint { themis_gateInit with locked := 2 } 1 themis_gateUnitCostWei = none := by decide
example : themis_gateAcceptOwner themis_gateInit 0 = none := by decide
end LeanVerify
