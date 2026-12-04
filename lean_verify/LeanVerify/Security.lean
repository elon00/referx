import LeanVerify.Invariants
namespace LeanVerify
theorem referx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : referxMint st amt val = none := by
  simp [referxMint, hLock]

theorem referx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * referxUnitCostWei) : referxMint st amt val = none := by
  unfold referxMint
  simp [Nat.not_le_of_lt hUnder]

theorem referx_zero_owner_rejected (st : ContractState) :
    referxAcceptOwner st 0 = none := by
  simp [referxAcceptOwner]
end LeanVerify
