import LeanVerify.Correctness
namespace LeanVerify
def combxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (combxMint combxInit 2 (2 * combxUnitCostWei)).isSome = true := by decide
example : combxMint { combxInit with locked := 2 } 1 combxUnitCostWei = none := by decide
example : combxAcceptOwner combxInit 0 = none := by decide
end LeanVerify
