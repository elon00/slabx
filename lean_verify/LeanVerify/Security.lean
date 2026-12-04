import LeanVerify.Invariants
namespace LeanVerify
theorem slabx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : slabxMint st amt val = none := by
  simp [slabxMint, hLock]

theorem slabx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * slabxUnitCostWei) : slabxMint st amt val = none := by
  unfold slabxMint
  simp [Nat.not_le_of_lt hUnder]

theorem slabx_zero_owner_rejected (st : ContractState) :
    slabxAcceptOwner st 0 = none := by
  simp [slabxAcceptOwner]
end LeanVerify
