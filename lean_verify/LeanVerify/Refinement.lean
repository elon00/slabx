import LeanVerify.Correctness
namespace LeanVerify
def slabxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (slabxMint slabxInit 2 (2 * slabxUnitCostWei)).isSome = true := by decide
example : slabxMint { slabxInit with locked := 2 } 1 slabxUnitCostWei = none := by decide
example : slabxAcceptOwner slabxInit 0 = none := by decide
end LeanVerify
