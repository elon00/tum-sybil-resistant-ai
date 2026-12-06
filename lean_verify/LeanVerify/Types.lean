-- Grounded in tum-sybil-resistant-ai (contracts/TUMSYBILProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def tum_sybil_resistant_aiUnitCostWei : Nat := 100000
def tum_sybil_resistant_aiMaxCap : Nat := 10000
def tum_sybil_resistant_aiDecimals : Nat := 9
inductive TumSybilResistantAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
