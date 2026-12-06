-- Grounded in surakshaledger-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def surakshaledger_aiQuotaCap : Nat := 10000
def surakshaledger_aiEpochUnit : Nat := 100000
inductive SurakshaledgerAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
