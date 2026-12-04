import LeanVerify.Correctness
namespace LeanVerify
def curvatInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (curvatMint curvatInit 2 (2 * curvatUnitCostWei)).isSome = true := by decide
example : curvatMint { curvatInit with locked := 2 } 1 curvatUnitCostWei = none := by decide
example : curvatAcceptOwner curvatInit 0 = none := by decide
end LeanVerify
