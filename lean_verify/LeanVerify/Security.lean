import LeanVerify.Invariants
namespace LeanVerify
theorem curvat_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : curvatMint st amt val = none := by
  simp [curvatMint, hLock]

theorem curvat_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * curvatUnitCostWei) : curvatMint st amt val = none := by
  unfold curvatMint
  simp [Nat.not_le_of_lt hUnder]

theorem curvat_zero_owner_rejected (st : ContractState) :
    curvatAcceptOwner st 0 = none := by
  simp [curvatAcceptOwner]
end LeanVerify
