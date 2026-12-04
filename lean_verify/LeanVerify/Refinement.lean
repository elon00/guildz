import LeanVerify.Correctness
namespace LeanVerify
def guildzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (guildzMint guildzInit 2 (2 * guildzUnitCostWei)).isSome = true := by decide
example : guildzMint { guildzInit with locked := 2 } 1 guildzUnitCostWei = none := by decide
example : guildzAcceptOwner guildzInit 0 = none := by decide
end LeanVerify
