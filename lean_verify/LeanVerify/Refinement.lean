import LeanVerify.Correctness
namespace LeanVerify
def storegate_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (storegate_lensMint storegate_lensInit 2 (2 * storegate_lensUnitCostWei)).isSome = true := by decide
example : storegate_lensMint { storegate_lensInit with locked := 2 } 1 storegate_lensUnitCostWei = none := by decide
example : storegate_lensAcceptOwner storegate_lensInit 0 = none := by decide
end LeanVerify
