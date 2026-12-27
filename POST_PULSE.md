# Post-pulse recoil

The finish line is a late interval in one freely evolving V40.5 history with
a bounded incoming optical signal, retained positive material charge near
the slab, and strictly forward charge-center drift. Compare the same target
with the pulse, its spatial mirror, and no pulse. Use the full live update
on both fields, with no simulation, projection, absorbing layer, or imposed
radiation after initialization.

C19Core at 57b1b5123c87c1682579c48e507bd1827476f6d5 supplies
`native_vector_step`, matter `continuity`, and total charge conservation.
Owner d03a7408e13b3ad992e5b757a2aa9fb1e375633e supplies the original launch
and six-plane first recoil. Generalize its planar reduction to arbitrary
period and use the integer dependence interval to exclude periodic wrap.
Connect an unwrapped late center change to an exact integrated charge
current, with fixed orientation for the mirror and zero for the no-pulse
control.

LeanLensingDerivation 7b213f2d4e3aaf507a9cb123dd58d34780deb53b gives
`PulseFront.outside`, `Dynamic.clearedBalance`, and
`ReturnPassage.envelopeTail`. The first controls points ahead of arrival,
the second assumes field decay, and the third bounds a continuous-band
optical model. None proves that the coupled slab launch has cleared.
LeanNewtonDerivation fbc7ec2181 supplies a different live packet current law.
Its signed preparation and detector cannot be transferred to this slab.
Reuse the pinned C19Core law directly. Keep analytic optical and material
bounds in the same experiment before claiming post-pulse motion.


## Results

- `Wide.lift_step` is an exact reduction of the full cubic C19 step for any
  nonzero period. `Wide.launch_no_wrap` and `Wide.window_is_unwrapped`
  determine the dependence interval from the actual initial layers.
- `Wide.matter_cone`, `Wide.rescaled_charge_conserved`, and
  `Wide.moment_on_unwrapped_support` justify the normalized chart moment.
  `Wide.moment_window` sums native reciprocal matter currents over any
  observation interval. The matched no-pulse moment is zero at every
  layer, and reflection reverses the window displacement exactly.
- `Wide.native_optical_balance` derives the transverse-component spring
  energy balance with the complete onsite and reciprocal area work.
  `Wide.incoming_envelope` bounds each update's inward boundary reading
  by 96 times the squared optical envelope over three measured layers.
  `Wide.late_drift_of_margin` bounds the error in the matter-current sign
  that can be attributed to the live transverse regulator. It compares
  readouts of the actual committed layers.
- `Wide.next_interval_controls` proves a second forward displacement in
  the nine-plane experiment, its exact mirror reversal and a zero no-pulse
  displacement. `Wide.first_interval_on_nine` connects the original kick
  to that same wider history. The full C19 update determines the four bond terms. Their
  exact rational sign is proved by Lean without a numerical trajectory.
- `Wide.wide_first_wake` rules out equating first arrival beyond the
  slab with light clearance. A transverse component is positive on
  plane one while that component is still increasing at the slab. The
  result is independent of periods larger than five.
- `Wide.followup_not_cleared_at_one_percent` rules out the next forward
  interval as a one-percent clearance witness at the original slab plane.
  The measured incoming activity across its two boundary bonds exceeds
  one percent of the combined readings during the preceding two intervals.
  The threshold is a clearance test and supplies no input to the dynamics.

## Red-team disposition

The extra signed interval has live chi and is before any periodic alias
can affect its local current. The charge-center sign is a native
phase-charge readout. A separately prepared drifting material packet was
never substituted for the one illuminated at launch.

The field-envelope estimate is an implication. An actual late interval
still needs a bound for the incoming optical spring flux on the same
history, with positive retained charge and a current margin. Neither the
earliest-front cone nor the continuous-band tail of a free optical model
supplies those hypotheses for the live matter-loaded mask. The exact
second forward displacement therefore broadens the first-contact result
and leaves post-clearance drift open.

## Axial momentum on the same launch

`SlabImpulse.lean` applies the StressEnergy Stage 7 theorem to the original
live slab, a dark slab, and the freely evolved optical launch with matter
removed. The reciprocal V3.7 update advances both fields in every history.
The reading partitions into Ψ matter, transverse χ light, and longitudinal
χ wake. All three use the same staggered kinetic pairing. The difference
of the three histories obeys a single exact ring momentum budget, including
the native onsite and exterior-area translation remainders.

`ImpulseFront.lean` uses the first two updates and five observation planes
centered on the slab. It compares momentum changes relative to the
initial link and subtracts both controls. It bounds the material gain
between 0.004 and 0.005, the transverse loss between 0.010 and 0.011, and
the longitudinal wake gain between 0.070 and 0.072 in the same raw units.
The early transverse loss therefore exceeds the Ψ gain. The independent
χ wake, nonlinear translation remainders, and regional boundary stresses
matter to this comparison.

This window resolves the initial transfer within the original launch.
Whole-pulse momentum after clearance, its physical calibration, and a
continuum pressure coefficient remain open.

## LeanPool disposition

The previous first-recoil-only port at 401d3aa771df05485b334b96b04f0fb983df0c91
passed the complete local LeanPool precheck. The expanded owner source is now above the usual 1,000-line guideline.
The earlier 632-line count applies to the first-recoil-only port. The port and
its official review would still need to be updated for the new theorems.
Hold the post-pulse claim until a later cleared interval is certified.
