-- Grounded in banach-tarski-multiplier (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def banach_tarski_multiplierUnitCostWei : Nat := 100000
def banach_tarski_multiplierMaxCap : Nat := 10000
def banach_tarski_multiplierDecimals : Nat := 18
inductive BanachTarskiMultiplierErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
