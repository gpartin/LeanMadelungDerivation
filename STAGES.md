# Madelung derivation stages

## 1. Exact live native momentum and weak continuity

The source is the v40.5 C19Core V3.7 two-field action and synchronous centered update at the revision pinned in `lakefile.toml`. Work on the infinite cubic lattice in the invariant one-component-per-field polarization.

1. Use `C19SchrodingerPoisson.infinite_history_eq` to identify the polarized evolution with the full action update. Both fields remain live for arbitrary initial layers in this sector.
2. Apply the centered step to the exterior-area product and expand both endpoint corrections of each directed bond. Contract the resulting current change with the C19 offsets. Lean records this in `Launch.live_local_momentum_balance`.
3. Identify the directional normalization against `Ehrenfest.localMomentum` and use `C19SchrodingerPoisson.live_weak_charge_step` with a coordinate test. For compact initial matter, `Launch.chargeMoment_second_difference` uses `polarized_matter_supported` to obtain finite sums valid on the infinite lattice.

The step comparison uses the same two committed layers and the unmodified reciprocal accelerations. A homogeneous snapshot supplies a normalization check. Signed native link charge is distinct from squared-amplitude density. The calculation is algebraic and uses no simulation.

## 2. Identify stress and force in the weak balance

Derive a spatial divergence and the χ-mediated forcing from the bond and onsite terms, using the same live history. Show how the carrier-normalized charge and C19 momentum converge to the density and flux of the same envelope. Reuse the Schrödinger–Poisson carrier/source estimates and the Ehrenfest directional normalization. The Ehrenfest free and homogeneous laws do not provide the inhomogeneous force estimate.

## 3. Identify the continuum Madelung equation

Take the controlled joint long-wave and slow-time limit. Identify the convective stress, quantum stress and the force supplied by the limiting Poisson potential. Use a weak formulation across zeros and state explicit conditions for the velocity and Bohm-potential form away from zeros. The existing nonzero standing Schrödinger–Poisson convergence result alone cannot justify general time-dependent Madelung convergence. State the limiting class with the eventual theorem.
