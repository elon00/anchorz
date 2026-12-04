import LeanVerify.Correctness
namespace LeanVerify
def anchorzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (anchorzMint anchorzInit 2 (2 * anchorzUnitCostWei)).isSome = true := by decide
example : anchorzMint { anchorzInit with locked := 2 } 1 anchorzUnitCostWei = none := by decide
example : anchorzAcceptOwner anchorzInit 0 = none := by decide
end LeanVerify
