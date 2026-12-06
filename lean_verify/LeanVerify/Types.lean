-- Grounded in melanocetus-black-angler (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def melanocetus_black_anglerUnitCostWei : Nat := 100000
def melanocetus_black_anglerMaxCap : Nat := 10000
def melanocetus_black_anglerDecimals : Nat := 18
inductive MelanocetusBlackAnglerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
