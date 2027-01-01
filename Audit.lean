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

#check C19SchrodingerPoisson.psi_force_expansion
#check C19SchrodingerPoisson.chi_force_expansion
#check C19SchrodingerPoisson.SpatialSample.scaled_bound
#check C19SchrodingerPoisson.choquard_live_slow_time_convergence

#print axioms C19Madelung.Launch.live_directionalRate_balance
#print axioms C19Madelung.native_directional_rate_error
#print axioms C19Madelung.RaySamples.rate_limit
#print axioms C19Madelung.RaySamples.rate_limit_of_quadratic_error
#print axioms C19Madelung.MatterJet.stress_madelung
#print axioms C19Madelung.standing_force_balance
#print axioms C19Madelung.choquard_standing_madelung

#check C19SchrodingerPoisson.live_error_updates
#check C19SchrodingerPoisson.bond_bound_from_energy
#check C19SchrodingerPoisson.slow_outgoing_admissible
#check C19SchrodingerPoisson.slow_step_feedback_bound

#print axioms C19Madelung.Launch.live_neighbor_error_step
#print axioms C19Madelung.incoming_controls_scaled_neighbors
#print axioms C19Madelung.incoming_controls_scaled_weak_current
#print axioms C19Madelung.Launch.outgoing_scaled_weak_current
#print axioms C19Madelung.Launch.moving_relative_work
#print axioms C19Madelung.Launch.moving_slow_window
#print axioms C19Madelung.choquard_moving_reference
#print axioms C19Madelung.traveling_regulator_temporal_parts

#print axioms C19Madelung.boosted_continuum_pair
#print axioms C19Madelung.moving_sample_bond_phase
#print axioms C19Madelung.boosted_matter_ray_weight
#print axioms C19Madelung.moving_samples_native_defects
#print axioms C19Madelung.moving_sample_pointwise_consistency
#print axioms C19Madelung.moving_sample_matter_centering
#print axioms C19Madelung.exists_nonzero_moving_sample
#print axioms C19Madelung.moving_native_sample_bond_phase
#print axioms C19Madelung.boosted_time_second_weights
#print axioms C19Madelung.boosted_product_ray_weight
#print axioms C19Madelung.moving_samples_residual_with_profile_caps
#print axioms C19Madelung.moving_defect_l2_of_radial
#print axioms C19Madelung.moving_sample_amplitude_budgets
#print axioms C19Madelung.moving_choquard_joint_l2_residual
#print axioms C19Madelung.moving_sample_bond_norms
#print axioms C19Madelung.moving_sample_area_norm
#print axioms C19Madelung.moving_samples_temporal_budget
#print axioms C19Madelung.live_tracks_moving_choquard
#print axioms C19Madelung.live_tracks_moving_choquard_with_incoming
#print axioms C19Madelung.incoming_input_transfer
#print axioms C19Madelung.launchFromComparison_clipped_eq
#print axioms C19Madelung.exists_live_moving_choquard
#print axioms C19Madelung.translated_newtonian_kernel
#print axioms C19Madelung.exists_live_moving_newtonian_kernel
