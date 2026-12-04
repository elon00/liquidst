import LeanVerify.Correctness
namespace LeanVerify
def liquidstInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (liquidstMint liquidstInit 2 (2 * liquidstUnitCostWei)).isSome = true := by decide
example : liquidstMint { liquidstInit with locked := 2 } 1 liquidstUnitCostWei = none := by decide
example : liquidstAcceptOwner liquidstInit 0 = none := by decide
end LeanVerify
