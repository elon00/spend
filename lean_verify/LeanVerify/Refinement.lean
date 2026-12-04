import LeanVerify.Correctness
namespace LeanVerify
def spendInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spendMint spendInit 2 (2 * spendUnitCostWei)).isSome = true := by decide
example : spendMint { spendInit with locked := 2 } 1 spendUnitCostWei = none := by decide
example : spendAcceptOwner spendInit 0 = none := by decide
end LeanVerify
