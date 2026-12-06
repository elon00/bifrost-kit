import LeanVerify.Invariants
namespace LeanVerify
theorem bifrost_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bifrost_kitMint st amt val = none := by
  simp [bifrost_kitMint, hLock]

theorem bifrost_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bifrost_kitUnitCostWei) : bifrost_kitMint st amt val = none := by
  unfold bifrost_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem bifrost_kit_zero_owner_rejected (st : ContractState) :
    bifrost_kitAcceptOwner st 0 = none := by
  simp [bifrost_kitAcceptOwner]
end LeanVerify
