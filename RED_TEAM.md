# Red-team review

The governing action is Paper 45 V40.5 / V3.7. It uses the full directed C19
exterior-area force, flat sixth-power chi-density well, and direct C19 chi
spring. C19Core is pinned to 57b1b5123c87c1682579c48e507bd1827476f6d5. The
framework lock SHA-256 is
`aa0c54a4adb7a4cc34732a7f4ed6f0c84dc24c1792cdfc629b66cb1da963bc76`.
The framework specification SHA-256 is
`57b5efb0c7a2121d3c7c0f8bdf1db5f8d5d82b0e47b166c90dded42c4a61cb33`.

| Possible failure | Evidence |
| --- | --- |
| A reduced stencil changes the forces | `lift_advance` identifies the full two-field 3D C19 update with the planar update on transversely uniform states. The transverse sums retain face and edge weights. |
| The launch inserts a material kick | The target layers are identical across controls. `initial_moment` and `second_moment` certify zero initial charge-center drift. `no_pulse_recoil` gives exactly zero with the incoming transverse field removed and the same live axial background. |
| A static cutoff accounts for the observed direction | `maskSamples_are_corkscrew` identifies both prepared carrier layers with the existing Maxwell phase samples on the chosen mask. `phase_direction_control` reverses only the previous transverse sample's phase advance, preserving the current field and footprint. The sign flips. |
| A sign or convention error mimics reversal | `mirrored_recoil` follows exact reflection equivariance of the native update. The reflection reverses the coordinate along the beam and leaves the target preparation invariant. |
| The effect is caused by a fixed regulator | The full native step advances both fields between committed layers. `regulator_responds` certifies a strictly positive transverse chi response at the original slab plane. |
| The signal is only a loss of target normalization | `third_total` proves exact conservation of the rescaled native time-link phase charge. `recoil_charge_bounds` proves charge vanishes outside the central and adjacent planes and is positive on both adjacent planes. `central_charge_retained` proves that over 99% remains in the center. |
| A numerical tolerance supplies the sign | The sign follows from exact rational inequalities in Lean. The discrete update and current identities are checked by the kernel. |

The theorem establishes a finite-time signed change in the first moment of
the conserved native material phase charge for a particular planar slab and
masked carrier. The mask specifies two initial layers. Later layers use the
full coupled action. The two launch directions are controls of the carrier,
and the optical field after interaction is a live field. A late-time velocity,
a photon-to-target momentum budget, a pressure coefficient in operational
units, and localized three-dimensional targets remain open.
## Axial momentum and the early comparison

The phase-charge center and the staggered axial momentum are two different
observables. The momentum proof reads each committed pair of layers with the
same kinetic pairing. The material reading uses Ψ. The two χ readings use
complementary projections after the exact evolution. Their sum recovers the
unprojected finite-lattice momentum. The dark slab isolates what the slab does
without the pulse. The optical-only control isolates what the same pulse does
without the slab. Both use the same live V3.7 update.

The test compares the two changes from the initial link on five consecutive
planes. The lower and upper rational bounds are conclusions of the proof. The
evaluator is related to the exact complex-valued site update for every
rational input, and the initial rational samples are checked against the
existing launch. A negative match in this window leaves whole-pulse
pressure and continuum calibration open. Stage 7 explicitly includes
boundary stress and the two computed translation remainders.
