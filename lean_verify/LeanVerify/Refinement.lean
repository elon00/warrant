import LeanVerify.Correctness
namespace LeanVerify
def warrantInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (warrantMint warrantInit 2 (2 * warrantUnitCostWei)).isSome = true := by decide
example : warrantMint { warrantInit with locked := 2 } 1 warrantUnitCostWei = none := by decide
example : warrantAcceptOwner warrantInit 0 = none := by decide
end LeanVerify
