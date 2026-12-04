import LeanVerify.Invariants
namespace LeanVerify
theorem cachex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cachexMint st amt val = none := by
  simp [cachexMint, hLock]

theorem cachex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cachexUnitCostWei) : cachexMint st amt val = none := by
  unfold cachexMint
  simp [Nat.not_le_of_lt hUnder]

theorem cachex_zero_owner_rejected (st : ContractState) :
    cachexAcceptOwner st 0 = none := by
  simp [cachexAcceptOwner]
end LeanVerify
