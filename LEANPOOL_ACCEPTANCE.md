# LeanPool acceptance and owner parity

[LeanPool #1806](https://github.com/LeanPool/lean-pool/pull/1806) merged on December 31, 2026 at 23:12:35 UTC ([exact accepted source](https://github.com/LeanPool/lean-pool/tree/492df4418eef9a6c0ab965fdfb201aa97849171b/LeanPool/MadelungChoquardConvergence); [exact accepted head](https://github.com/LeanPool/lean-pool/commit/8ad35e73e2378d4f6959b2a3f04b053636bf3c17)). The original submitted owner source is [6bccaa6d](https://github.com/gpartin/LeanMadelungDerivation/tree/6bccaa6d2096b5b45ddb7fbe34dbb6535e8d8635), pinned in the preprint [10.5281/zenodo.25846272](https://doi.org/10.5281/zenodo.25846272). The immutable manuscript files and all publication metadata remain unchanged.

The 36 owner production modules correspond to all 36 accepted production modules. Nine owner files receive accepted equivalent proof-normalization changes (including private regulator and normalization helper factorization in MovingJointResidual). The legacy owner import system and existing resource options are preserved; the LeanPool module-system wrappers, generated imports, challenge and submission files are not copied. No theorem assumptions, conclusions or dependencies change. The final accepted declarations are:

- C19Madelung.Launch.live_local_momentum_balance
- C19Madelung.MatterJet.stress_madelung
- C19Madelung.exists_live_moving_choquard

These demonstrate exact native polarized local momentum balance, smooth-envelope stress and one controlled moving Choquard profile under explicit hypotheses. They do not show unrestricted hydrodynamic convergence, convergence of the time-differentiated lattice momentum balance for arbitrary histories, physical calibration, or empirical validation.

The downstream code changes originate in Greg Partin's [submission preparation](https://github.com/LeanPool/lean-pool/commit/ec0bcee701e43d047ed0d63164c06311119f2194) and [proof factorization](https://github.com/LeanPool/lean-pool/commit/8ad35e73e2378d4f6959b2a3f04b053636bf3c17) under Apache 2.0; [license notice](LICENSES/Apache-2.0.txt). Original owner source retains its MIT license. The archived preprint retains CC BY-NC-ND 4.0.
