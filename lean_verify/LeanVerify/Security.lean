import LeanVerify.Invariants
namespace LeanVerify
theorem demis_hassabis_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : demis_hassabis_aiMint st amt val = none := by
  simp [demis_hassabis_aiMint, hLock]

theorem demis_hassabis_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * demis_hassabis_aiUnitCostWei) : demis_hassabis_aiMint st amt val = none := by
  unfold demis_hassabis_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem demis_hassabis_ai_zero_owner_rejected (st : ContractState) :
    demis_hassabis_aiAcceptOwner st 0 = none := by
  simp [demis_hassabis_aiAcceptOwner]
end LeanVerify
