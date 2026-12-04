import LeanVerify.Correctness
namespace LeanVerify
def entropInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (entropMint entropInit 2 (2 * entropUnitCostWei)).isSome = true := by decide
example : entropMint { entropInit with locked := 2 } 1 entropUnitCostWei = none := by decide
example : entropAcceptOwner entropInit 0 = none := by decide
end LeanVerify
