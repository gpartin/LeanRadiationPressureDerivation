# First material recoil from a Maxwell light pulse

This Lean research project uses the unchanged C19Core V40.5 action. A slab
initially occupies one longitudinal plane on a live χ background. Two masked
samples of the four-face Maxwell carrier enter the preparation on one side of
the slab. The complete coupled centered update then advances both fields.

## Research preprint

[Live-Slab Recoil and Axial Momentum Balance from a Two-Field C19 Lattice Action](https://doi.org/10.5281/zenodo.25672425) (version 1.0; [stable concept DOI](https://doi.org/10.5281/zenodo.25672424)). See the [paper and exact archived source revisions](paper/README.md), including the expanded momentum proof submitted as [LeanPool PR #1591](https://github.com/LeanPool/lean-pool/pull/1591). The paper is CC BY-NC-ND 4.0; Lean code remains MIT.

## Verification

The active manifest pins Lean 4.37.0, C19Core `6e13055f` and LeanMaxwellDerivation
`b36483c9`. The publication archive retains its original pinned research snapshot.
From a clean checkout using the locked dependencies, run:

```sh
lake exe cache get
lake build LeanRadiationPressureDerivation LeanRadiationPressureDerivation.Carrier
lake env lean Audit.lean
```

The production root uses the module system. The carrier bridge is a separate
consumer of the standalone Maxwell library because its pinned carrier file
uses the legacy import style. `Audit.lean` checks both in the same environment.

## Observables and controls

The recoil readout is the longitudinal first moment of the native Ψ
time-link phase charge, normalized by the conserved total. The plane quotient
is lifted back to the full three-coordinate periodic C19 geometry, including
the face and edge couplings. No field projection is applied between updates.

The finite test starts with zero charge-center drift. It compares incoming,
matched no-pulse, spatially mirrored, and same-footprint
opposite-phase-advance launches. The same-footprint control preserves the
current layer and changes only the older transverse χ sample. The χ magnitude
away from the incoming carrier is below 19, so its positive well energy is
present in the no-pulse run too. None of the launch values are held after
initialization.

Lean proves a strict forward first kick, an equal and opposite kick when
the entire incident preparation is mirrored, and zero in the no-pulse control.
Reversing only the optical phase advance also reverses the sign. After the
kick, positive target charge reaches both neighboring planes and over 99%
remains on the original plane. The live regulator acquires a nonzero
transverse component at the target.

See the [proof plan](PROOF_PLAN.md) and [red-team review](RED_TEAM.md). These are
native lattice-coordinate observations of a transversely uniform slab on a
finite interval. The earlier default-branch proof leaves the momentum budget
open; the [archived preprint source](paper/README.md) and its Stage 7 dependency
provide the native first-two-update, five-plane momentum comparison and exact
axial balance, while whole-pulse clearance, persistent recoil, physical
ruler/clock calibration, and the continuum pressure coefficient remain open.

G. D. Partin directed the research. AI assistance was used for formalization
and verification. Source is released under the MIT license.

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
