import LeanVerify.Invariants
namespace LeanVerify
theorem entrop_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : entropMint st amt val = none := by
  simp [entropMint, hLock]

theorem entrop_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * entropUnitCostWei) : entropMint st amt val = none := by
  unfold entropMint
  simp [Nat.not_le_of_lt hUnder]

theorem entrop_zero_owner_rejected (st : ContractState) :
    entropAcceptOwner st 0 = none := by
  simp [entropAcceptOwner]
end LeanVerify
