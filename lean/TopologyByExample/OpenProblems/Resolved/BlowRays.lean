/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlowCells

/-!
# Points of the blow-up in polar form

The points of the blow-up are the points outside the open ball and the points on the radii.
We record when two such points agree, and split the maximum norm into its first coordinate
and the remaining ones.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Metric

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

theorem norm_split {k : ℕ} (v : Fin (k + 1) → ℝ) : ‖v‖ = max |v 0| ‖Fin.tail v‖ := by
  apply le_antisymm
  · refine (pi_norm_le_iff_of_nonneg (le_max_of_le_left (abs_nonneg _))).mpr fun i ↦ ?_
    cases i using Fin.cases with
    | zero => exact le_max_left _ _
    | succ i => exact (norm_le_pi_norm (Fin.tail v) i).trans (le_max_right _ _)
  · refine max_le (norm_le_pi_norm v 0) ?_
    exact (pi_norm_le_iff_of_nonneg (norm_nonneg v)).mpr fun i ↦ norm_le_pi_norm v i.succ

/-- The height belonging to a first coordinate. -/
def level (t : ℝ) : ℝ := (1 + t) / 2

theorem level_closed {t : ℝ} (h : |t| ≤ 1) : 0 ≤ level t ∧ level t ≤ 1 := by
  have := abs_le.mp h
  unfold level
  constructor <;> linarith

theorem level_open {t : ℝ} (h : |t| < 1) : 0 < level t ∧ level t < 1 := by
  have := abs_lt.mp h
  unfold level
  constructor <;> linarith

theorem level_injective {s t : ℝ} (h : level s = level t) : s = t := by
  unfold level at h
  linarith

theorem level_end {t : ℝ} (h : |t| = 1) : level t = 0 ∨ level t = 1 := by
  unfold level
  rcases eq_or_eq_neg_of_abs_eq h with rfl | rfl
  · right; norm_num
  · left; norm_num

variable {n : ℕ}

/-- The direction of a vector, with a given value at zero. -/
def unit (s : sphere (0 : E n) 1) (z : E n) : sphere (0 : E n) 1 := by
  classical
  exact if h : z = 0 then s else ⟨‖z‖⁻¹ • z, mem_sphere_zero_iff_norm.mpr (by
    rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr h)])⟩

theorem unit_val (s : sphere (0 : E n) 1) {z : E n} (h : z ≠ 0) :
    (unit s z).val = ‖z‖⁻¹ • z := by
  simp [unit, h]

theorem unit_self (s u : sphere (0 : E n) 1) : unit s u.val = u := by
  have h1 := mem_sphere_zero_iff_norm.mp u.property
  have h : u.val ≠ 0 := norm_ne_zero_iff.mp (h1.trans_ne one_ne_zero)
  apply Subtype.ext
  rw [unit_val s h, h1, inv_one, one_smul]

theorem continuousOn_unit (s : sphere (0 : E n) 1) : ContinuousOn (unit s) {0}ᶜ := by
  refine IsInducing.subtypeVal.continuousOn_iff.mpr ?_
  refine ContinuousOn.congr (f := fun z ↦ ‖z‖⁻¹ • z) ?_ fun z hz ↦ unit_val s hz
  exact (continuous_norm.continuousOn.inv₀ fun z hz ↦ norm_ne_zero_iff.mpr hz).smul
    continuousOn_id

theorem unit_line (s : sphere (0 : E n) 1) {z w : E n} (hz : z ≠ 0) (hw : w ≠ 0) :
    line (unit s z) 0 = line (unit s w) 0 ↔ ∃ c : ℂ, c • w = z := by
  have hz' : ((‖z‖⁻¹ : ℝ) : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (inv_ne_zero (norm_ne_zero_iff.mpr hz))
  have hw' : ((‖w‖⁻¹ : ℝ) : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (inv_ne_zero (norm_ne_zero_iff.mpr hw))
  refine (mk_vec_eq_iff _ _).trans ?_
  rw [unit_val s hz, unit_val s hw]
  simp only [Complex.ofReal_zero, mul_zero, sub_zero, Complex.ofReal_one, one_mul, true_and,
    ← Complex.coe_smul (_ : ℝ) (_ : E n), smul_smul]
  constructor
  · rintro ⟨c, hc⟩
    refine ⟨((‖z‖⁻¹ : ℝ) : ℂ)⁻¹ * (c * ((‖w‖⁻¹ : ℝ) : ℂ)), ?_⟩
    rw [mul_smul, hc, smul_smul, inv_mul_cancel₀ hz', one_smul]
  · rintro ⟨c, hc⟩
    refine ⟨((‖z‖⁻¹ : ℝ) : ℂ) * c * ((‖w‖⁻¹ : ℝ) : ℂ)⁻¹, ?_⟩
    rw [mul_assoc, inv_mul_cancel₀ hw', mul_one, mul_smul, hc]

variable {M : Type} [TopologicalSpace M] (b : Ball M n)

/-- The point at a given height on a radius. -/
def ray (u : sphere (0 : E n) 1) (r : ℝ) : Space b :=
  ⟨(b.map ((projIcc 0 1 zero_le_one r).val • u.val), line u (projIcc 0 1 zero_le_one r).val),
    radial_mem b u (projIcc 0 1 zero_le_one r).property.1
      (projIcc 0 1 zero_le_one r).property.2⟩

theorem ray_val (u : sphere (0 : E n) 1) {r : ℝ} (h : 0 ≤ r ∧ r ≤ 1) :
    (ray b u r).val = (b.map (r • u.val), line u r) := by
  simp only [ray, projIcc_of_mem zero_le_one h]

theorem continuous_ray : Continuous fun p : sphere (0 : E n) 1 × ℝ ↦ ray b p.1 p.2 :=
  ((continuous_radial b).comp (continuous_fst.prodMk
    ((continuous_projIcc (h := zero_le_one (α := ℝ))).comp continuous_snd))).subtype_mk _

theorem ray_eq {u v : sphere (0 : E n) 1} {r s : ℝ} (hr : 0 ≤ r ∧ r ≤ 1) (hs : 0 ≤ s ∧ s ≤ 1)
    (h : ray b u r = ray b v s) : r = s ∧ (r ≠ 0 → r ≠ 1 → u = v) ∧ line u r = line v s := by
  have h1 := congrArg Subtype.val h
  rw [ray_val b u hr, ray_val b v hs] at h1
  have h2 := congrArg (fun q : M × CP n ↦ q.2) h1
  have h3 := line_eq_iff hr.1 hr.2 hs.1 hs.2 h2
  exact ⟨h3.1, h3.2.1, h2⟩

theorem ray_zero (u v : sphere (0 : E n) 1) (h : line u 0 = line v 0) :
    ray b u 0 = ray b v 0 := by
  apply Subtype.ext
  rw [ray_val b u ⟨le_rfl, zero_le_one⟩, ray_val b v ⟨le_rfl, zero_le_one⟩, h, zero_smul,
    zero_smul]

open Classical in
/-- The point outside the open ball, with a junk value inside. -/
def out (s : sphere (0 : E n) 1) (x : M) : Space b :=
  if h : x ∉ b.map '' ball 0 1 then ⟨(x, origin n), Or.inl ⟨h, rfl⟩⟩ else ray b s 1

theorem out_val (s : sphere (0 : E n) 1) {x : M} (h : x ∉ b.map '' ball 0 1) :
    (out b s x).val = (x, origin n) := by
  simp [out, h]

theorem out_ray (s : sphere (0 : E n) 1) {x : M} (h : x ∉ b.map '' ball 0 1)
    {u : sphere (0 : E n) 1} {r : ℝ} (hr : 0 ≤ r ∧ r ≤ 1) (e : out b s x = ray b u r) :
    r = 1 ∧ x = b.map u.val := by
  have h1 := congrArg Subtype.val e
  rw [out_val b s h, ray_val b u hr] at h1
  have h2 := congrArg (fun q : M × CP n ↦ q.2) h1
  have h3 : r = 1 := by
    by_contra h'
    exact line_ne_origin u h' h2.symm
  refine ⟨h3, ?_⟩
  have h4 := congrArg (fun q : M × CP n ↦ q.1) h1
  simpa [h3] using h4

theorem out_out (s : sphere (0 : E n) 1) {x y : M} (h : x ∉ b.map '' ball 0 1)
    (h' : y ∉ b.map '' ball 0 1) (e : out b s x = out b s y) : x = y := by
  have h1 := congrArg Subtype.val e
  rw [out_val b s h, out_val b s h'] at h1
  exact congrArg (fun q : M × CP n ↦ q.1) h1

theorem point_cases (s : sphere (0 : E n) 1) (q : Space b) :
    (∃ x, x ∉ b.map '' ball 0 1 ∧ out b s x = q) ∨ ∃ u r, 0 ≤ r ∧ r < 1 ∧ ray b u r = q := by
  obtain ⟨⟨x, y⟩, ⟨h1, h2⟩ | ⟨u, r, h1, h2, h3⟩⟩ := q
  · refine Or.inl ⟨x, h1, Subtype.ext ((out_val b s h1).trans ?_)⟩
    exact congrArg (Prod.mk x) (Eq.symm h2)
  · exact Or.inr ⟨u, r, h1, h2, Subtype.ext ((ray_val b u ⟨h1, h2.le⟩).trans h3.symm)⟩

end TopologyByExample.OpenProblems.Resolved.BlowUp
