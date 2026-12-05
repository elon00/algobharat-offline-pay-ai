-- Grounded in algobharat-offline-pay-ai (contracts/ABOFFProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def algobharat_offline_pay_aiUnitCostWei : Nat := 100000
def algobharat_offline_pay_aiMaxCap : Nat := 10000
def algobharat_offline_pay_aiDecimals : Nat := 9
inductive AlgobharatOfflinePayAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
