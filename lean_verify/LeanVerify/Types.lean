-- Grounded in casimir-vacuum-energy-fee (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def casimir_vacuum_energy_feeUnitCostWei : Nat := 100000
def casimir_vacuum_energy_feeMaxCap : Nat := 10000
def casimir_vacuum_energy_feeDecimals : Nat := 18
inductive CasimirVacuumEnergyFeeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
