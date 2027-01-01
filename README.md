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
| [C19Core](https://github.com/gpartin/C19Core/tree/0604380407f4bf6806e378802ae226bcc0826383) | 0604380407f4bf6806e378802ae226bcc0826383 | V3.7 centered forces, C19 geometry and phase pairing |
| [LeanSchrodingerPoissonDerivation](https://github.com/gpartin/LeanSchrodingerPoissonDerivation/tree/d42cf5db2f4e28dad276ec8cc4f998eda64cebc3) | d42cf5db2f4e28dad276ec8cc4f998eda64cebc3 | Native polarized history, weak link-charge balance and finite matter propagation |
| [LeanEhrenfestDerivation](https://github.com/gpartin/LeanEhrenfestDerivation/tree/2eb46302bfcd9a310312a8da2253eae2bb25d1e1) | 2eb46302bfcd9a310312a8da2253eae2bb25d1e1 | Weighted C19 directional momentum |

`live_tracks_moving_choquard_with_incoming` additionally exports the incoming
matter and regulator energy bounds already constructed in the moving-profile
proof. The finite-horizon comparison equals the original reference on every
measured layer; `incoming_input_transfer` records that relation. The original
`live_tracks_moving_choquard` theorem keeps its public statement. These bounds
are intended for a later native stress comparison and do not themselves prove
a continuum fluid law.

Build with the pinned Lean toolchain using `lake exe cache get` to fetch the Mathlib cache and `python3 verify.py` to build and audit every production module. The audit accepts only Lean's standard foundations.

> [Support independent mathematical research](https://emergentphysicslab.com/sponsor)

## Research preprint

- [Published v1.0](https://doi.org/10.5281/zenodo.25846272) and [concept DOI](https://doi.org/10.5281/zenodo.25846271).
- [Manuscript archive](paper/README.md), [exact verified owner proof](https://github.com/gpartin/LeanMadelungDerivation/tree/6bccaa6d2096b5b45ddb7fbe34dbb6535e8d8635) and [successful Lean 4.37.0 owner audit](https://github.com/gpartin/LeanMadelungDerivation/actions/runs/52918010773).
- [LeanPool PR #1806](https://github.com/LeanPool/lean-pool/pull/1806) was open at publication and merged on December 31, 2026 at 23:12:35 UTC. See [accepted proof parity and provenance](LEANPOOL_ACCEPTANCE.md). The manuscript does not claim downstream acceptance, peer review, unrestricted hydrodynamic convergence or empirical confirmation.

### Independent moving Coulomb potential

The verified standing Schrödinger–Poisson provider identifies its potential with the pinned independent Tau Ceti Newtonian kernel. Spatial translation of the actual moving nonzero profile preserves that Coulomb identity while the unchanged live C19 evolution tracks it over a stated fixed slow-time horizon. This checks the imported Poisson component, not an independent full Madelung or Choquard theorem.
