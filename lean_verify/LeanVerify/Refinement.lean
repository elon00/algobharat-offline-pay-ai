import LeanVerify.Correctness
namespace LeanVerify
def algobharat_offline_pay_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (algobharat_offline_pay_aiMint algobharat_offline_pay_aiInit 2 (2 * algobharat_offline_pay_aiUnitCostWei)).isSome = true := by decide
example : algobharat_offline_pay_aiMint { algobharat_offline_pay_aiInit with locked := 2 } 1 algobharat_offline_pay_aiUnitCostWei = none := by decide
example : algobharat_offline_pay_aiAcceptOwner algobharat_offline_pay_aiInit 0 = none := by decide
end LeanVerify
