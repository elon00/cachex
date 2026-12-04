import LeanVerify.Correctness
namespace LeanVerify
def cachexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cachexMint cachexInit 2 (2 * cachexUnitCostWei)).isSome = true := by decide
example : cachexMint { cachexInit with locked := 2 } 1 cachexUnitCostWei = none := by decide
example : cachexAcceptOwner cachexInit 0 = none := by decide
end LeanVerify
