/-
Copyright (c) 2026 G. D. Partin. All rights reserved.
Released under MIT license as described in the file LICENSE.
Authors: G. D. Partin
-/
module

public import LeanRadiationPressureDerivation.Planar

@[expose] public section
namespace RadiationPressure

open LeanDirac C19Core.CoarseGraining Complex
open scoped BigOperators
noncomputable section

def dt : ℝ := Real.sqrt (1 / 390)
abbrev tau : ℝ := 1 / 390
abbrev radius : ℝ := 57 / 5
abbrev amplitude : ℝ := 76 / 5
abbrev u : ℝ := amplitude * (5 / 13)
abbrev v : ℝ := -amplitude * (12 / 13)
abbrev clockCos : ℝ := 63 / 65
abbrev clockSin : ℝ := 16 / 65

theorem dt_pos : 0 < dt := by unfold dt; positivity
theorem dt_sq : dt ^ 2 = tau := by exact Real.sq_sqrt (by norm_num)

def vec (a b c : ℂ) (j : Fin 3) : ℂ := if j = 0 then a else if j = 1 then b else c

def matter (old : Bool) (z : Plane) : C3 :=
  if z = 0 then vec (if old then 1 - I else 1) 0 0 else 0

def maskSample (z : Plane) : ℝ × ℝ :=
  if z = -1 then (u, v) else if z = -2 then (v, -u) else (0, 0)

/-- The newer layer is held fixed in the phase-direction control; only the
older incident sample is changed. No coordinate is held after launch. -/
def chiSample (illuminated : Bool) (direction : ℝ) (old : Bool) (z : Plane) : C3 :=
  let m := if illuminated then maskSample z else (0, 0)
  if old then vec (m.1 * clockCos - direction * m.2 * clockSin : ℝ)
    (m.2 * clockCos + direction * m.1 * clockSin : ℝ) radius
  else vec m.1 m.2 radius

def launch (illuminated : Bool) (direction : ℝ) (old : Bool) : State Plane :=
  ⟨matter old, chiSample illuminated direction old⟩

def next (old now : State Plane) : State Plane := LeanGauge.advance dt (c19Bond geometry) old now

def second (illuminated : Bool) (direction : ℝ) : State Plane :=
  next (launch illuminated direction true) (launch illuminated direction false)

def third (illuminated : Bool) (direction : ℝ) : State Plane :=
  next (launch illuminated direction false) (second illuminated direction)

end
end RadiationPressure
