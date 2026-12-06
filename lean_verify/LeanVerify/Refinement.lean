import LeanVerify.Correctness
namespace LeanVerify
def melanocetus_black_anglerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (melanocetus_black_anglerMint melanocetus_black_anglerInit 2 (2 * melanocetus_black_anglerUnitCostWei)).isSome = true := by decide
example : melanocetus_black_anglerMint { melanocetus_black_anglerInit with locked := 2 } 1 melanocetus_black_anglerUnitCostWei = none := by decide
example : melanocetus_black_anglerAcceptOwner melanocetus_black_anglerInit 0 = none := by decide
end LeanVerify
