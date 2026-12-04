import LeanVerify.Invariants
namespace LeanVerify
theorem combx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : combxMint st amt val = none := by
  simp [combxMint, hLock]

theorem combx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * combxUnitCostWei) : combxMint st amt val = none := by
  unfold combxMint
  simp [Nat.not_le_of_lt hUnder]

theorem combx_zero_owner_rejected (st : ContractState) :
    combxAcceptOwner st 0 = none := by
  simp [combxAcceptOwner]
end LeanVerify
