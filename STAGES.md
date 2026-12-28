# Madelung derivation stages

## 1. Exact live native momentum and weak continuity

The source is the v40.5 C19Core V3.7 two-field action and synchronous centered update at the revision pinned in `lakefile.toml`. Work on the infinite cubic lattice in the invariant one-component-per-field polarization.

1. Use `C19SchrodingerPoisson.infinite_history_eq` to identify the polarized evolution with the full action update. Both fields remain live for arbitrary initial layers in this sector.
2. Apply the centered step to the exterior-area product and expand both endpoint corrections of each directed bond. Contract the resulting current change with the C19 offsets. Lean records this in `Launch.live_local_momentum_balance`.
3. Identify the directional normalization against `Ehrenfest.localMomentum` and use `C19SchrodingerPoisson.live_weak_charge_step` with a coordinate test. For compact initial matter, `Launch.chargeMoment_second_difference` uses `polarized_matter_supported` to obtain finite sums valid on the infinite lattice.

The step comparison uses the same two committed layers and the unmodified reciprocal accelerations. A homogeneous snapshot supplies a normalization check. Signed native link charge is distinct from squared-amplitude density. The calculation is algebraic and uses no simulation.

## 2. Identify stress and force in the weak balance

The local constitutive calculation is verified in the one-component-per-field polarization.

1. [SlowMomentum.lean](LeanMadelungDerivation/SlowMomentum.lean) writes the exact live directional momentum change relative to the drift as a linear current rate and a quadratic remainder. It subtracts the carrier term from the full Ψ force on the common weak matter and regulator profiles. The native χ force produces the reciprocal Poisson source on those same profiles, with explicit stencil and nonlinear remainders.
2. [RateError.lean](LeanMadelungDerivation/RateError.lean) transfers the matter-force estimate through both endpoints of each directed C19 bond. Bounded sample amplitudes and a bounded Taylor and native force-tail budget give a directional-rate error quadratic in the mesh. This is consistency on sampled envelope profiles.
3. [ContinuumReadout.lean](LeanMadelungDerivation/ContinuumReadout.lean) takes the spatial derivative of the normalized directional rate. The C19 second moment fixes the coefficient. The force is −ρ ∂ₐV in phase-current units. It comes from the difference in χ-induced slow phase rates at the bond endpoints.
4. [ContinuumStress.lean](LeanMadelungDerivation/ContinuumStress.lean) proves continuity and momentum for the common envelope and its derivative values. The polynomial stress applies at nodes. At positive density it splits into convection and quantum stress. Coordinate derivative hypotheses refer to one resolved envelope, including the contracted third derivative for the gradient of its Laplacian.

In the native-coordinate slow scaling, D = 6/19, ρ = |A|² and j = Im(conj(A) ∇A). The equations in phase-current units are

~~~text
∂τρ + 2D div j = 0
∂τjₐ + Σᵦ ∂ᵦTₐᵦ = −ρ ∂ₐV
12 ΔV = 19ρ

Tₐᵦ = 2D Re(conj(∂ₐA) ∂ᵦA) − (D/2) ∂ₐ∂ᵦρ

For ρ > 0:
Tₐᵦ = 2D jₐjᵦ/ρ + (D/2)[(∂ₐρ)(∂ᵦρ)/ρ − ∂ₐ∂ᵦρ]
~~~

The continuity flux is 2Dj. Its momentum equation uses the same balance multiplied by 2D.

## 3. Close the standing branch and delimit moving solutions

[StandingMadelung.lean](LeanMadelungDerivation/StandingMadelung.lean) proves the derivative of the Bohm potential Q = −D Δ√ρ/√ρ away from nodes and the standing balance V + Q = frequency on the nonzero region of the real profile. The standing phase gives zero current. One theorem couples those continuum equilibrium equations to the exact same nonzero Choquard witnesses and live Ψ–χ field-tracking bounds over every fixed slow-time interval. For a real standing amplitude, ΔA/A equals Δ|A|/|A| locally away from zeros.

## 4. Propagate neighboring errors for moving references

- [NeighborMomentum.lean](LeanMadelungDerivation/NeighborMomentum.lean) subtracts both exact native updates across a C19 bond. The regulator and matter errors keep their reciprocal forces and the spatial reference defects. The incoming energy controls the square sum of both directed errors.
- At spatial mesh t² the weak fields have amplitude scale t⁴. Weighting by physical volume multiplies the ℓ² norm by t³ before the amplitude and difference normalizations divide it by t⁶. A lattice energy norm of Lt⁵ therefore gives normalized neighboring errors bounded by 5Lt² in the physical-volume-weighted square norm.
- [WeakCurrentLimit.lean](LeanMadelungDerivation/WeakCurrentLimit.lean) includes the live χ error in the exterior-area field and bounds the spatially tested bond-current error by a constant times t². The test has bounded physical square norm. [LiveNeighborWindow.lean](LeanMadelungDerivation/LiveNeighborWindow.lean) obtains this error on the freely advanced native layer from the incoming bounds and smooth comparison data. It also extracts full-window bond control for standing references from the existing live energy proof.
- [MovingWork.lean](LeanMadelungDerivation/MovingWork.lean) includes the temporal increment of the regulator reference explicitly in the compensated work. [MovingWindow.lean](LeanMadelungDerivation/MovingWindow.lean) propagates the incoming energy and bond estimates over a fixed slow-time interval from the two matched initial layers, assuming spatial and temporal budgets for the reference alone.
- [TravelingReference.lean](LeanMadelungDerivation/TravelingReference.lean) constructs a continuum comparison with nonzero translation velocity from the nonzero Choquard profile. The moving density obeys continuity and the translated regulator obeys the same Poisson and Bohm balance. The continuum current is nonzero at the moving profile center. [TravelingSamples.lean](LeanMadelungDerivation/TravelingSamples.lean) bounds the regulator’s time increment and midpoint correction when the comparison moves along a C19 direction and the timestep satisfies the stated refinement bound.

## 5. Certify the moving samples

- [BoostedPhase.lean](LeanMadelungDerivation/BoostedPhase.lean) verifies the actual time derivative and the two continuum equations with one boosted Choquard envelope and its translated regulator. [BoostedWitness.lean](LeanMadelungDerivation/BoostedWitness.lean) supplies nonzero initial lattice density and moving continuum current for the same Choquard witness.
- [BoostedLattice.lean](LeanMadelungDerivation/BoostedLattice.lean) samples the moving pair at each slow tick and retains the exact centered carrier. It proves the exact relation between the native defects and the carrier-frame defects. The Ψ defect transforms by the middle-layer carrier. The reciprocal χ force and its defect are unchanged by this frame change.
- [BoostedRays.lean](LeanMadelungDerivation/BoostedRays.lean) and [BoostedSpatial.lean](LeanMadelungDerivation/BoostedSpatial.lean) identify the C19 directional trace with the boosted Laplacian and give the local stencil bound. [BoostedWeightedRays.lean](LeanMadelungDerivation/BoostedWeightedRays.lean) transfers weighted standing derivatives through the complex boost.
- [BoostedTime.lean](LeanMadelungDerivation/BoostedTime.lean) controls the actual time quotients of both fields. [BoostedConsistency.lean](LeanMadelungDerivation/BoostedConsistency.lean) gives the exact Ψ phase across a C19 bond and combines the space and time caps into a joint sitewise bound with both nonlinear force tails retained. [BoostedAlignment.lean](LeanMadelungDerivation/BoostedAlignment.lean) proves exact carrier alignment and the resulting second-order time error of the sampled Ψ midpoint.

- [BoostedWeightedTime.lean](LeanMadelungDerivation/BoostedWeightedTime.lean) proves weighted time derivative bounds on the same translating pair. [BoostedProfileResidual.lean](LeanMadelungDerivation/BoostedProfileResidual.lean) chooses the local Taylor caps from that profile. [MovingRadialSummation.lean](LeanMadelungDerivation/MovingRadialSummation.lean) proves the infinite-lattice square-norm bound for inverse-square radial decay and adapts the existing exact native force-tail estimates to that weight.
- [MovingAmplitudeBudget.lean](LeanMadelungDerivation/MovingAmplitudeBudget.lean) applies a fixed dilation to the same moving samples and verifies the matter and regulator amplitude, far-field and spatial-norm thresholds uniformly within a fixed slow-time interval.

[MovingJointResidual.lean](LeanMadelungDerivation/MovingJointResidual.lean) certifies both normalized native defects at lattice square-norm scale δ⁹ for this same sampled profile, uniformly through a fixed slow-time horizon. The proof keeps the matter stencil, product stencil, and higher native force terms in both equations.

- [MovingBondNorms.lean](LeanMadelungDerivation/MovingBondNorms.lean), [MovingAreaNorm.lean](LeanMadelungDerivation/MovingAreaNorm.lean), and [MovingTemporalCertificate.lean](LeanMadelungDerivation/MovingTemporalCertificate.lean) establish the spatial bonds, area stencil, and carrier-aligned time budgets on the same samples.

## 6. Close the moving Choquard branch

[MovingChoquardConvergence.lean](LeanMadelungDerivation/MovingChoquardConvergence.lean) starts the exact centered update with the two sampled initial layers and proves live Ψ–χ tracking uniformly across the lattice and the full prescribed slow-time interval. Both errors divided by the native weak amplitude scale t⁴ are bounded by a fixed constant times t. The ℓ² norms of their directed C19 bond errors are bounded by a fixed constant times t⁵ on the same interval. The phase is an axial Galilean boost of the nonzero Choquard profile. Its continuum current at the moving center is nonzero. The dilation is fixed throughout mesh refinement, and the timestep satisfies explicit stability and refinement bounds. The time cutoff is used only in comparison bounds, with the exact same native initialization and freely evolving state on the target interval.

This closes finite slow-time field and directed-bond convergence for the moving Choquard branch in the declared invariant polarization. The continuum stress theorem and the tested lattice current estimate have their own analytic hypotheses. General convergence of the differentiated lattice momentum balance to the continuum stress divergence and operational clock and ruler calibration are separate questions.

Framework specification SHA-256 `57b5efb0c7a2121d3c7c0f8bdf1db5f8d5d82b0e47b166c90dded42c4a61cb33`. Framework lock SHA-256 `aa0c54a4adb7a4cc34732a7f4ed6f0c84dc24c1792cdfc629b66cb1da963bc76`. These are lattice-coordinate statements.
