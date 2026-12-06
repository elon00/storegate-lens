import LeanVerify.Invariants
namespace LeanVerify
theorem storegate_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : storegate_lensMint st amt val = none := by
  simp [storegate_lensMint, hLock]

theorem storegate_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * storegate_lensUnitCostWei) : storegate_lensMint st amt val = none := by
  unfold storegate_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem storegate_lens_zero_owner_rejected (st : ContractState) :
    storegate_lensAcceptOwner st 0 = none := by
  simp [storegate_lensAcceptOwner]
end LeanVerify
