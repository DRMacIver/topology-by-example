/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Convex.Topology
public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Two closed convex sets in `ℝ³` whose sum admits no continuous splitting

Write points of `Fin 3 → ℝ` as `(v₀, v₁, v₂)`. Let `D₀` be the parabolic region
`v₀ + v₁² ≤ 1`, `v₁ ≥ 0` in the plane `v₂ = 0`, and `D₁` the region `v₀ + v₁² ≤ 1`, `v₁ ≤ 0`
in the plane `v₂ = 1`. Let `A` be the closed convex hull of `D₀ ∪ D₁` and `B` the vertical
unit segment over the origin; both are closed and convex.

For `s > 0` the closed half-spaces `v₀ + 2 s v₁ + s² v₂ ≤ 1 + s²` and `v₂ ≥ 0` contain
`D₀ ∪ D₁`, hence `A`, and the only points of their intersection over `(1 - s², s)` have
height `0`. Symmetrically, for `s < 0` every point of `A` over `(1 - s², s)` has height `1`.
If `a : A + B → A` were continuous with `c - a(c) ∈ B`, then at the points
`(1 - s², s, 1)` of `A + B` the third coordinate of `a` would be `0` for `s > 0` and `1` for
`s < 0`, which contradicts continuity at `(1, 0, 1)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1328

/-- The parabolic region with `v₁ ≥ 0` in the plane at height `0`. -/
def D0 : Set (Fin 3 → ℝ) := {v | v 0 + v 1 ^ 2 ≤ 1 ∧ 0 ≤ v 1 ∧ v 2 = 0}

/-- The parabolic region with `v₁ ≤ 0` in the plane at height `1`. -/
def D1 : Set (Fin 3 → ℝ) := {v | v 0 + v 1 ^ 2 ≤ 1 ∧ v 1 ≤ 0 ∧ v 2 = 1}

/-- The first summand: the closed convex hull of the two parabolic regions. -/
def setA : Set (Fin 3 → ℝ) := closedConvexHull ℝ (D0 ∪ D1)

/-- The second summand: the vertical unit segment over the origin. -/
def setB : Set (Fin 3 → ℝ) := {v | v 0 = 0 ∧ v 1 = 0 ∧ 0 ≤ v 2 ∧ v 2 ≤ 1}

/-- The Minkowski sum of `setA` and `setB`. -/
def setC : Set (Fin 3 → ℝ) := {z | ∃ x ∈ setA, ∃ y ∈ setB, z = x + y}

/-- `setA` is closed. -/
theorem isClosed_setA : IsClosed setA := isClosed_closedConvexHull

/-- `setA` is convex. -/
theorem convex_setA : Convex ℝ setA := convex_closedConvexHull

/-- A closed half-space of `Fin 3 → ℝ`. -/
def halfSpace (α₀ α₁ α₂ M : ℝ) : Set (Fin 3 → ℝ) := {v | α₀ * v 0 + α₁ * v 1 + α₂ * v 2 ≤ M}

/-- Closed half-spaces are closed. -/
lemma isClosed_halfSpace (α₀ α₁ α₂ M : ℝ) : IsClosed (halfSpace α₀ α₁ α₂ M) :=
  isClosed_le (f := fun v : Fin 3 → ℝ => α₀ * v 0 + α₁ * v 1 + α₂ * v 2) (by fun_prop)
    continuous_const

/-- Closed half-spaces are convex. -/
lemma convex_halfSpace (α₀ α₁ α₂ M : ℝ) : Convex ℝ (halfSpace α₀ α₁ α₂ M) := by
  intro x hx y hy a b ha hb hab
  simp only [halfSpace, Set.mem_ofPred_eq, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hx hy ⊢
  have h1 := mul_le_mul_of_nonneg_left hx ha
  have h2 := mul_le_mul_of_nonneg_left hy hb
  have hM : M = a * M + b * M := by rw [← add_mul, hab, one_mul]
  calc _ = a * (α₀ * x 0 + α₁ * x 1 + α₂ * x 2) + b * (α₀ * y 0 + α₁ * y 1 + α₂ * y 2) := by ring
    _ ≤ M := by linarith

/-- `setB` is closed. -/
theorem isClosed_setB : IsClosed setB := by
  have : setB = halfSpace 1 0 0 0 ∩ halfSpace (-1) 0 0 0 ∩ halfSpace 0 1 0 0 ∩
      halfSpace 0 (-1) 0 0 ∩ halfSpace 0 0 (-1) 0 ∩ halfSpace 0 0 1 1 := by
    ext v; simp only [setB, halfSpace, Set.mem_inter_iff, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨h0, h1, h2, h3⟩; simp [h0, h1]; constructor <;> linarith
    · intro h; simp at h; refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  rw [this]
  exact (((((isClosed_halfSpace _ _ _ _).inter (isClosed_halfSpace _ _ _ _)).inter
    (isClosed_halfSpace _ _ _ _)).inter (isClosed_halfSpace _ _ _ _)).inter
    (isClosed_halfSpace _ _ _ _)).inter (isClosed_halfSpace _ _ _ _)

/-- `setB` is convex. -/
theorem convex_setB : Convex ℝ setB := by
  intro x ⟨hx0, hx1, hx2, hx3⟩ y ⟨hy0, hy1, hy2, hy3⟩ a b ha hb hab
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [hx0, hx1, hy0, hy1] <;> nlinarith

/-- Face lemma, upper side: a point of `setA` over `(1 - s², s)` with `s > 0` has height `0`. -/
theorem height_eq_zero {s : ℝ} (hs : 0 < s) {x : Fin 3 → ℝ} (hx : x ∈ setA)
    (h0 : x 0 = 1 - s ^ 2) (h1 : x 1 = s) : x 2 = 0 := by
  have hsub : D0 ∪ D1 ⊆ halfSpace 1 (2 * s) (s ^ 2) (1 + s ^ 2) ∩ halfSpace 0 0 (-1) 0 := by
    rintro v (⟨v0, v1, v2⟩ | ⟨v0, v1, v2⟩) <;>
      simp only [halfSpace, Set.mem_inter_iff, Set.mem_ofPred_eq, v2] <;> constructor
    · nlinarith [sq_nonneg (v 1 - s)]
    · norm_num
    · nlinarith [sq_nonneg (v 1), mul_nonpos_of_nonneg_of_nonpos hs.le v1]
    · norm_num
  obtain ⟨hA, hB⟩ := closedConvexHull_min hsub
    ((convex_halfSpace _ _ _ _).inter (convex_halfSpace _ _ _ _))
    ((isClosed_halfSpace _ _ _ _).inter (isClosed_halfSpace _ _ _ _)) hx
  simp only [halfSpace, Set.mem_ofPred_eq, h0, h1] at hA hB
  have : s ^ 2 * x 2 ≤ 0 := by nlinarith
  have hs2 : 0 < s ^ 2 := by positivity
  have : x 2 ≤ 0 := by nlinarith
  linarith

/-- Face lemma, lower side: a point of `setA` over `(1 - s², s)` with `s < 0` has height `1`. -/
theorem height_eq_one {s : ℝ} (hs : s < 0) {x : Fin 3 → ℝ} (hx : x ∈ setA)
    (h0 : x 0 = 1 - s ^ 2) (h1 : x 1 = s) : x 2 = 1 := by
  have hsub : D0 ∪ D1 ⊆ halfSpace 1 (2 * s) (-s ^ 2) 1 ∩ halfSpace 0 0 1 1 := by
    rintro v (⟨v0, v1, v2⟩ | ⟨v0, v1, v2⟩) <;>
      simp only [halfSpace, Set.mem_inter_iff, Set.mem_ofPred_eq, v2] <;> constructor
    · nlinarith [sq_nonneg (v 1), mul_nonpos_of_nonpos_of_nonneg hs.le v1]
    · norm_num
    · nlinarith [sq_nonneg (v 1 - s)]
    · norm_num
  obtain ⟨hA, hB⟩ := closedConvexHull_min hsub
    ((convex_halfSpace _ _ _ _).inter (convex_halfSpace _ _ _ _))
    ((isClosed_halfSpace _ _ _ _).inter (isClosed_halfSpace _ _ _ _)) hx
  simp only [halfSpace, Set.mem_ofPred_eq, h0, h1] at hA hB
  have : s ^ 2 * (1 - x 2) ≤ 0 := by nlinarith
  have hs2 : 0 < s ^ 2 := by nlinarith
  have : 1 - x 2 ≤ 0 := by nlinarith
  linarith

/-- The point of height `h` over the parabola at parameter `s`. -/
def pt (s h : ℝ) : Fin 3 → ℝ := ![1 - s ^ 2, s, h]

/-- For `s ≥ 0`, `pt s 1 = pt s 0 + (0, 0, 1)` lies in the sum. -/
lemma pt_mem_C_of_nonneg {s : ℝ} (hs : 0 ≤ s) : pt s 1 ∈ setC := by
  refine ⟨pt s 0, subset_closedConvexHull (Or.inl ?_), ![0, 0, 1], by simp [setB], ?_⟩
  · refine ⟨?_, ?_, ?_⟩ <;> simp [pt, hs]
  · ext i; fin_cases i <;> simp [pt]

/-- For `s ≤ 0`, `pt s 1 = pt s 1 + 0` lies in the sum. -/
lemma pt_mem_C_of_nonpos {s : ℝ} (hs : s ≤ 0) : pt s 1 ∈ setC := by
  refine ⟨pt s 1, subset_closedConvexHull (Or.inr ?_), 0, by simp [setB], by simp⟩
  refine ⟨?_, ?_, ?_⟩ <;> simp [pt, hs]

/-- The curve `s ↦ pt s 1` is continuous. -/
lemma continuous_pt : Continuous fun s => pt s 1 := by
  unfold pt; fun_prop

/-- Core lemma: no continuous `a : setC → setA` has `c - a c ∈ setB` for every `c`. -/
theorem not_exists_continuous :
    ¬ ∃ a : setC → setA, Continuous a ∧ ∀ c : setC, c.val - (a c).val ∈ setB := by
  rintro ⟨a, ha, hab⟩
  -- horizontal coordinates of `a c` agree with those of `c`
  have hor : ∀ c : setC, (a c).val 0 = c.val 0 ∧ (a c).val 1 = c.val 1 := by
    intro c; obtain ⟨h0, h1, -⟩ := hab c
    simp only [Pi.sub_apply] at h0 h1; constructor <;> linarith
  set c0 : setC := ⟨pt 0 1, pt_mem_C_of_nonneg le_rfl⟩
  have F : Continuous fun c : setC => (a c).val 2 :=
    (continuous_apply 2).comp (continuous_subtypeVal.comp ha)
  have hu : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  have hpos : ∀ n : ℕ, 0 < 1 / ((n : ℝ) + 1) := fun n => by positivity
  let up : ℕ → setC := fun n => ⟨pt (1 / ((n : ℝ) + 1)) 1, pt_mem_C_of_nonneg (hpos n).le⟩
  let dn : ℕ → setC := fun n => ⟨pt (-(1 / ((n : ℝ) + 1))) 1,
    pt_mem_C_of_nonpos (by linarith [hpos n])⟩
  have tup : Tendsto up atTop (𝓝 c0) := by
    rw [tendsto_subtype_rng]
    exact (continuous_pt.tendsto 0).comp hu
  have tdn : Tendsto dn atTop (𝓝 c0) := by
    rw [tendsto_subtype_rng]
    have hu' : Tendsto (fun n : ℕ => -(1 / ((n : ℝ) + 1))) atTop (𝓝 0) := by
      simpa using hu.neg
    exact (continuous_pt.tendsto 0).comp hu'
  have vup : ∀ n, (a (up n)).val 2 = 0 := fun n =>
    height_eq_zero (hpos n) (a (up n)).property (by rw [(hor (up n)).1]; simp [up, pt])
      (by rw [(hor (up n)).2]; simp [up, pt])
  have vdn : ∀ n, (a (dn n)).val 2 = 1 := fun n =>
    height_eq_one (s := -(1 / ((n : ℝ) + 1))) (by linarith [hpos n]) (a (dn n)).property
      (by rw [(hor (dn n)).1]; simp [dn, pt]) (by rw [(hor (dn n)).2]; simp [dn, pt])
  have e1 : (a c0).val 2 = 0 :=
    tendsto_nhds_unique ((F.tendsto c0).comp tup) (by simp [Function.comp_def, vup])
  have e2 : (a c0).val 2 = 1 :=
    tendsto_nhds_unique ((F.tendsto c0).comp tdn) (by simp [Function.comp_def, vdn])
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1328
