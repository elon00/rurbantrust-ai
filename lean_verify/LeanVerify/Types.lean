-- Grounded in rurbantrust-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def rurbantrust_aiQuotaCap : Nat := 10000
def rurbantrust_aiEpochUnit : Nat := 100000
inductive RurbantrustAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
