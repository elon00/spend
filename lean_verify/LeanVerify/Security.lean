import LeanVerify.Invariants
namespace LeanVerify
theorem spend_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spendMint st amt val = none := by
  simp [spendMint, hLock]

theorem spend_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spendUnitCostWei) : spendMint st amt val = none := by
  unfold spendMint
  simp [Nat.not_le_of_lt hUnder]

theorem spend_zero_owner_rejected (st : ContractState) :
    spendAcceptOwner st 0 = none := by
  simp [spendAcceptOwner]
end LeanVerify
