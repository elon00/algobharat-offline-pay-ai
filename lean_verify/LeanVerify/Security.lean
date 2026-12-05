import LeanVerify.Invariants
namespace LeanVerify
theorem algobharat_offline_pay_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : algobharat_offline_pay_aiMint st amt val = none := by
  simp [algobharat_offline_pay_aiMint, hLock]

theorem algobharat_offline_pay_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * algobharat_offline_pay_aiUnitCostWei) : algobharat_offline_pay_aiMint st amt val = none := by
  unfold algobharat_offline_pay_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem algobharat_offline_pay_ai_zero_owner_rejected (st : ContractState) :
    algobharat_offline_pay_aiAcceptOwner st 0 = none := by
  simp [algobharat_offline_pay_aiAcceptOwner]
end LeanVerify
