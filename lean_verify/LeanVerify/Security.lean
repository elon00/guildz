import LeanVerify.Invariants
namespace LeanVerify
theorem guildz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : guildzMint st amt val = none := by
  simp [guildzMint, hLock]

theorem guildz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * guildzUnitCostWei) : guildzMint st amt val = none := by
  unfold guildzMint
  simp [Nat.not_le_of_lt hUnder]

theorem guildz_zero_owner_rejected (st : ContractState) :
    guildzAcceptOwner st 0 = none := by
  simp [guildzAcceptOwner]
end LeanVerify
