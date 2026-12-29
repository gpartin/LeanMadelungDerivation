# Lean Madelung Derivation

This project starts from the v40.5 C19Core V3.7 action. It develops the Madelung density and momentum equations from the native centered update in the invariant polarization used by the Schrödinger–Poisson project. In this polarization the active complex matter and regulator components are p and c. Both advance from the same two committed layers with their own full action-derived forces. Their active exterior-area component is w = c p.

## First result

- [NativeMomentum.lean](LeanMadelungDerivation/NativeMomentum.lean) proves the exact change in directional matter momentum for each site and time step. For the next area field, the centered extrapolation receives a correction proportional to h² from each native force and the exact product of the two forces at order h⁴. The bond balance includes both endpoints and the product of their corrections.
- The directional momentum is exactly the Ehrenfest bond observable evaluated on w and divided by 361. At a uniform c = 19 snapshot it recovers the Ehrenfest observable on p.
- The spatial first moment of the signed, staggered matter charge advances by the summed directional current. Its second difference equals the change of that current times −12h² in the source convention. Compact initial matter gives the required finite sums by native propagation. The regulator can extend across the entire lattice.

The result is a balance for a matter phase current in one invariant polarization. It supplies a weak density and momentum starting point at zeros of the matter field, where dividing by density would be undefined. Positivity of a carrier-normalized density and identification of the current with continuum fluid momentum require a suitable limiting class. See [STAGES.md](STAGES.md) for the precise claims and next steps.

## Continuum result

Lean derives the quantum stress and the χ-mediated force for the smooth weak-envelope sector. The force is the matter density times the negative gradient of the regulator potential. The reciprocal action supplies that potential's Poisson equation from the same matter density. The finite-bond rate estimate and its C19 spatial limit are separate from the time-dependent convergence question.

The nonzero standing Choquard witness satisfies hydrostatic Madelung–Poisson equilibrium wherever its amplitude is nonzero, with live Ψ–χ tracking on the same witness. The native neighbor proof propagates the edge-energy bound for moving references with certified spatial and temporal budgets. Under the stated local amplitude, reference-gradient, and test-norm bounds, the general current theorem gives a tested bond-current error of order t² at mesh t². A translated nonzero Choquard profile supplies a moving continuum reference and actual lattice samples. Lean verifies the Ψ phase across each C19 bond, the phase-aligned Ψ midpoint, the joint native residual estimate at each site, and spatially decaying bounds for the modulated Ψ rays and both slow-time derivatives. A fixed dilation meets the amplitude and spatial norm thresholds over a fixed slow-time window. Both native defining defects on those samples satisfy a joint O(δ⁹) lattice square-norm bound on a fixed slow-time window. The exact native update from the two sampled initial layers converges to the same moving reference in both fields, uniformly across the lattice and a fixed slow-time interval. The scope and equations are in [STAGES.md](STAGES.md).

## Scope

The lattice theorem uses the invariant polarization of the action. The continuum stress identity applies to a smooth envelope with the stated derivative data. The convergence theorem tracks one axially boosted Choquard profile in native coordinates. It gives scaled field and C19 bond error bounds on a fixed slow-time interval. Convergence of the time-differentiated lattice momentum balance to the continuum stress divergence on general live histories and calibration by substrate clocks and rulers remain outside this result.

## Pinned dependencies

| Repository | Revision | Lean reuse |
| --- | --- | --- |
| [C19Core](https://github.com/gpartin/C19Core/tree/c4cc12f3c6b4e99cc7c6a2ce7bc9d0134d7729b7) | c4cc12f3c6b4e99cc7c6a2ce7bc9d0134d7729b7 | V3.7 centered forces, C19 geometry and phase pairing |
| [LeanSchrodingerPoissonDerivation](https://github.com/gpartin/LeanSchrodingerPoissonDerivation/tree/c3f32afee05230e9efe7eefd585f81a0fec39e6e) | c3f32afee05230e9efe7eefd585f81a0fec39e6e | Native polarized history, weak link-charge balance and finite matter propagation |
| [LeanEhrenfestDerivation](https://github.com/gpartin/LeanEhrenfestDerivation/tree/049346ea26f5c6586df445a10e1ab30d898239d9) | 049346ea26f5c6586df445a10e1ab30d898239d9 | Weighted C19 directional momentum |

Build with the pinned Lean toolchain using `lake exe cache get` to fetch the Mathlib cache and `python3 verify.py` to build and audit every production module. The audit accepts only Lean's standard foundations.

> [Support independent mathematical research](https://emergentphysicslab.com/sponsor)
