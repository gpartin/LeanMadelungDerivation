import LeanMadelungDerivation

open Lean Elab Command

run_cmd do
  let env ← getEnv
  for i in [:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if Name.isPrefixOf `LeanMadelungDerivation mod then
      logInfo m!"MADELUNG_AUDITED_MODULE {mod}"
      for decl in env.header.moduleData[i]!.constNames do
        let some info := env.find? decl | throwError "Missing declaration {decl}"
        if info.isUnsafe then throwError "Unsafe production declaration {decl}"
        for ax in ← Lean.collectAxioms decl do
          unless ax == ``propext || ax == ``Classical.choice || ax == ``Quot.sound do
            throwError "Unexpected axiom {ax} in {decl}"
  logInfo "MADELUNG_ENVIRONMENT_AUDIT_PASS"

#check C19SchrodingerPoisson.infinite_history_eq
#check C19SchrodingerPoisson.live_weak_charge_step
#check C19SchrodingerPoisson.polarized_matter_supported
#check Ehrenfest.localMomentum

#print axioms C19Madelung.Launch.area_next_eq_drift_add_force
#print axioms C19Madelung.momentum_eq_ehrenfest
#print axioms C19Madelung.Launch.live_local_momentum_balance
#print axioms C19Madelung.Launch.chargeMoment_second_difference
