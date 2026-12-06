import LeanVerify.Correctness
namespace LeanVerify
def tum_sybil_resistant_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tum_sybil_resistant_aiMint tum_sybil_resistant_aiInit 2 (2 * tum_sybil_resistant_aiUnitCostWei)).isSome = true := by decide
example : tum_sybil_resistant_aiMint { tum_sybil_resistant_aiInit with locked := 2 } 1 tum_sybil_resistant_aiUnitCostWei = none := by decide
example : tum_sybil_resistant_aiAcceptOwner tum_sybil_resistant_aiInit 0 = none := by decide
end LeanVerify
