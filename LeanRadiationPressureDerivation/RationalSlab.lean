/-
Copyright (c) 2026 G. D. Partin. All rights reserved.
Released under MIT license as described in the file LICENSE.
Authors: G. D. Partin
-/
module

public import LeanRadiationPressureDerivation.SlabImpulse

/-! # Exact rational evaluation of the first live-slab updates -/

@[expose] public section
namespace RadiationPressure.Impulse.RationalSlab

open LeanDirac C19Core.CoarseGraining StressEnergy.Momentum

abbrev Gaussian := ℚ × ℚ
abbrev Vector := Fin 3 → Gaussian
abbrev Site := Vector × Vector

def mul (a b : Gaussian) : Gaussian :=
  (a.1 * b.1 - a.2 * b.2, a.1 * b.2 + a.2 * b.1)

def conjugate (a : Gaussian) : Gaussian := (a.1, -a.2)
def scale (k : ℚ) (v : Vector) : Vector := fun j => (k * (v j).1, k * (v j).2)

def wedgeQ (a b : Vector) : Vector
  | 0 => mul (a 0) (b 1) - mul (a 1) (b 0)
  | 1 => mul (a 0) (b 2) - mul (a 2) (b 0)
  | _ => mul (a 1) (b 2) - mul (a 2) (b 1)

def adjointQ (a b : Vector) : Vector
  | 0 => -mul (conjugate (a 1)) (b 0) - mul (conjugate (a 2)) (b 1)
  | 1 => mul (conjugate (a 0)) (b 0) - mul (conjugate (a 2)) (b 2)
  | _ => mul (conjugate (a 0)) (b 1) + mul (conjugate (a 1)) (b 2)

def normQ (a : Gaussian) : ℚ := a.1 ^ 2 + a.2 ^ 2
def densityQ (a : Vector) : ℚ := normQ (a 0) + normQ (a 1) + normQ (a 2)

def force (q right left : Site) : Site :=
  let W := fun s : Site => wedgeQ s.2 s.1
  let lap := fun right center left => scale 12 (right - center) + scale 12 (left - center)
  let area := lap (W right) (W q) (W left)
  let spring := lap right.2 q.2 left.2
  let a := densityQ q.2
  let d := densityQ q.1
  (-scale (a + d) q.1 + scale (1 / 19 ^ 2) (adjointQ q.2 area),
    -scale (d + 3 * (a - 19 ^ 2) ^ 5 / 19 ^ 8) q.2 +
      (scale (1 / 19 ^ 2) (-adjointQ q.1 area) + spring))

def step (p q : ℤ → Site) : ℤ → Site := fun i =>
  (scale 2 (q i).1, scale 2 (q i).2) - p i +
    let f := force (q i) (q (i + 1)) (q (i - 1))
    (scale (1 / 390) f.1, scale (1 / 390) f.2)

def vecQ (a b c : Gaussian) (j : Fin 3) : Gaussian :=
  if j = 0 then a else if j = 1 then b else c

def seed (lit matter old : Bool) (i : ℤ) : Site :=
  let ψ := if matter && i == 0 then vecQ (if old then (1, -1) else (1, 0)) 0 0 else 0
  let u : ℚ := (76 / 5) * (5 / 13)
  let v : ℚ := -(76 / 5) * (12 / 13)
  let xy := if lit then (if i = -1 then (u, v) else if i = -2 then (v, -u) else (0, 0))
    else (0, 0)
  let χ := if old then vecQ (xy.1 * (63 / 65) - xy.2 * (16 / 65), 0)
    (xy.2 * (63 / 65) + xy.1 * (16 / 65), 0) (57 / 5, 0)
    else vecQ (xy.1, 0) (xy.2, 0) (57 / 5, 0)
  (ψ, χ)

def asComplex (a : Gaussian) : ℂ := ⟨a.1, a.2⟩
def asVector (v : Vector) : C3 := asComplex ∘ v
def asSite (s : Site) : SiteVector := (asVector s.1, asVector s.2)

@[simp] private theorem as_zero : asComplex 0 = 0 := by
  apply Complex.ext <;> norm_num [asComplex]

@[simp] private theorem as_add (a b : Gaussian) :
    asComplex (a + b) = asComplex a + asComplex b := by
  apply Complex.ext <;> simp [asComplex]

@[simp] private theorem as_sub (a b : Gaussian) :
    asComplex (a - b) = asComplex a - asComplex b := by
  apply Complex.ext <;> simp [asComplex]

@[simp] private theorem as_neg (a : Gaussian) :
    asComplex (-a) = -asComplex a := by
  apply Complex.ext <;> simp [asComplex]

@[simp] private theorem as_mul (a b : Gaussian) :
    asComplex (mul a b) = asComplex a * asComplex b := by
  apply Complex.ext <;> simp [asComplex, mul, Complex.mul_re, Complex.mul_im]

@[simp] private theorem as_conjugate (a : Gaussian) :
    asComplex (conjugate a) = star (asComplex a) := by
  apply Complex.ext <;> simp [asComplex, conjugate]

@[simp] private theorem as_scale (k : ℚ) (a : Vector) :
    asVector (scale k a) = (k : ℝ) • asVector a := by
  funext j
  apply Complex.ext <;> simp [asVector, scale, asComplex]

@[simp] private theorem as_vector_add (a b : Vector) :
    asVector (a + b) = asVector a + asVector b := by funext j; simp [asVector]

@[simp] private theorem as_vector_sub (a b : Vector) :
    asVector (a - b) = asVector a - asVector b := by funext j; simp [asVector]

@[simp] private theorem as_vector_neg (a : Vector) :
    asVector (-a) = -asVector a := by funext j; simp [asVector]

@[simp] private theorem as_wedge (a b : Vector) :
    asVector (wedgeQ a b) = wedge (asVector a) (asVector b) := by
  funext j
  fin_cases j <;> simp [asVector, wedgeQ, wedge]

@[simp] private theorem as_adjoint (a b : Vector) :
    asVector (adjointQ a b) = wedgeAdjoint (asVector a) (asVector b) := by
  funext j
  fin_cases j <;> simp [asVector, adjointQ, wedgeAdjoint]

@[simp] private theorem as_density (a : Vector) :
    ((densityQ a : ℚ) : ℝ) = density (asVector a) := by
  simp [densityQ, density, Fin.sum_univ_three, normQ, asVector, asComplex,
    Complex.normSq_apply, pow_two]

private theorem as_force (q right left : Site) :
    asSite (force q right left) = Wide.siteForce (asSite q) (asSite right) (asSite left) := by
  have hs (k : ℝ) (u : C3) : c3ScaleReal k u = k • u := by
    funext j
    simp only [c3ScaleReal, Pi.smul_apply, Complex.real_smul]
  simp [force, asSite, Wide.siteForce, localForce, onsiteGradient, stateOfLayer,
    transportResponse, hs, channels, Rat.cast_div, Rat.cast_pow, Prod.smul_mk]

private theorem as_step (p q : ℤ → Site) :
    asSite ∘ step p q = Wide.lineStep dt (asSite ∘ p) (asSite ∘ q) := by
  funext i
  have h := as_force (q i) (q (i + 1)) (q (i - 1))
  unfold Wide.lineStep Wide.siteStep
  simp only [dt_sq, Function.comp_apply, step]
  change asSite ((scale 2 (q i).1, scale 2 (q i).2) - p i +
    (scale (1 / 390) (force (q i) (q (i + 1)) (q (i - 1))).1,
      scale (1 / 390) (force (q i) (q (i + 1)) (q (i - 1))).2)) = _
  rw [← h]
  simp [asSite, Prod.smul_mk, tau]

@[simp] private theorem as_real (a : ℚ) : asComplex (a, 0) = ((a : ℝ) : ℂ) := by
  apply Complex.ext <;> simp [asComplex]

@[simp] private theorem as_vec (a b c : Gaussian) :
    asVector (vecQ a b c) = vec (asComplex a) (asComplex b) (asComplex c) := by
  funext j
  by_cases h0 : j = 0
  · simp [asVector, vecQ, vec, h0]
  · by_cases h1 : j = 1 <;> simp [asVector, vecQ, vec, h0, h1]

@[simp] private theorem as_vector_zero : asVector 0 = 0 := by
  funext j
  simp [asVector]

private theorem seed_material_active : asComplex (1, -1) = 1 - Complex.I := by
  apply Complex.ext <;> norm_num [asComplex, Complex.sub_re, Complex.sub_im]

private theorem as_seed (lit matter old : Bool) (i : ℤ) :
    asSite (seed lit matter old i) =
      (if matter then Wide.lineLaunch lit old 1
       else withoutMatter (Wide.lineLaunch lit old 1)) i := by
  apply Prod.ext
  · cases matter <;> cases old <;> by_cases a : i = 0 <;>
      norm_num [asSite, seed, Wide.lineLaunch, Wide.sampleAt, withoutMatter, a, seed_material_active]
  · cases lit <;> cases matter <;> cases old <;> by_cases b : i = -1 <;>
      by_cases c : i = -2 <;>
      norm_num [asSite, seed, Wide.lineLaunch, Wide.sampleAt, withoutMatter, b, c]

def layers (lit matter : Bool) (n : ℕ) : (ℤ → Site) × (ℤ → Site) :=
  Wide.layers step (seed lit matter true) (seed lit matter false) n

theorem as_layers (lit matter : Bool) (n : ℕ) :
    (asSite ∘ (layers lit matter n).1, asSite ∘ (layers lit matter n).2) =
      lineHistory lit matter 1 n := by
  induction n with
  | zero =>
      apply Prod.ext <;> funext i <;>
        simpa [layers, lineHistory, Wide.layers] using as_seed lit matter _ i
  | succ n ih =>
      unfold layers lineHistory at ih ⊢
      simp only [Wide.layers, as_step]
      exact congrArg (fun s => (s.2, Wide.lineStep dt s.1 s.2)) ih

inductive Channel where
  | matter
  | light
  | wake

noncomputable def read : Channel → VectorLayer ℤ → VectorLayer ℤ → ℤ → ℤ → ℤ → ℝ
  | .matter => matterReading
  | .light => lightReading
  | .wake => wakeReading

def select : Channel → Site → Vector
  | .matter => Prod.fst
  | .light => fun q j => if j = 2 then 0 else q.2 j
  | .wake => fun q j => if j = 2 then q.2 j else 0

def readQ (channel : Channel) (p q : ℤ → Site) (i : ℤ) : ℚ :=
  let a := fun j => select channel (p j)
  let b := fun j => select channel (q j)
  let pair := fun j => (mul (b i j - a i j)
    (conjugate (a (i + 1) j - a (i - 1) j + (b (i + 1) j - b (i - 1) j)))).1;
  -(pair 0 + pair 1 + pair 2) / 4

private theorem as_read (channel : Channel) (p q : ℤ → Site) (i : ℤ) :
    (readQ channel p q i : ℝ) = read channel (asSite ∘ p) (asSite ∘ q) (i - 1) i (i + 1) := by
  cases channel <;>
    simp [readQ, read, select, layerMomentum, span, sitePair_apply, c3RealPair, Fin.sum_univ_three,
      asSite, asVector, asComplex, mul, conjugate, matterReading, lightReading, wakeReading,
      transverse, longitudinal, Complex.mul_re]
  case matter => ring
  case light => ring
  case wake =>
    ring_nf
    simp

def plane (channel : Channel) (n : ℕ) (i : ℤ) : ℚ :=
  let sample := fun lit matter =>
    let pair := layers lit matter n
    readQ channel pair.1 pair.2 i
  sample true true - sample false true - sample true false

theorem as_plane (channel : Channel) (n : ℕ) (i : ℤ) :
    (plane channel n i : ℝ) =
      let sample := fun lit matter =>
        let pair := lineHistory lit matter 1 n
        read channel pair.1 pair.2 (i - 1) i (i + 1)
      sample true true - sample false true - sample true false := by
  have measure (lit matter : Bool) :
      (readQ channel (layers lit matter n).1 (layers lit matter n).2 i : ℝ) =
        read channel (lineHistory lit matter 1 n).1 (lineHistory lit matter 1 n).2
          (i - 1) i (i + 1) := by
    rw [as_read]
    exact congrArg (fun pair => read channel pair.1 pair.2 (i - 1) i (i + 1)) (as_layers lit matter n)
  simp only [plane, Rat.cast_sub, measure]

def front (channel : Channel) (n : ℕ) : ℚ :=
  plane channel n (-2) + plane channel n (-1) + plane channel n 0 +
    plane channel n 1 + plane channel n 2

end RadiationPressure.Impulse.RationalSlab
