import LeanVerify.Invariants
namespace LeanVerify
theorem dinar_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dinarMint st amt val = none := by
  simp [dinarMint, hLock]

theorem dinar_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dinarUnitCostWei) : dinarMint st amt val = none := by
  unfold dinarMint
  simp [Nat.not_le_of_lt hUnder]

theorem dinar_zero_owner_rejected (st : ContractState) :
    dinarAcceptOwner st 0 = none := by
  simp [dinarAcceptOwner]
end LeanVerify
