import LeanVerify.Invariants
namespace LeanVerify
theorem warrant_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : warrantMint st amt val = none := by
  simp [warrantMint, hLock]

theorem warrant_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * warrantUnitCostWei) : warrantMint st amt val = none := by
  unfold warrantMint
  simp [Nat.not_le_of_lt hUnder]

theorem warrant_zero_owner_rejected (st : ContractState) :
    warrantAcceptOwner st 0 = none := by
  simp [warrantAcceptOwner]
end LeanVerify
