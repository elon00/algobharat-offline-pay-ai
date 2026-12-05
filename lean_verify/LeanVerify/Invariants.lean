import LeanVerify.Transitions
namespace LeanVerify
def algobharat_offline_pay_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= algobharat_offline_pay_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
