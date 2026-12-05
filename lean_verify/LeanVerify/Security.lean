import LeanVerify.Invariants
namespace LeanVerify
theorem astral_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : astral_runMint st amt val = none := by
  simp [astral_runMint, hLock]

theorem astral_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * astral_runUnitCostWei) : astral_runMint st amt val = none := by
  unfold astral_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem astral_run_zero_owner_rejected (st : ContractState) :
    astral_runAcceptOwner st 0 = none := by
  simp [astral_runAcceptOwner]
end LeanVerify
