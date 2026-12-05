import LeanVerify.Correctness
namespace LeanVerify
def siegeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (siegeMint siegeInit 2 (2 * siegeUnitCostWei)).isSome = true := by decide
example : siegeMint { siegeInit with locked := 2 } 1 siegeUnitCostWei = none := by decide
example : siegeAcceptOwner siegeInit 0 = none := by decide
end LeanVerify
