-- Grounded in demis-hassabis-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def demis_hassabis_aiUnitCostWei : Nat := 1
def demis_hassabis_aiMaxCap : Nat := 10000
def demis_hassabis_aiDecimals : Nat := 9
inductive DemisHassabisAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
