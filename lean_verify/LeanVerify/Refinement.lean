import LeanVerify.Correctness
namespace LeanVerify
def demis_hassabis_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (demis_hassabis_aiMint demis_hassabis_aiInit 2 (2 * demis_hassabis_aiUnitCostWei)).isSome = true := by decide
example : demis_hassabis_aiMint { demis_hassabis_aiInit with locked := 2 } 1 demis_hassabis_aiUnitCostWei = none := by decide
example : demis_hassabis_aiAcceptOwner demis_hassabis_aiInit 0 = none := by decide
end LeanVerify
