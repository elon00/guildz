-- Grounded in guildz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def guildzUnitCostWei : Nat := 1
def guildzMaxCap : Nat := 10000
def guildzDecimals : Nat := 9
inductive GuildzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
