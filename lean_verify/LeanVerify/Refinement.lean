import LeanVerify.Correctness
namespace LeanVerify
def astral_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (astral_runMint astral_runInit 2 (2 * astral_runUnitCostWei)).isSome = true := by decide
example : astral_runMint { astral_runInit with locked := 2 } 1 astral_runUnitCostWei = none := by decide
example : astral_runAcceptOwner astral_runInit 0 = none := by decide
end LeanVerify
