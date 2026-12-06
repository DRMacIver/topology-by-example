/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07
import Halbeisen.Ch07.S_hausdorff_paradox_sphere

/-!
# Halbeisen 7.S.hausdorff_no_invariant_measure: no invariant measure on the sphere

The item records a consequence of Hausdorff's decomposition of the sphere `S₂`: there is no
non-vanishing measure defined on all subsets of `S₂` that gives congruent sets the same measure.
The Lean statement says that no function `μ : Set R3 → ℝ` satisfies the glossary predicate
`IsInvariantSphereMeasure μ`. That predicate reads only the values of `μ` on subsets of `S₂`, asks for
non-negativity and finite additivity there, requires `μ(S₂) > 0` as the non-vanishing clause, and asks
for equal values on congruent subsets of `S₂`. Since `μ` is non-negative and additive, `μ(S₂) > 0` is
the same as `μ` not vanishing on every subset of `S₂`.

The statement does not mention the labelling of the Cayley graph of `H`, so the dropped lightface clause
of the labelling is not relevant to it. The derivation from the decomposition, which uses the earlier
items 7.S.hausdorff_images and 7.S.hausdorff_fixed_countable, belongs to the proof stage.

Claims of the item that are not formalized: none. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open Matrix

/-! ### Helpers -/

/-- Measure facts on subsets of the sphere, read off from `IsInvariantSphereMeasure`. -/
private lemma sm_add {μ : Set R3 → ℝ} (hμ : IsInvariantSphereMeasure μ) {X Y : Set R3}
    (hX : X ⊆ Metric.sphere (0 : R3) 1) (hY : Y ⊆ Metric.sphere (0 : R3) 1) (hd : Disjoint X Y) :
    μ (X ∪ Y) = μ X + μ Y :=
  hμ.2.2.1 X hX Y hY hd

private lemma sm_nonneg {μ : Set R3 → ℝ} (hμ : IsInvariantSphereMeasure μ) {X : Set R3}
    (hX : X ⊆ Metric.sphere (0 : R3) 1) : 0 ≤ μ X :=
  hμ.1 X hX

private lemma sm_cong {μ : Set R3 → ℝ} (hμ : IsInvariantSphereMeasure μ) {X Y : Set R3}
    (hX : X ⊆ Metric.sphere (0 : R3) 1) (hY : Y ⊆ Metric.sphere (0 : R3) 1) (h : IsCongruent X Y) :
    μ X = μ Y :=
  hμ.2.2.2 X hX Y hY h

private lemma sm_mono {μ : Set R3 → ℝ} (hμ : IsInvariantSphereMeasure μ) {X Y : Set R3}
    (hXY : X ⊆ Y) (hY : Y ⊆ Metric.sphere (0 : R3) 1) : μ X ≤ μ Y := by
  have hX : X ⊆ Metric.sphere (0 : R3) 1 := hXY.trans hY
  have hd : Y \ X ⊆ Metric.sphere (0 : R3) 1 := Set.sdiff_subset.trans hY
  have h := sm_add hμ hX hd Set.disjoint_sdiff_right
  rw [Set.union_sdiff_cancel hXY] at h
  have := sm_nonneg hμ hd
  linarith

/-! ### Rotations about the coordinate axes -/

/-- The rotation about the `z`-axis by the angle `θ`. -/
noncomputable def rotAxisZ (θ : ℝ) : SO3 :=
  ⟨!![Real.cos θ, -Real.sin θ, 0; Real.sin θ, Real.cos θ, 0; 0, 0, 1], by
    rw [Matrix.mem_specialOrthogonalGroup_iff, Matrix.mem_orthogonalGroup_iff]
    refine ⟨?_, ?_⟩
    · ext i j
      fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three] <;>
        nlinarith [Real.sin_sq_add_cos_sq θ]
    · simp [Matrix.det_fin_three]; nlinarith [Real.sin_sq_add_cos_sq θ]⟩

/-- The rotation about the `x`-axis by the angle `s`. -/
noncomputable def rotAxisX (s : ℝ) : SO3 :=
  ⟨!![1, 0, 0; 0, Real.cos s, -Real.sin s; 0, Real.sin s, Real.cos s], by
    rw [Matrix.mem_specialOrthogonalGroup_iff, Matrix.mem_orthogonalGroup_iff]
    refine ⟨?_, ?_⟩
    · ext i j
      fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three] <;>
        nlinarith [Real.sin_sq_add_cos_sq s]
    · simp [Matrix.det_fin_three]; nlinarith [Real.sin_sq_add_cos_sq s]⟩

private lemma rotAxisZ_coord0 (θ : ℝ) (p : R3) :
    rotate (rotAxisZ θ) p 0 = Real.cos θ * p 0 - Real.sin θ * p 1 := by
  simp [rotate, rotAxisZ, dotProduct, Fin.sum_univ_three]; ring

private lemma rotAxisZ_coord1 (θ : ℝ) (p : R3) :
    rotate (rotAxisZ θ) p 1 = Real.sin θ * p 0 + Real.cos θ * p 1 := by
  simp [rotate, rotAxisZ, dotProduct, Fin.sum_univ_three]

private lemma rotAxisX_coord0 (s : ℝ) (p : R3) : rotate (rotAxisX s) p 0 = p 0 := by
  simp [rotate, rotAxisX, dotProduct, Fin.sum_univ_three]

private lemma rotAxisX_coord1 (s : ℝ) (p : R3) :
    rotate (rotAxisX s) p 1 = Real.cos s * p 1 - Real.sin s * p 2 := by
  simp [rotate, rotAxisX, dotProduct, Fin.sum_univ_three]; ring

/-- Rotations preserve the Euclidean norm, because their matrices are orthogonal. -/
private lemma rotate_norm_eq' (g : SO3) (x : R3) : ‖rotate g x‖ = ‖x‖ := by
  have hg : Matrix.transpose (g : Matrix (Fin 3) (Fin 3) ℝ) * (g : Matrix (Fin 3) (Fin 3) ℝ) = 1 :=
    (Matrix.mem_orthogonalGroup_iff' (Fin 3) ℝ).1 (Matrix.mem_specialOrthogonalGroup_iff.1 g.2).1
  have key : ∀ v : Fin 3 → ℝ,
      ∑ i, ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) i ^ 2 = ∑ i, v i ^ 2 := by
    intro v
    have e : ∑ i, ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) i ^ 2
        = ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) ⬝ᵥ ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) := by
      simp [dotProduct, sq]
    rw [e, dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, hg,
      Matrix.one_mulVec]
    simp [dotProduct, sq]
  rw [EuclideanSpace.norm_eq, EuclideanSpace.norm_eq]
  congr 1
  simpa [rotate, Real.norm_eq_abs, sq_abs] using key (WithLp.ofLp x)

private lemma rotate_mem_sphere' (g : SO3) {x : R3} (hx : x ∈ Metric.sphere (0 : R3) 1) :
    rotate g x ∈ Metric.sphere (0 : R3) 1 := by
  rw [mem_sphere_zero_iff_norm] at hx ⊢
  rw [rotate_norm_eq', hx]

private lemma sphere_coords {p : R3} (hp : p ∈ Metric.sphere (0 : R3) 1) :
    p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2 = 1 := by
  rw [mem_sphere_zero_iff_norm] at hp
  have h := EuclideanSpace.norm_sq_eq p
  rw [hp, Fin.sum_univ_three] at h
  simp [Real.norm_eq_abs, sq_abs] at h
  linarith

/-! ### Countable sets of parameters -/

private lemma countable_of_cos_sub {θ₀ : ℝ} {S : Set ℝ} (h : ∀ θ ∈ S, Real.cos (θ - θ₀) = 1) :
    S.Countable := by
  refine (Set.countable_range (fun n : ℤ => θ₀ + n * (2 * Real.pi))).mono ?_
  intro θ hθ
  obtain ⟨n, hn⟩ := (Real.cos_eq_one_iff _).1 (h θ hθ)
  exact ⟨n, by simp only; linarith⟩

private lemma countable_of_sin_sub {s₀ : ℝ} {S : Set ℝ} (h : ∀ s ∈ S, Real.sin (s - s₀) = 0) :
    S.Countable := by
  refine (Set.countable_range (fun n : ℤ => s₀ + n * Real.pi)).mono ?_
  intro s hs
  obtain ⟨n, hn⟩ := Real.sin_eq_zero_iff.1 (h s hs)
  exact ⟨n, by simp only; linarith⟩

/-- Two rotations about the `z`-axis that send the same point to the same point differ by a multiple of
`2π`, as long as the point is not on the axis. -/
private lemma rotAxisZ_sub_eq_one {p : R3} (hp : p 0 ^ 2 + p 1 ^ 2 ≠ 0) {θ θ₀ : ℝ}
    (h : rotate (rotAxisZ θ) p = rotate (rotAxisZ θ₀) p) : Real.cos (θ - θ₀) = 1 := by
  have h0 := congrArg (fun v : R3 => v 0) h
  have h1 := congrArg (fun v : R3 => v 1) h
  simp only [rotAxisZ_coord0, rotAxisZ_coord1] at h0 h1
  have key : (p 0 ^ 2 + p 1 ^ 2) * (Real.cos (θ - θ₀) - 1) = 0 := by
    rw [Real.cos_sub]
    linear_combination (-(Real.cos θ * p 0 - Real.sin θ * p 1)) * h0
      + (-(Real.sin θ * p 0 + Real.cos θ * p 1)) * h1
      + (p 0 ^ 2 + p 1 ^ 2) * Real.sin_sq_add_cos_sq θ
  rcases mul_eq_zero.1 key with h' | h'
  · exact absurd h' hp
  · linarith

private lemma countable_rotAxisZ_fiber {p : R3} (hp : p 0 ^ 2 + p 1 ^ 2 ≠ 0) (q : R3) :
    {θ : ℝ | rotate (rotAxisZ θ) p = q}.Countable := by
  rcases Set.eq_empty_or_nonempty {θ : ℝ | rotate (rotAxisZ θ) p = q} with h | ⟨θ₀, h₀⟩
  · rw [h]; exact Set.countable_empty
  · refine countable_of_cos_sub (θ₀ := θ₀) ?_
    intro θ hθ
    exact rotAxisZ_sub_eq_one hp ((show rotate (rotAxisZ θ) p = q from hθ).trans
      (show rotate (rotAxisZ θ₀) p = q from h₀).symm)

/-- The parameters `s` for which the `x`-axis rotation puts a point of the `z`-axis on a point with
zero horizontal coordinates; for a point of the sphere this is countable. -/
private lemma countable_horizontal {p : R3} (hp : p ∈ Metric.sphere (0 : R3) 1) :
    {s : ℝ | p 0 = 0 ∧ Real.cos s * p 1 - Real.sin s * p 2 = 0}.Countable := by
  rcases Set.eq_empty_or_nonempty {s : ℝ | p 0 = 0 ∧ Real.cos s * p 1 - Real.sin s * p 2 = 0}
    with h | ⟨s₀, h₀⟩
  · rw [h]; exact Set.countable_empty
  · refine countable_of_sin_sub (s₀ := s₀) ?_
    rintro s ⟨hp0, hs⟩
    obtain ⟨-, hs₀⟩ := h₀
    have hn : p 1 ^ 2 + p 2 ^ 2 = 1 := by
      have := sphere_coords hp
      rw [hp0] at this
      linear_combination this
    have h1 : Real.sin (s - s₀) * p 1 = 0 := by
      rw [Real.sin_sub]; linear_combination Real.sin s * hs₀ - Real.sin s₀ * hs
    have h2 : Real.sin (s - s₀) * p 2 = 0 := by
      rw [Real.sin_sub]; linear_combination Real.cos s * hs₀ - Real.cos s₀ * hs
    have h3 : Real.sin (s - s₀) * (p 1 ^ 2 + p 2 ^ 2) = 0 := by
      linear_combination p 1 * h1 + p 2 * h2
    rw [hn, mul_one] at h3
    exact h3

/-! ### The rotation moving the countable set off itself -/

/-- A countable set of points of the sphere is moved off itself by some rotation. -/
private lemma exists_rotate_disjoint {F : Set R3} (hFS : F ⊆ Metric.sphere (0 : R3) 1)
    (hF : F.Countable) : ∃ g : SO3, Disjoint F (rotate g '' F) := by
  have hE : (⋃ p ∈ F, {s : ℝ | p 0 = 0 ∧ Real.cos s * p 1 - Real.sin s * p 2 = 0}).Countable :=
    Set.Countable.biUnion hF (fun p hp => countable_horizontal (hFS hp))
  obtain ⟨s, hs⟩ : ∃ s : ℝ,
      s ∉ ⋃ p ∈ F, {s : ℝ | p 0 = 0 ∧ Real.cos s * p 1 - Real.sin s * p 2 = 0} := by
    by_contra hc
    push Not at hc
    exact Cardinal.not_countable_real (Set.Countable.mono (fun t _ => hc t) hE)
  have hnz : ∀ p ∈ F, rotate (rotAxisX s) p 0 ^ 2 + rotate (rotAxisX s) p 1 ^ 2 ≠ 0 := by
    intro p hp hzero
    rw [rotAxisX_coord0, rotAxisX_coord1] at hzero
    have hx : p 0 ^ 2 = 0 := by nlinarith [sq_nonneg (p 0), sq_nonneg (Real.cos s * p 1 - Real.sin s * p 2)]
    have hy : (Real.cos s * p 1 - Real.sin s * p 2) ^ 2 = 0 := by
      nlinarith [sq_nonneg (p 0), sq_nonneg (Real.cos s * p 1 - Real.sin s * p 2)]
    apply hs
    exact Set.mem_biUnion hp ⟨(pow_eq_zero_iff two_ne_zero).1 hx,
      (pow_eq_zero_iff two_ne_zero).1 hy⟩
  have hBc : (⋃ p ∈ F, ⋃ q ∈ F, {θ : ℝ | rotate (rotAxisZ θ) (rotate (rotAxisX s) p) = q}).Countable :=
    Set.Countable.biUnion hF fun p hp =>
      Set.Countable.biUnion hF fun q _ => countable_rotAxisZ_fiber (hnz p hp) q
  obtain ⟨θ, hθ⟩ : ∃ θ : ℝ, ∀ p ∈ F, ∀ q ∈ F, rotate (rotAxisZ θ) (rotate (rotAxisX s) p) ≠ q := by
    by_contra hc
    push Not at hc
    refine Cardinal.not_countable_real (Set.Countable.mono (fun t _ => ?_) hBc)
    obtain ⟨p, hp, q, hq, heq⟩ := hc t
    exact Set.mem_biUnion hp (Set.mem_biUnion hq heq)
  refine ⟨rotAxisZ θ * rotAxisX s, ?_⟩
  rw [Set.disjoint_left]
  rintro x hx ⟨p, hp, rfl⟩
  exact hθ p hp _ hx (rotate_mul _ _ _).symm

/-! ### The theorem -/

/-- Halbeisen 7.S.hausdorff_no_invariant_measure. There is no function on subsets of the sphere `S₂`
that is non-negative and finitely additive there, is positive on `S₂`, and takes equal values on
congruent subsets of `S₂`. -/
theorem hausdorff_no_invariant_sphere_measure : ¬ ∃ μ : Set R3 → ℝ, IsInvariantSphereMeasure μ := by
  rintro ⟨μ, hμ⟩
  obtain ⟨L, M, -, -, hM, hpart⟩ := hausdorff_paradox_sphere_exists
  obtain ⟨hAB, hAC, hBC, hAF, hBF, hCF, hcov, hFc, hcB, hcC, hcBC⟩ := hpart
  set A := hausdorffA L M with hAdef
  set B := hausdorffB L M with hBdef
  set C := hausdorffC L M with hCdef
  set F := hausdorffFixed with hFdef
  have hFS : F ⊆ Metric.sphere (0 : R3) 1 := fun y hy => hy.1
  have hAS : A ⊆ Metric.sphere (0 : R3) 1 := by
    intro x hx; rw [hcov]; simp [hx]
  have hBS : B ⊆ Metric.sphere (0 : R3) 1 := by
    intro x hx; rw [hcov]; simp [hx]
  have hCS : C ⊆ Metric.sphere (0 : R3) 1 := by
    intro x hx; rw [hcov]; simp [hx]
  have hBCS : B ∪ C ⊆ Metric.sphere (0 : R3) 1 := Set.union_subset hBS hCS
  have hABCS : A ∪ B ∪ C ⊆ Metric.sphere (0 : R3) 1 :=
    Set.union_subset (Set.union_subset hAS hBS) hCS
  -- the paradox: A, B, C all have measure zero
  have hμB : μ A = μ B := sm_cong hμ hAS hBS hcB
  have hμC : μ A = μ C := sm_cong hμ hAS hCS hcC
  have hμBC : μ A = μ (B ∪ C) := sm_cong hμ hAS hBCS hcBC
  have hμadd : μ (B ∪ C) = μ B + μ C := sm_add hμ hBS hCS hBC
  have hA0 : μ A = 0 := by linarith
  have hABC : μ (A ∪ B ∪ C) = 0 := by
    rw [sm_add hμ (Set.union_subset hAS hBS) hCS (Set.disjoint_union_left.2 ⟨hAC, hBC⟩),
      sm_add hμ hAS hBS hAB]
    linarith
  -- the sphere is the non-fixed part plus the countable fixed set
  have hdisjF : Disjoint (A ∪ B ∪ C) F :=
    Set.disjoint_union_left.2 ⟨Set.disjoint_union_left.2 ⟨hAF, hBF⟩, hCF⟩
  have hSF : μ (Metric.sphere (0 : R3) 1) = μ F := by
    rw [hcov, sm_add hμ hABCS hFS hdisjF, hABC, zero_add]
  -- a rotated copy of the fixed set is disjoint from it, and has the same measure
  obtain ⟨g, hg⟩ := exists_rotate_disjoint hFS hFc
  have hF'S : rotate g '' F ⊆ Metric.sphere (0 : R3) 1 := by
    rintro _ ⟨x, hx, rfl⟩
    exact rotate_mem_sphere' g (hFS hx)
  have hF'μ : μ (rotate g '' F) = μ F := sm_cong hμ hF'S hFS ⟨g, 0, by simp⟩
  have hdouble := sm_add hμ hFS hF'S hg
  have hle := sm_mono hμ (Set.union_subset hFS hF'S) (subset_refl _)
  have hpos := hμ.2.1
  have hFnn := sm_nonneg hμ hFS
  linarith

end Halbeisen
