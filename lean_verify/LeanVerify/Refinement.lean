import LeanVerify.Correctness
namespace LeanVerify
def dinarInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dinarMint dinarInit 2 (2 * dinarUnitCostWei)).isSome = true := by decide
example : dinarMint { dinarInit with locked := 2 } 1 dinarUnitCostWei = none := by decide
example : dinarAcceptOwner dinarInit 0 = none := by decide
end LeanVerify
