-- Grounded in kaushaltrust-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def kaushaltrust_aiQuotaCap : Nat := 10000
def kaushaltrust_aiEpochUnit : Nat := 100000
inductive KaushaltrustAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
