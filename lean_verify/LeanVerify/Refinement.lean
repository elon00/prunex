import LeanVerify.Correctness
namespace LeanVerify
def prunexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (prunexMint prunexInit 2 (2 * prunexUnitCostWei)).isSome = true := by decide
example : prunexMint { prunexInit with locked := 2 } 1 prunexUnitCostWei = none := by decide
example : prunexAcceptOwner prunexInit 0 = none := by decide
end LeanVerify
