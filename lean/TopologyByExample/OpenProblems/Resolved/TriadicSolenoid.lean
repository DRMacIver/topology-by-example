/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.TinyBundle037
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic

/-!
# The triadic solenoid

The inverse limit of circles under the map `z ↦ z ^ 3` is an indecomposable continuum, and every
proper subcontinuum of it has a continuous injective real function. Its points with a given first
coordinate form a totally disconnected set. Unlike the dyadic solenoid, it contains elements of
order two and four.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.TriadicSolenoid

open SequentialInverseLimit

/-! ### The map of degree three -/

/-- The map `z ↦ z ^ 3` of the circle. -/
@[expose] public noncomputable def cube : C(Circle, Circle) := ⟨fun z ↦ z ^ 3, by fun_prop⟩

private theorem surjective_cube : Function.Surjective cube := by
  intro z
  obtain ⟨t, rfl⟩ := Circle.exp_surjective z
  refine ⟨Circle.exp (t / 3), ?_⟩
  change Circle.exp (t / 3) ^ 3 = _
  rw [← Circle.exp_natCast_mul]
  congr 1
  push_cast
  ring

private theorem exp_pi : Circle.exp Real.pi = -1 := by
  ext
  simp

private theorem neg_one_pow_three : (-1 : Circle) ^ 3 = -1 := by
  rw [Odd.neg_one_pow (by decide)]

/-- The argument relative to a point `u`, which jumps only at `u`. -/
private noncomputable def angle (u z : Circle) : ℝ := Complex.arg ((z / (-u) : Circle) : ℂ)

private theorem exp_angle (u z : Circle) : Circle.exp (angle u z) = z / (-u) := Circle.exp_arg _

private theorem injective_angle (u : Circle) : Function.Injective (angle u) := fun z w h ↦
  div_left_injective ((exp_angle u z).symm.trans ((congrArg _ h).trans (exp_angle u w)))

private theorem continuousAt_angle {u z : Circle} (h : z ≠ u) : ContinuousAt (angle u) z := by
  have h1 : ((z / (-u) : Circle) : ℂ) ∈ Complex.slitPlane := by
    rw [Complex.mem_slitPlane_iff_arg]
    refine ⟨fun h2 ↦ h ?_, Circle.coe_ne_zero _⟩
    have h3 := exp_angle u z
    rw [show angle u z = Real.pi from h2, exp_pi, eq_div_iff_mul_eq'] at h3
    simpa using h3.symm
  exact (Complex.continuousAt_arg h1).comp (f := fun z : Circle ↦ ((z / (-u) : Circle) : ℂ))
    (by fun_prop)

/-- The map of degree three is injective on every connected set which does not wrap around. -/
private theorem injOn_cube {A : Set Circle} (hA : IsPreconnected A) (h : cube '' A ≠ univ) :
    InjOn cube A := by
  obtain ⟨a, ha⟩ := (ne_univ_iff_exists_notMem _).1 h
  obtain ⟨u, rfl⟩ := surjective_cube a
  have hu {z : Circle} (hz : z ∈ A) : z ≠ u := fun h ↦ ha ⟨z, hz, by rw [h]⟩
  have hc : ContinuousOn (angle u) A := fun z hz ↦ (continuousAt_angle (hu hz)).continuousWithinAt
  have hcube (z : Circle) : Circle.exp (3 * angle u z) = - (z ^ 3 / u ^ 3) := by
    rw [show (3 : ℝ) * angle u z = (3 : ℕ) * angle u z by norm_num, Circle.exp_natCast_mul,
      exp_angle, div_pow, Odd.neg_pow (by decide), div_neg]
  -- two values are missed
  have hmiss {z : Circle} (hz : z ∈ A) {s : ℝ} (hs : Circle.exp (3 * s) = -1) :
      angle u z ≠ s := by
    rintro rfl
    rw [hcube, neg_inj, div_eq_one] at hs
    exact ha ⟨z, hz, hs⟩
  have h1 : Circle.exp (3 * (Real.pi / 3)) = -1 := by
    rw [mul_div_cancel₀ _ (by norm_num), exp_pi]
  have h2 : Circle.exp (3 * -(Real.pi / 3)) = -1 := by
    rw [show (3 : ℝ) * -(Real.pi / 3) = -Real.pi by ring, Circle.exp_neg, exp_pi, inv_neg, inv_one]
  have key {z w : Circle} (hz : z ∈ A) (hw : w ∈ A) (hzw : cube z = cube w)
      (hlt : angle u z < angle u w) : False := by
    have h3 : Circle.exp (3 * angle u w) = Circle.exp (3 * angle u z) := by
      rw [hcube, hcube, show z ^ 3 = w ^ 3 from hzw]
    obtain ⟨m, hm⟩ := Circle.exp_eq_exp.1 h3
    have h4 : (0 : ℝ) < m := by
      have := Real.pi_pos
      by_contra! h4
      nlinarith
    have h5 : (1 : ℝ) ≤ m := by exact_mod_cast (show 0 < m by exact_mod_cast h4)
    have h6 : angle u z + 2 * (Real.pi / 3) ≤ angle u w := by nlinarith [Real.pi_pos]
    have h7 : -Real.pi < angle u z := Complex.neg_pi_lt_arg _
    have h8 := hA.intermediate_value hz hw hc
    by_cases h9 : angle u z ≤ -(Real.pi / 3)
    · obtain ⟨y, hy, h10⟩ := h8 ⟨h9, by linarith⟩
      exact hmiss hy h2 h10
    · obtain ⟨y, hy, h10⟩ := h8 (show Real.pi / 3 ∈ _ from
        ⟨by linarith [Complex.arg_le_pi ((w / (-u) : Circle) : ℂ),
          show angle u w ≤ Real.pi from Complex.arg_le_pi _], by linarith⟩)
      exact hmiss hy h1 h10
  intro z hz w hw hzw
  rcases lt_trichotomy (angle u z) (angle u w) with h3 | h3 | h3
  · exact (key hz hw hzw h3).elim
  · exact injective_angle u h3
  · exact (key hw hz hzw.symm h3).elim

private theorem cube_cover {A B : Set Circle} (hA : IsPreconnected A) (hAB : A ∪ B = univ) :
    cube '' A = univ ∨ cube '' B = univ := by
  by_cases h : cube '' A = univ
  · exact Or.inl h
  refine Or.inr (eq_univ_of_forall fun y ↦ ?_)
  obtain ⟨r, rfl⟩ := surjective_cube y
  let ζ : Circle := Circle.exp (2 * Real.pi / 3)
  have h1 : ζ ^ 3 = 1 := by
    rw [← Circle.exp_natCast_mul, show ((3 : ℕ) : ℝ) * (2 * Real.pi / 3) = 2 * Real.pi by
      push_cast; ring, Circle.exp_two_pi]
  have h2 : ζ ≠ 1 := by
    intro h2
    obtain ⟨m, hm⟩ := Circle.exp_eq_exp.1 (h2.trans Circle.exp_zero.symm)
    have h3 : (3 : ℝ) * m = 1 := by
      have h4 : Real.pi * (3 * m - 1) = 0 := by linarith
      linarith [(mul_eq_zero.1 h4).resolve_left Real.pi_ne_zero]
    have h4 : (3 : ℤ) * m = 1 := by exact_mod_cast h3
    omega
  have h3 : cube (r * ζ) = cube r := by
    change (r * ζ) ^ 3 = r ^ 3
    rw [mul_pow, h1, mul_one]
  by_cases h4 : r ∈ B
  · exact ⟨r, h4, rfl⟩
  by_cases h5 : r * ζ ∈ B
  · exact ⟨r * ζ, h5, h3⟩
  have h6 (z : Circle) (hz : z ∉ B) : z ∈ A := (hAB ▸ mem_univ z : z ∈ A ∪ B).resolve_right hz
  exact (h2 (mul_eq_left.1 (injOn_cube hA h (h6 _ h5) (h6 _ h4) h3))).elim

/-! ### The solenoid -/

/-- The triadic solenoid. -/
public abbrev Solenoid : Type := Limit (X := fun _ : ℕ ↦ Circle) fun _ ↦ cube

public theorem indecomposable : IndecomposableSpace Solenoid :=
  indecomposableSpace (X := fun _ ↦ Circle) (fun _ ↦ cube) (fun _ ↦ surjective_cube)
    fun _ _ _ _ hA _ _ h ↦ cube_cover hA h

public theorem step (z : Solenoid) (n : ℕ) : z.val (n + 1) ^ 3 = z.val n := z.property n

public theorem exists_val_zero (w : Circle) : ∃ z : Solenoid, z.val 0 = w :=
  surjective_projection (X := fun _ : ℕ ↦ Circle) (fun _ ↦ cube) (fun _ ↦ surjective_cube) 0 w

/-- A proper subcontinuum of the solenoid is an arc or a point. -/
public theorem exists_injOn {K : Set Solenoid} (hK : IsCompact K) (hc : IsPreconnected K)
    (h : K ≠ univ) : ∃ g : Solenoid → ℝ, ContinuousOn g K ∧ InjOn g K := by
  let p (n : ℕ) := projection (X := fun _ : ℕ ↦ Circle) (fun _ ↦ cube) n
  obtain ⟨n, hn⟩ : ∃ n, ∀ m, n ≤ m → p m '' K ≠ univ := by
    by_contra! h1
    exact h (eq_univ_of_cofinally_full_projections (X := fun _ : ℕ ↦ Circle) (fun _ ↦ cube) hK h1)
  have h1 : InjOn (p n) K := injOn_projection_of_injOn_bonding (X := fun _ : ℕ ↦ Circle)
    (fun _ ↦ cube) n fun m hm ↦ injOn_cube (hc.image _ (p (m + 1)).continuous.continuousOn) (by
      have h2 : cube '' (p (m + 1) '' K) = p m '' K :=
        bonding_image_projection (X := fun _ : ℕ ↦ Circle) (fun _ ↦ cube) K m
      rw [h2]
      exact hn m hm)
  obtain ⟨a, ha⟩ := (ne_univ_iff_exists_notMem _).1 (hn n le_rfl)
  exact ⟨fun z ↦ angle a (p n z), fun z hz ↦ ((continuousAt_angle fun h2 ↦ ha ⟨z, hz, h2⟩).comp
    (p n).continuous.continuousAt).continuousWithinAt, (injective_angle a).comp_injOn h1⟩

/-- The points with a given first coordinate form a totally disconnected set. -/
public theorem isTotallyDisconnected (w : Circle) :
    IsTotallyDisconnected {z : Solenoid | z.val 0 = w} := by
  intro t ht hc
  have h1 (n : ℕ) : ((fun z : Solenoid ↦ z.val n) '' t).Subsingleton := by
    have hn (n : ℕ) : Continuous fun z : Solenoid ↦ z.val n :=
      (continuous_apply n).comp continuous_subtypeVal
    induction n with
    | zero =>
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      exact (ht hx : x.val 0 = w).trans (ht hy : y.val 0 = w).symm
    | succ n ih =>
      have h2 : cube '' ((fun z : Solenoid ↦ z.val (n + 1)) '' t) =
          (fun z : Solenoid ↦ z.val n) '' t := by
        rw [image_image]
        exact image_congr fun z _ ↦ z.property n
      refine fun x hx y hy ↦ injOn_cube (hc.image _ (hn _).continuousOn) (fun h3 ↦ ?_) hx hy
        (ih (h2 ▸ mem_image_of_mem _ hx) (h2 ▸ mem_image_of_mem _ hy))
      have h4 := (h2.symm.trans h3) ▸ ih
      have h5 := h4 (mem_univ (1 : Circle)) (mem_univ (-1))
      exact Circle.neg_ne_self 1 h5.symm
  exact fun x hx y hy ↦ Subtype.ext (funext fun n ↦ h1 n (mem_image_of_mem _ hx)
    (mem_image_of_mem _ hy))

/-! ### Rotations and square roots -/

/-- The imaginary unit as a point of the circle. -/
@[expose] public noncomputable def unitI : Circle := Circle.exp (Real.pi / 2)

public theorem coe_unitI : (unitI : ℂ) = Complex.I := by
  rw [unitI, Circle.coe_exp]
  push_cast
  exact Complex.exp_pi_div_two_mul_I

/-- An element of order four. -/
@[expose] public noncomputable def quarter : ℕ → Circle
  | 0 => unitI
  | n + 1 => (quarter n)⁻¹

public theorem quarter_sq (n : ℕ) : quarter n ^ 2 = -1 := by
  induction n with
  | zero =>
    ext
    simp [quarter, coe_unitI]
  | succ n ih => rw [quarter, inv_pow, ih, inv_neg, inv_one]

public theorem quarter_cube (n : ℕ) : quarter (n + 1) ^ 3 = quarter n := by
  have h : quarter n ^ 4 = 1 := by
    rw [show 4 = 2 * 2 from rfl, pow_mul, quarter_sq, neg_one_sq]
  rw [quarter, inv_pow, inv_eq_iff_mul_eq_one, ← pow_succ, h]

/-- The rotation of the solenoid by a power of the element of order four. -/
@[expose] public noncomputable def turn (k : ℕ) (z : Solenoid) : Solenoid :=
  ⟨fun n ↦ quarter n ^ k * z.val n, fun n ↦ by
    change (quarter (n + 1) ^ k * z.val (n + 1)) ^ 3 = _
    rw [mul_pow, step, ← pow_mul, mul_comm k, pow_mul, quarter_cube]⟩

public theorem exists_sq (z : Solenoid) : ∃ y : Solenoid, ∀ n, y.val n ^ 2 = z.val n := by
  obtain ⟨y₀, hy₀⟩ : ∃ y : Circle, y ^ 2 = z.val 0 := by
    obtain ⟨t, ht⟩ := Circle.exp_surjective (z.val 0)
    refine ⟨Circle.exp (t / 2), ?_⟩
    rw [← Circle.exp_natCast_mul, ← ht]
    congr 1
    push_cast
    ring
  let y (n : ℕ) : Circle := Nat.rec y₀ (fun n w ↦ w / z.val (n + 1)) n
  have hs (n : ℕ) : y (n + 1) = y n / z.val (n + 1) := rfl
  have h1 (n : ℕ) : y n ^ 2 = z.val n := by
    induction n with
    | zero => exact hy₀
    | succ n ih =>
      rw [hs, div_pow, ih, ← step, div_eq_iff_eq_mul, pow_succ, mul_comm]
  refine ⟨⟨y, fun n ↦ ?_⟩, h1⟩
  change y (n + 1) ^ 3 = y n
  rw [hs, div_pow, step, ← h1 n, pow_succ, mul_comm, mul_div_assoc, div_self', mul_one]

/-- Points with the same square differ by a sign. -/
public theorem eq_or_eq_neg {y z : Solenoid} (h : ∀ n, y.val n ^ 2 = z.val n ^ 2) :
    y = z ∨ ∀ n, y.val n = -z.val n := by
  have h1 (n : ℕ) : y.val n = z.val n ∨ y.val n = -z.val n := by
    have h2 : (y.val n : ℂ) ^ 2 = (z.val n : ℂ) ^ 2 := congrArg (fun a : Circle ↦ (a : ℂ)) (h n)
    exact (sq_eq_sq_iff_eq_or_eq_neg.1 h2).imp (fun h3 ↦ Circle.ext h3)
      fun h3 ↦ Circle.ext (by simpa using h3)
  have hne (n : ℕ) : z.val n ≠ -z.val n := (Circle.neg_ne_self _).symm
  rcases h1 0 with h0 | h0
  · refine Or.inl (Subtype.ext (funext fun n ↦ ?_))
    induction n with
    | zero => exact h0
    | succ n ih =>
      refine (h1 (n + 1)).resolve_right fun h2 ↦ hne n ?_
      rw [← step z n, ← Odd.neg_pow (by decide), ← h2, step, step, ih]
  · refine Or.inr fun n ↦ ?_
    induction n with
    | zero => exact h0
    | succ n ih =>
      refine (h1 (n + 1)).resolve_left fun h2 ↦ hne n ?_
      rw [← ih, ← step y, h2, step]

/-! ### The flow -/

/-- The flow which rotates the first coordinate with unit speed. -/
@[expose] public noncomputable def flow (s : ℝ) (z : Solenoid) : Solenoid :=
  ⟨fun n ↦ Circle.exp (s / 3 ^ n) * z.val n, fun n ↦ by
    change (Circle.exp (s / 3 ^ (n + 1)) * z.val (n + 1)) ^ 3 = _
    rw [mul_pow, step, ← Circle.exp_natCast_mul]
    congr 2
    push_cast
    field_simp
    ring⟩

public theorem continuous_flow (z : Solenoid) : Continuous fun s ↦ flow s z :=
  Continuous.subtype_mk (by fun_prop) _

public theorem flow_zero (z : Solenoid) : flow 0 z = z := by
  refine Subtype.ext (funext fun n ↦ ?_)
  simp [flow]

public theorem flow_val_zero (s : ℝ) (z : Solenoid) :
    (flow s z).val 0 = Circle.exp s * z.val 0 := by
  simp [flow]

end TopologyByExample.OpenProblems.Resolved.TriadicSolenoid
