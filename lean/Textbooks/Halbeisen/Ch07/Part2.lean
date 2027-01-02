/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib.GroupTheory.FreeGroup.CyclicallyReduced
import Mathlib.SetTheory.Cardinal.Free
import Halbeisen.Glossary.Ch07
import Halbeisen.Ch07.Part1

/-!
# `Halbeisen.Ch07.Part2` (part 2 of 2)

This module consolidates 11 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch07.S_hausdorff_no_invariant_measure`: Halbeisen 7.S.hausdorff_no_invariant_measure: no invariant measure on the sphere
* `Halbeisen.Ch07.S_robinson_chi_powers`: Halbeisen 7.S.robinson_chi_powers: explicit forms of the powers of Robinson's rotation chi
* `Halbeisen.Ch07.S_robinson_chi_word_nontrivial`: Halbeisen 7.S.robinson_chi_word_nontrivial: the alternating words in χ and φ are not the identity
* `Halbeisen.Ch07.S_robinson_reduced_products`: Halbeisen 7.S.robinson_reduced_products: alternating products of Robinson's rotations are not the identity
* `Halbeisen.Ch07.S_robinson_two_balls`: Halbeisen 7.S.robinson_two_balls: the solid ball is equidecomposable with two balls
* `Halbeisen.Ch07.S_not_four_pieces`: Halbeisen 7.S.not_four_pieces: the solid ball is not four-piece equidecomposable with two copies of itself
* `Halbeisen.Ch07.S_no_volume_function`: Halbeisen 7.S.no_volume_function: there is no volume function on all subsets of ℝ³
* `Halbeisen.Ch07.S_banach_tarski_notes`: Halbeisen 7.S.banach_tarski_notes: the Banach–Tarski equidecomposability results
* `Halbeisen.Ch07.RR047`: Halbeisen, Related Result 47: smaller by finite decomposition for intervals and discs
* `Halbeisen.Ch07.RR048`: Halbeisen, Related Result 48: limits of decomposability
* `Halbeisen.Ch07.RR049`: Halbeisen, Related Result 49: squaring the disc

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_hausdorff_no_invariant_measure

/-!
## Halbeisen 7.S.hausdorff_no_invariant_measure: no invariant measure on the sphere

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

end S_hausdorff_no_invariant_measure

section S_robinson_chi_powers

/-!
## Halbeisen 7.S.robinson_chi_powers: explicit forms of the powers of Robinson's rotation chi

The item gives closed forms for the positive powers of the rotation `χ = ψφψ` and for the powers of its inverse,
written as alternating products of the two rotations `φ` and `ψ`. The Lean statements use `robinsonChi` for `χ`,
`hausdorffPhi` and `hausdorffPsi` for `φ` and `ψ`, and the integer power `χ ^ (-m)` for the inverse power. Both
formulas are stated for every positive natural number `m`. The proofs are by induction on the exponent: the
positive formula needs only the definition of `χ`, and the inverse formula first identifies `χ⁻¹` using
`φ² = 1` and `ψ³ = 1` (proved earlier in the book, 7.S.hausdorff_generators_facts), then runs the same kind of
induction. The item has no deferred parts, and no degenerate-case hypothesis is needed.
-/

namespace Halbeisen

/-- The inverse of `χ` is `ψ² φ ψ²`: the product `χ · ψ² φ ψ²` collapses using `ψ³ = 1` and `φ² = 1`. -/
private theorem robinsonChi_inv_eq :
    robinsonChi⁻¹ = hausdorffPsi ^ 2 * hausdorffPhi * hausdorffPsi ^ 2 := by
  apply inv_eq_of_mul_eq_one_right
  have h3 : hausdorffPsi * hausdorffPsi ^ 2 = 1 := by
    rw [← pow_succ']
    exact hausdorffPsi_cube_eq_one
  have h2 : hausdorffPhi * hausdorffPhi = 1 := by
    rw [← pow_two]
    exact hausdorffPhi_sq_eq_one
  calc hausdorffPsi * hausdorffPhi * hausdorffPsi * (hausdorffPsi ^ 2 * hausdorffPhi * hausdorffPsi ^ 2)
      = hausdorffPsi * hausdorffPhi * (hausdorffPsi * hausdorffPsi ^ 2) * hausdorffPhi * hausdorffPsi ^ 2 := by
        simp only [mul_assoc]
    _ = hausdorffPsi * (hausdorffPhi * hausdorffPhi) * hausdorffPsi ^ 2 := by
        rw [h3]
        simp only [mul_one, mul_assoc]
    _ = hausdorffPsi * hausdorffPsi ^ 2 := by
        rw [h2, mul_one]
    _ = 1 := h3

/-- Positive powers of `χ`, indexed by the successor `n + 1`, in the book's form. -/
private theorem robinsonChi_pow_succ_formula (n : ℕ) :
    robinsonChi ^ (n + 1) = hausdorffPsi * (hausdorffPhi * hausdorffPsi ^ 2) ^ n * hausdorffPhi * hausdorffPsi := by
  induction n with
  | zero => simp [robinsonChi]
  | succ k ih =>
    rw [pow_succ robinsonChi (k + 1), ih, pow_succ (hausdorffPhi * hausdorffPsi ^ 2) k]
    simp only [robinsonChi, mul_assoc, sq]

/-- The `ψ⁴` collapse used in the inverse formula: `ψ² · ψ² = ψ`, from `ψ³ = 1`. -/
private theorem psi_sq_mul_psi_sq : hausdorffPsi ^ 2 * hausdorffPsi ^ 2 = hausdorffPsi := by
  rw [← pow_add, show (2 : ℕ) + 2 = 1 + 3 from rfl, pow_add, hausdorffPsi_cube_eq_one, pow_one, mul_one]

/-- The inverse powers of `χ`, indexed by the successor `n + 1`, in the book's form. -/
private theorem robinsonChi_inv_pow_succ_formula (n : ℕ) :
    (robinsonChi ^ (n + 1))⁻¹ = hausdorffPsi ^ 2 * hausdorffPhi * (hausdorffPsi * hausdorffPhi) ^ n * hausdorffPsi ^ 2 := by
  induction n with
  | zero => simp [robinsonChi_inv_eq]
  | succ k ih =>
    have hcollapse : ∀ Z : SO3, hausdorffPsi ^ 2 * (hausdorffPsi ^ 2 * Z) = hausdorffPsi * Z := by
      intro Z
      rw [← mul_assoc, psi_sq_mul_psi_sq]
    rw [pow_succ robinsonChi (k + 1), mul_inv_rev, ih, robinsonChi_inv_eq,
      pow_succ' (hausdorffPsi * hausdorffPhi) k]
    simp only [mul_assoc]
    rw [hcollapse]

/-- Halbeisen 7.S.robinson_chi_powers. For every positive `m`, the `m`-th power of `χ` equals
`ψ (φ ψ²)^{m-1} φ ψ`. -/
theorem robinsonChi_pow_eq_psi_phi_psi_sq_pow (m : ℕ) (hm : 0 < m) :
    robinsonChi ^ m = hausdorffPsi * (hausdorffPhi * hausdorffPsi ^ 2) ^ (m - 1) * hausdorffPhi * hausdorffPsi := by
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  rw [Nat.add_sub_cancel]
  exact robinsonChi_pow_succ_formula n

/-- Halbeisen 7.S.robinson_chi_powers. For every positive `m`, the inverse of the `m`-th power of `χ`, that is
`χ ^ (-m)`, equals `ψ² φ (ψ φ)^{m-1} ψ²`. -/
theorem robinsonChi_zpow_neg_eq_psi_sq_phi_psi_phi_pow (m : ℕ) (hm : 0 < m) :
    robinsonChi ^ (-(m : ℤ)) = hausdorffPsi ^ 2 * hausdorffPhi * (hausdorffPsi * hausdorffPhi) ^ (m - 1) * hausdorffPsi ^ 2 := by
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  rw [Nat.add_sub_cancel, zpow_neg, zpow_natCast, robinsonChi_inv_pow_succ_formula n]

end Halbeisen

end S_robinson_chi_powers

section S_robinson_chi_word_nontrivial

/-!
## Halbeisen 7.S.robinson_chi_word_nontrivial: the alternating words in χ and φ are not the identity

The item states that, for every `k ≥ 1` and all non-zero integer exponents `p₁, …, p_k`, the word
`χ^{p₁} φ χ^{p₂} φ ⋯ φ χ^{p_k}` in `SO(3)` differs from the identity. The word is written with the glossary's
`robinsonChi` and `hausdorffPhi`, and the identity is `1`. The notion `robinsonChi` is the glossary's
rotation `ψφψ`. The claim is stated for the explicit word built from a list of exponents indexed by
`Fin k`, so the case `k = 0` is excluded by the hypothesis `1 ≤ k` as in the book.

The proof follows the book's reduction to the earlier result that the words of the Hausdorff group with no
leading `φ` are not trivial. Each power `χ^p` with `p ≠ 0` is a product `W · ψ^{±1}`, where `W` is a
product of letters `ψ^{±1} φ`, and is therefore of the form `core A · ψ^{±1}` with `A` a non-empty list of
signs (`hausdorffWordCore` is that product of letters). Multiplying such elements with `φ` in between keeps
this shape, since a letter `ψ^{t} φ` is itself a letter. If the whole word were the identity, then
`core A` would be `ψ` or `ψ⁻¹`, which the earlier no-short-words result rules out.

The identities used are `φ² = 1` and `ψ³ = 1`, which are checked by matrix computation, and the
inversion `ψ⁻¹ = ψ²` that follows from them.
-/

namespace Halbeisen

-- LOCAL DEF

/-- Halbeisen 7.S.robinson_chi_word_nontrivial. The word `χ^{p₁} φ χ^{p₂} φ ⋯ φ χ^{p_k}` in `SO(3)`
for exponents `p : Fin k → ℤ`, written as the product of the powers of `χ` interleaved with copies of
`φ`. new (a name for the word displayed in the item). -/
noncomputable def robinsonChiPhiWord {k : ℕ} (p : Fin k → ℤ) : SO3 :=
  ((List.ofFn fun i : Fin k => robinsonChi ^ p i).intersperse hausdorffPhi).prod

private lemma hb_sqrt3_sq_S_robinson_chi_word_nontrivial : Real.sqrt 3 * Real.sqrt 3 = 3 := Real.mul_self_sqrt (by norm_num)

private lemma hb_sqrt3_pow_two_S_robinson_chi_word_nontrivial : Real.sqrt 3 ^ 2 = 3 := by
  rw [sq]
  exact hb_sqrt3_sq_S_robinson_chi_word_nontrivial

private lemma hb_sqrt3_pow_three_S_robinson_chi_word_nontrivial : Real.sqrt 3 ^ 3 = 3 * Real.sqrt 3 := by
  rw [pow_succ, hb_sqrt3_pow_two_S_robinson_chi_word_nontrivial]

private lemma hb_coe_mul_S_robinson_chi_word_nontrivial (x y : SO3) :
    ((x * y : SO3) : Matrix (Fin 3) (Fin 3) ℝ) = (x : Matrix (Fin 3) (Fin 3) ℝ) * (y : Matrix (Fin 3) (Fin 3) ℝ) :=
  rfl

private lemma hb_psi_coe_S_robinson_chi_word_nontrivial : ((hausdorffPsi : SO3) : Matrix (Fin 3) (Fin 3) ℝ) = hausdorffPsiMat := rfl

private lemma hb_phi_sq_S_robinson_chi_word_nontrivial : hausdorffPhi ^ 2 = 1 := by
  apply Subtype.ext
  rw [sq]
  show hausdorffPhiMat * hausdorffPhiMat = (1 : Matrix (Fin 3) (Fin 3) ℝ)
  rw [Matrix.one_fin_three]
  simp [hausdorffPhiMat]

private lemma hb_psi_cube_S_robinson_chi_word_nontrivial : hausdorffPsi ^ 3 = 1 := by
  apply Subtype.ext
  rw [pow_succ, pow_two, hb_coe_mul_S_robinson_chi_word_nontrivial, hb_coe_mul_S_robinson_chi_word_nontrivial, hb_psi_coe_S_robinson_chi_word_nontrivial]
  show hausdorffPsiMat * hausdorffPsiMat * hausdorffPsiMat = (1 : Matrix (Fin 3) (Fin 3) ℝ)
  rw [Matrix.one_fin_three]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [hausdorffPsiMat, Matrix.mul_apply, Fin.sum_univ_three] <;> ring_nf <;>
    simp only [hb_sqrt3_pow_two_S_robinson_chi_word_nontrivial, hb_sqrt3_pow_three_S_robinson_chi_word_nontrivial] <;> ring_nf

/-- The inverse of `φ` is `φ`. -/
private lemma hb_phi_inv : hausdorffPhi⁻¹ = hausdorffPhi :=
  inv_eq_of_mul_eq_one_right (by rw [← sq]; exact hb_phi_sq_S_robinson_chi_word_nontrivial)

/-- The inverse of `ψ` is `ψ²`. -/
private lemma hb_psi_inv : hausdorffPsi⁻¹ = hausdorffPsi ^ 2 := by
  have h : hausdorffPsi * hausdorffPsi ^ 2 = 1 := by
    rw [← pow_succ']
    exact hb_psi_cube_S_robinson_chi_word_nontrivial
  exact inv_eq_of_mul_eq_one_right h

/-- Two inverse copies of `ψ` multiply to `ψ`. -/
private lemma hb_psi_inv_mul_inv : hausdorffPsi⁻¹ * hausdorffPsi⁻¹ = hausdorffPsi := by
  rw [hb_psi_inv, ← pow_add]
  rw [show (2 + 2 : ℕ) = 3 + 1 from rfl, pow_succ, hb_psi_cube_S_robinson_chi_word_nontrivial, one_mul]

private lemma hb_sign_true : hausdorffPsiSign true = hausdorffPsi := by
  simp [hausdorffPsiSign]

private lemma hb_sign_false : hausdorffPsiSign false = hausdorffPsi⁻¹ := by
  simp [hausdorffPsiSign]

/-- The letter-product of a list of signs, with the book's convention that a letter is `ψ^{±1} φ`. -/
private lemma hb_core_append (A B : List Bool) :
    hausdorffWordCore (A ++ B) = hausdorffWordCore A * hausdorffWordCore B := by
  simp [hausdorffWordCore, List.map_append, List.prod_append]

private lemma hb_core_cons (b : Bool) (B : List Bool) :
    hausdorffWordCore (b :: B) = hausdorffPsiSign b * hausdorffPhi * hausdorffWordCore B := by
  simp [hausdorffWordCore, mul_assoc]

private lemma hb_core_single (b : Bool) :
    hausdorffWordCore [b] = hausdorffPsiSign b * hausdorffPhi := by
  simp [hausdorffWordCore]

/-- Elements of the form `core A · ψ^{±1}` with `A` a non-empty list of signs. -/
private def HbGood (x : SO3) : Prop :=
  ∃ A : List Bool, A ≠ [] ∧ ∃ t : Bool, x = hausdorffWordCore A * hausdorffPsiSign t

private lemma hb_good_mul_phi_mul {x y : SO3} (hx : HbGood x) (hy : HbGood y) :
    HbGood (x * hausdorffPhi * y) := by
  obtain ⟨A, hA, t, rfl⟩ := hx
  obtain ⟨B, _, s, rfl⟩ := hy
  refine ⟨A ++ t :: B, by simp [hA], s, ?_⟩
  rw [hb_core_append, hb_core_cons]
  simp only [mul_assoc]

private lemma hb_good_intersperse_aux (a : SO3) (L : List SO3) (ha : HbGood a)
    (hL : ∀ x ∈ L, HbGood x) :
    HbGood ((a :: L).intersperse hausdorffPhi).prod := by
  induction L generalizing a with
  | nil => simpa using ha
  | cons b L ih =>
    rw [List.intersperse_cons_cons]
    simp only [List.prod_cons]
    rw [← mul_assoc]
    have hrest := ih b (hL b (by simp)) (fun x hx => hL x (by simp [hx]))
    exact hb_good_mul_phi_mul ha hrest

private lemma hb_good_intersperse (L : List SO3) (hL : L ≠ []) (hG : ∀ x ∈ L, HbGood x) :
    HbGood (L.intersperse hausdorffPhi).prod := by
  cases L with
  | nil => exact absurd rfl hL
  | cons a L' => exact hb_good_intersperse_aux a L' (hG a (by simp)) (fun x hx => hG x (by simp [hx]))

/-- The positive powers of `χ`: `χ^{n+1} = core (true :: replicate n false) · ψ`. -/
private lemma hb_chi_pow_pos (n : ℕ) :
    robinsonChi ^ (n + 1) = hausdorffWordCore (true :: List.replicate n false) * hausdorffPsi := by
  induction n with
  | zero =>
    simp [robinsonChi, hausdorffWordCore, hausdorffPsiSign]
  | succ n ih =>
    have hrep : true :: List.replicate (n + 1) false =
        (true :: List.replicate n false) ++ [false] := by
      rw [List.replicate_succ', List.cons_append]
    rw [pow_succ, ih, hrep, hb_core_append, hb_core_single, hb_sign_false]
    unfold robinsonChi
    rw [hb_psi_inv, sq]
    simp only [mul_assoc]

/-- The inverse of `χ`: `χ⁻¹ = ψ⁻¹ φ ψ⁻¹`. -/
private lemma hb_chi_inv : robinsonChi⁻¹ = hausdorffPsi⁻¹ * hausdorffPhi * hausdorffPsi⁻¹ := by
  unfold robinsonChi
  simp only [mul_inv_rev, hb_phi_inv, mul_assoc]

/-- The negative powers of `χ`: `χ^{-(n+1)} = core (false :: replicate n true) · ψ⁻¹`. -/
private lemma hb_chi_pow_neg (n : ℕ) :
    robinsonChi ^ (-((n : ℤ) + 1)) =
      hausdorffWordCore (false :: List.replicate n true) * hausdorffPsi⁻¹ := by
  induction n with
  | zero =>
    rw [show -(((0 : ℕ) : ℤ) + 1) = -1 by norm_num, zpow_neg_one, hb_chi_inv]
    simp [hausdorffWordCore, hausdorffPsiSign, mul_assoc]
  | succ n ih =>
    have hexp : -(((n + 1 : ℕ) : ℤ) + 1) = -((n : ℤ) + 1) + (-1) := by push_cast; ring
    have hrep : false :: List.replicate (n + 1) true =
        (false :: List.replicate n true) ++ [true] := by
      rw [List.replicate_succ', List.cons_append]
    rw [hexp, zpow_add, zpow_neg_one, ih, hrep, hb_core_append, hb_core_single, hb_sign_true,
      hb_chi_inv]
    have key : hausdorffPsi⁻¹ * (hausdorffPsi⁻¹ * hausdorffPhi * hausdorffPsi⁻¹) =
        hausdorffPsi * hausdorffPhi * hausdorffPsi⁻¹ := by
      calc hausdorffPsi⁻¹ * (hausdorffPsi⁻¹ * hausdorffPhi * hausdorffPsi⁻¹)
          = (hausdorffPsi⁻¹ * hausdorffPsi⁻¹) * hausdorffPhi * hausdorffPsi⁻¹ := by
            simp only [mul_assoc]
        _ = hausdorffPsi * hausdorffPhi * hausdorffPsi⁻¹ := by rw [hb_psi_inv_mul_inv]
    rw [mul_assoc, key]
    simp only [mul_assoc]

/-- Every power `χ^p` with `p ≠ 0` lies in the shape `HbGood`. -/
private lemma hb_chi_zpow_good (p : ℤ) (hp : p ≠ 0) : HbGood (robinsonChi ^ p) := by
  rcases lt_or_gt_of_ne hp with h | h
  · obtain ⟨n, hn⟩ : ∃ n : ℕ, p = -((n : ℤ) + 1) := ⟨(-p - 1).toNat, by omega⟩
    subst hn
    exact ⟨false :: List.replicate n true, by simp, false, by
      rw [hb_chi_pow_neg n, hb_sign_false]⟩
  · obtain ⟨n, hn⟩ : ∃ n : ℕ, p = (n : ℤ) + 1 := ⟨(p - 1).toNat, by omega⟩
    subst hn
    refine ⟨true :: List.replicate n false, by simp, true, ?_⟩
    rw [show (n : ℤ) + 1 = ((n + 1 : ℕ) : ℤ) by push_cast; ring, zpow_natCast, hb_chi_pow_pos n,
      hb_sign_true]

/-- The word `χ^{p₁} φ ⋯ φ χ^{p_k}` lies in the shape `HbGood` when `k ≥ 1`. -/
private lemma hb_word_good (k : ℕ) (hk : 1 ≤ k) (p : Fin k → ℤ) (hp : ∀ i, p i ≠ 0) :
    HbGood ((List.ofFn fun i : Fin k => robinsonChi ^ p i).intersperse hausdorffPhi).prod := by
  have hne : List.ofFn (fun i : Fin k => robinsonChi ^ p i) ≠ [] := by
    intro h
    have hlen := congrArg List.length h
    simp at hlen
    omega
  refine hb_good_intersperse _ hne ?_
  intro x hx
  obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hx
  exact hb_chi_zpow_good (p i) (hp i)

theorem robinson_chi_word_ne_one (k : ℕ) (hk : 1 ≤ k) (p : Fin k → ℤ) (hp : ∀ i, p i ≠ 0) :
    robinsonChiPhiWord p ≠ 1 := by
  intro h
  have hG : HbGood (robinsonChiPhiWord p) := hb_word_good k hk p hp
  obtain ⟨A, hA, t, hAt⟩ := hG
  rw [h] at hAt
  have hcore : hausdorffWordCore A = (hausdorffPsiSign t)⁻¹ :=
    eq_inv_of_mul_eq_one_left hAt.symm
  have hnot := hausdorff_word_core_not_mem A.length (List.length_pos_iff.mpr hA) A.get
  rw [List.ofFn_get] at hnot
  apply hnot
  rw [hcore]
  cases t <;> simp [hausdorffPsiSign]

end Halbeisen

end S_robinson_chi_word_nontrivial

section S_robinson_reduced_products

/-!
## Halbeisen 7.S.robinson_reduced_products: alternating products of Robinson's rotations are not the identity

The item states, as an exercise, that a product of powers of the rotations `φ_1, …, φ_4` of Robinson's
group is never the identity, provided the powers are non-zero integers and consecutive factors use
different rotations. The Lean statement takes a number `k ≥ 1` of factors, a family `p : Fin k → ℤ` of
non-zero exponents, and a family `i : Fin k → ℕ` of indices with values in `{1, 2, 3, 4}`. The book's
indices `i_1, …, i_k` are the values of `i` at `0, …, k - 1`, so the condition `i_l ≠ i_{l+1}` reads
`i l ≠ i l'` whenever `l'.val = l.val + 1`. The product is taken in the book's order, the first factor
leftmost (`List.ofFn`), and the book's `ι` is the identity `1` of `SO(3)`. The powers are integer powers
in the group `SO(3)`, and the rotations are the glossary's `robinsonPhi`.

Two conventions are used. The indices are 0-based in `Fin k`, as above, and the restriction of `i` to
`{1, …, 4}` is stated as a hypothesis, since `robinsonPhi` is defined for every natural number. No
degenerate-case hypothesis is added: the book's assumption `k ≥ 1` is kept, since the empty product is
the identity. No labelling is involved, so the lightface convention does not apply. The item's statement
is formalized here, and its proof is given in full.

The proof reduces the product to a word in `χ` and `φ` of the kind treated by the earlier result
`robinson_chi_word_ne_one`. Writing `φ_m = χ^m φ χ^m`, each power of `φ_m` is a word in which `χ`-blocks
alternate with copies of `φ`, and the blocks at the junction of two consecutive factors merge into one
block. Its exponent is a sum `±i_l ± i_{l+1}`, which is non-zero because the consecutive indices differ
(or because the signs agree). The auxiliary words are written as lists of exponents, with the list
notation private to this file.
-/

namespace Halbeisen

/-- The word `χ^{x₁} φ χ^{x₂} φ ⋯ φ χ^{x_n}` of `SO(3)` for a list of exponents `x₁, …, x_n`, with the
empty list giving the identity. Private helper; it is a list form of the word in the earlier result. -/
private noncomputable def rrWord : List ℤ → SO3
  | [] => 1
  | [x] => robinsonChi ^ x
  | x :: y :: L => robinsonChi ^ x * hausdorffPhi * rrWord (y :: L)

private lemma rrWord_nil : rrWord [] = 1 := rfl

private lemma rrWord_single (x : ℤ) : rrWord [x] = robinsonChi ^ x := rfl

private lemma rrWord_cons_cons (x y : ℤ) (L : List ℤ) :
    rrWord (x :: y :: L) = robinsonChi ^ x * hausdorffPhi * rrWord (y :: L) := rfl

/-- A word with a non-empty tail splits off its first exponent. -/
private lemma rrWord_cons (z : ℤ) (M : List ℤ) (hM : M ≠ []) :
    rrWord (z :: M) = robinsonChi ^ z * hausdorffPhi * rrWord M := by
  cases M with
  | nil => exact absurd rfl hM
  | cons m M' => exact rrWord_cons_cons z m M'

/-- Two adjacent blocks merge into one block when the junction is between a block and the next block
with no `φ` in between. -/
private lemma rrWord_merge (L1 : List ℤ) (x y : ℤ) (G : List ℤ) :
    rrWord (L1 ++ [x]) * rrWord (y :: G) = rrWord (L1 ++ (x + y) :: G) := by
  induction L1 with
  | nil =>
    simp only [List.nil_append]
    cases G with
    | nil =>
      rw [rrWord_single, rrWord_single, rrWord_single, zpow_add]
    | cons g G' =>
      rw [rrWord_single, rrWord_cons_cons y g G', rrWord_cons_cons (x + y) g G', zpow_add]
      simp only [mul_assoc]
  | cons z L1' ih =>
    rw [List.cons_append, List.cons_append,
      rrWord_cons z (L1' ++ [x]) (by simp), rrWord_cons z (L1' ++ (x + y) :: G) (by simp), ← ih]
    simp only [mul_assoc]

/-- The list form of the word agrees with the product of the powers interleaved with `φ`. -/
private lemma rrWord_eq_intersperse (L : List ℤ) :
    rrWord L = ((L.map fun z => robinsonChi ^ z).intersperse hausdorffPhi).prod := by
  induction L with
  | nil => simp [rrWord_nil]
  | cons x L ih =>
    cases L with
    | nil => simp [rrWord_single]
    | cons y L' =>
      rw [rrWord_cons_cons x y L', ih]
      simp [List.intersperse_cons_cons, mul_assoc]

/-- The word of a family `p : Fin k → ℤ` is the list word of the list of its values. -/
private lemma robinsonChiPhiWord_eq_rrWord {k : ℕ} (p : Fin k → ℤ) :
    robinsonChiPhiWord p = rrWord (List.ofFn p) := by
  unfold robinsonChiPhiWord
  rw [rrWord_eq_intersperse, List.map_ofFn]
  rfl

private lemma rr_phi_sq : hausdorffPhi ^ 2 = 1 := by
  apply Subtype.ext
  rw [sq]
  show hausdorffPhiMat * hausdorffPhiMat = (1 : Matrix (Fin 3) (Fin 3) ℝ)
  rw [Matrix.one_fin_three]
  simp [hausdorffPhiMat]

private lemma rr_phi_inv : hausdorffPhi⁻¹ = hausdorffPhi :=
  inv_eq_of_mul_eq_one_right (by rw [← sq]; exact rr_phi_sq)

/-- The rotation `φ_a` is the list word `χ^a φ χ^a`. -/
private lemma robinsonPhi_eq_rrWord (a : ℕ) : robinsonPhi a = rrWord [(a : ℤ), (a : ℤ)] := by
  rw [rrWord_cons_cons, rrWord_single]
  simp [robinsonPhi]

/-- The square of `χ^b φ χ^b` in list form. -/
private lemma rrWord_pow (b : ℤ) (n : ℕ) :
    rrWord [b, b] ^ (n + 1) = rrWord (b :: (List.replicate n (2 * b) ++ [b])) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ih]
    have h1 : b :: (List.replicate n (2 * b) ++ [b]) = (b :: List.replicate n (2 * b)) ++ [b] := by
      simp
    have h2 : b :: (List.replicate (n + 1) (2 * b) ++ [b]) =
        (b :: List.replicate n (2 * b)) ++ (b + b) :: [b] := by
      simp [List.replicate_succ', two_mul]
    rw [h1, h2, rrWord_merge]

/-- A power `φ_a^p` with `p ≠ 0` and `a ≥ 1` is a list word whose first and last exponents are both
`±a`, and whose exponents are all non-zero. -/
private lemma rr_factor (a : ℕ) (ha : 1 ≤ a) (p : ℤ) (hp : p ≠ 0) :
    ∃ (c : ℤ) (H : List ℤ), (c = (a : ℤ) ∨ c = -(a : ℤ)) ∧ (∀ z ∈ c :: (H ++ [c]), z ≠ 0) ∧
      robinsonPhi a ^ p = rrWord (c :: (H ++ [c])) := by
  rcases lt_or_gt_of_ne hp with h | h
  · obtain ⟨n, rfl⟩ : ∃ n : ℕ, p = -((n : ℤ) + 1) := ⟨(-p - 1).toNat, by omega⟩
    refine ⟨-(a : ℤ), List.replicate n (2 * -(a : ℤ)), Or.inr rfl, ?_, ?_⟩
    · intro z hz
      simp at hz
      omega
    · have hneg : -((n : ℤ) + 1) = -(((n + 1 : ℕ)) : ℤ) := by push_cast; ring
      have hinv : (rrWord [(a : ℤ), (a : ℤ)])⁻¹ = rrWord [-(a : ℤ), -(a : ℤ)] := by
        simp only [rrWord_cons_cons, rrWord_single, mul_inv_rev, rr_phi_inv, zpow_neg]
        simp only [mul_assoc]
      rw [robinsonPhi_eq_rrWord, hneg, zpow_neg, zpow_natCast, ← inv_pow, hinv, rrWord_pow]
  · obtain ⟨n, rfl⟩ : ∃ n : ℕ, p = (n : ℤ) + 1 := ⟨(p - 1).toNat, by omega⟩
    refine ⟨(a : ℤ), List.replicate n (2 * (a : ℤ)), Or.inl rfl, ?_, ?_⟩
    · intro z hz
      simp at hz
      omega
    · rw [show (n : ℤ) + 1 = ((n + 1 : ℕ) : ℤ) by push_cast; ring, zpow_natCast,
        robinsonPhi_eq_rrWord, rrWord_pow]

/-- Two adjacent junction exponents, each `±` a positive number, sum to a non-zero integer when the
absolute values differ. -/
private lemma rr_sum_ne (c c' a a' : ℤ) (hc : c = a ∨ c = -a) (hc' : c' = a' ∨ c' = -a')
    (ha : 0 < a) (ha' : 0 < a') (hne : a ≠ a') : c + c' ≠ 0 := by
  rcases hc with rfl | rfl <;> rcases hc' with rfl | rfl <;> omega

/-- The induction for the main statement: a product of `k + 1` factors is a list word whose first
exponent is `±i_0`, and whose exponents are all non-zero. -/
private lemma rr_main (k : ℕ) : ∀ (p : Fin (k + 1) → ℤ) (i : Fin (k + 1) → ℕ),
    (∀ l, p l ≠ 0) → (∀ l, 1 ≤ i l ∧ i l ≤ 4) →
    (∀ l l' : Fin (k + 1), l'.val = l.val + 1 → i l ≠ i l') →
    ∃ (c : ℤ) (M : List ℤ), (c = (i 0 : ℤ) ∨ c = -(i 0 : ℤ)) ∧ (∀ z ∈ c :: M, z ≠ 0) ∧
      (List.ofFn fun l => robinsonPhi (i l) ^ p l).prod = rrWord (c :: M) := by
  induction k with
  | zero =>
    intro p i hp hi _hadj
    obtain ⟨c, H, hc, hnz, heq⟩ := rr_factor (i 0) (hi 0).1 (p 0) (hp 0)
    refine ⟨c, H ++ [c], hc, hnz, ?_⟩
    rw [List.ofFn_succ, List.ofFn_zero, List.prod_cons, List.prod_nil, mul_one]
    exact heq
  | succ m ih =>
    intro p i hp hi hadj
    obtain ⟨c, H, hc, hnz, heq⟩ := rr_factor (i 0) (hi 0).1 (p 0) (hp 0)
    obtain ⟨c', M', hc', hnz', heq'⟩ :=
      ih (fun j => p j.succ) (fun j => i j.succ) (fun j => hp _) (fun j => hi _)
        (fun l l' hl => hadj l.succ l'.succ (by simp only [Fin.val_succ]; omega))
    have hne : (i 0 : ℤ) ≠ (i (Fin.succ 0) : ℤ) := by
      intro h
      exact hadj 0 (Fin.succ 0) (by simp) (by exact_mod_cast h)
    have hpos : (0 : ℤ) < (i 0 : ℤ) := by have := (hi 0).1; omega
    have hpos' : (0 : ℤ) < (i (Fin.succ 0) : ℤ) := by have := (hi (Fin.succ 0)).1; omega
    refine ⟨c, H ++ (c + c') :: M', hc, ?_, ?_⟩
    · intro z hz
      simp only [List.mem_cons, List.mem_append] at hz
      rcases hz with hzc | hzH | hzs | hzM
      · rw [hzc]
        exact hnz c (by simp)
      · exact hnz z (by simp [hzH])
      · rw [hzs]
        exact rr_sum_ne c c' _ _ hc hc' hpos hpos' hne
      · exact hnz' z (by simp [hzM])
    · rw [List.ofFn_succ, List.prod_cons, heq, heq']
      have hm := rrWord_merge (c :: H) c c' M'
      simpa only [List.cons_append] using hm

/-- Halbeisen 7.S.robinson_reduced_products. For every positive number `k` of factors, all exponents
`p l` non-zero integers, and all indices `i l` in `{1, 2, 3, 4}` with consecutive indices distinct, the
product `φ_{i_0}^{p_0} ⋯ φ_{i_{k-1}}^{p_{k-1}}` of Robinson's rotations is not the identity. -/
theorem robinson_reduced_product_ne_one (k : ℕ) (hk : 1 ≤ k) (p : Fin k → ℤ) (hp : ∀ l, p l ≠ 0)
    (i : Fin k → ℕ) (hi : ∀ l, 1 ≤ i l ∧ i l ≤ 4)
    (hadj : ∀ l l' : Fin k, l'.val = l.val + 1 → i l ≠ i l') :
    (List.ofFn fun l => robinsonPhi (i l) ^ p l).prod ≠ 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  obtain ⟨c, M, _, hnz, heq⟩ := rr_main m p i hp hi hadj
  rw [heq]
  have hchi := robinson_chi_word_ne_one (c :: M).length (by simp)
    (fun j => (c :: M).get j) (fun j => hnz _ (List.get_mem _ _))
  have key : rrWord (c :: M) = robinsonChiPhiWord (fun j : Fin (c :: M).length => (c :: M).get j) := by
    rw [robinsonChiPhiWord_eq_rrWord, List.ofFn_get]
  rw [key]
  exact hchi

end Halbeisen

end S_robinson_reduced_products

section S_robinson_two_balls

/-!
## Halbeisen 7.S.robinson_two_balls: the solid ball is equidecomposable with two balls

The item states that the solid unit ball `B₁` in three-dimensional space can be cut into five pieces that
rearrange into two disjoint congruent copies of the ball. The Lean statement uses the glossary's
`EquidecomposableWith` (equidecomposability with at most five pieces, the pieces indexed by `Fin 5`) and
`IsTwoDisjointCopies` (a set that is the union of two disjoint sets, each congruent to the ball). The ball is
`Metric.closedBall 0 1` in `R3`, as fixed by the glossary's conventions.

The statement is universal over the figure `D` of two disjoint copies: the book names the copies only through
its notation `B₁ ⊔ B₁`, and the claim is that every such figure is reached from the ball with five pieces. The
existence of some such figure is the weaker reading and follows from the universal form once a pair of disjoint
copies is exhibited.

The item has no deferred parts. No degenerate-case hypothesis is needed. No Cited, Related Result or Unproved
proposition is used.

### The proof

The proof keeps the shape of the book's argument (a free group of rotations acting on the ball, a labelling of
every orbit with four labels, a fifth piece consisting of one point with a free orbit, and the centre handled
by moving that point to the origin), but it organises the labelling of the orbits with fixed points
differently. The book uses all four rotations `φ_1, …, φ_4` and labels the points on rotation axes by a cycle
argument with two classes of labels; here only `σ = φ_1` and `τ = φ_2` are used, and every orbit is treated
by one uniform rule.

1. *A free group.* The homomorphism from the free group on two letters to `SO(3)` sending the letters to
   `φ_1` and `φ_2` is injective. A non-trivial reduced word splits into maximal blocks of equal letters, and
   its image is a product of non-zero powers of `φ_1` and `φ_2` with alternating indices, which is not the
   identity by the earlier result `robinson_reduced_product_ne_one`.
2. *Cyclic stabilizers.* Two rotations fixing the same non-zero vector commute (they act on the plane
   orthogonal to it as rotations of that plane; the computation uses that rotations preserve the dot and
   cross products). So the stabilizer of a non-zero point is a commutative subgroup of a free group, hence
   cyclic (it lies in the centralizer of any of its non-trivial elements, which Mathlib shows is cyclic).
3. *A point with free orbit.* Fixed points of a non-trivial rotation lie in a proper subspace, which meets
   the curve `t ↦ (1, t, t²)` in at most two points. The group is countable, so some point of that curve,
   scaled into the unit sphere, is fixed by no non-trivial element. This point `P` is the fifth piece.
4. *Labelling the orbits.* On `X = B₁ \ {0}` it suffices to find sets `N`, `M` with `N ∪ M = X`,
   `N ∩ M = {P}`, no positive power of `σ` mapping a point of `N` into `N`, and no positive power of `τ`
   mapping a point of `M` into `M`. Indeed, the points `σⁿ y` with `n ≥ 1`, `y ∈ N` form a set `A₁`, the
   rest of `X \ N` a set `B₁`, and `X = A₁ ∪ σ B₁` disjointly; in the same way `M` and `τ` split `X \ M`
   into `A₂`, `B₂` with `X = A₂ ∪ τ B₂`. To build `N` and `M`, each orbit gets a base
   point whose stabilizer is generated by an element `h` that is either trivial or a cyclically reduced
   word (the orbit of `P` gets `P`). Every point of the orbit is `g` applied to the base point for exactly
   one *representative* `g`: a reduced word that neither ends with the word of `h` nor ends with the
   inverse of the first letter of `h`. A point goes into `N` when its representative begins with `τ^{±1}`,
   or is empty while `h` does not begin with `σ^{±1}`; every other point, and `P`, goes into `M`. The two
   required properties come from a direct computation of the representative of `σⁿ g` and `τⁿ g`.
5. *The pieces.* The five pieces are `A₁ ∪ {0}`, `B₁`, `A₂`, `B₂` and `{P}`. The ball is
   `(A₁ ∪ {0}) ∪ σ B₁`, and also `A₂ ∪ τ B₂ ∪ (P moved to the origin)`, each union disjoint. Composing with
   the rigid motions that carry the ball onto the two copies in `D` gives the five pieces of `D`.
-/

namespace Halbeisen

open FreeGroup



/-! ### Words in the free group on two letters

The letter `true` stands for `σ = φ_1` and `false` for `τ = φ_2`. -/

/-- The free group on the two letters. -/
private abbrev rb_FG : Type := FreeGroup Bool

/-- The reduced word of `g` begins with the letter `b` or its inverse. -/
private def rb_StartsW (b : Bool) (g : rb_FG) : Prop := ∃ s, (toWord g).head? = some (b, s)

/-- `g` is a representative of its class modulo the powers of `h`: its reduced word neither ends with
the word of `h` nor ends with the inverse of the first letter of `h` (no condition when `h = 1`). -/
private def rb_IsRep (h g : rb_FG) : Prop :=
  h ≠ 1 → (¬ (toWord h <:+ toWord g) ∧ ∀ c ∈ (toWord h).head?, (toWord g).getLast? ≠ some (c.1, !c.2))

/-- `h` is trivial or its reduced word is cyclically reduced. -/
private def rb_GoodGen (h : rb_FG) : Prop := h = 1 ∨ IsCyclicallyReduced (toWord h)

/-- The rule putting the point with representative `g` into `N`. -/
private def rb_NLab (h g : rb_FG) : Prop := rb_StartsW false g ∨ (g = 1 ∧ ¬ rb_StartsW true h)

private lemma rb_isReduced_append {L₁ L₂ : List (Bool × Bool)} (h₁ : IsReduced L₁) (h₂ : IsReduced L₂)
    (h : ∀ x ∈ L₁.getLast?, ∀ y ∈ L₂.head?, x.1 = y.1 → x.2 = y.2) : IsReduced (L₁ ++ L₂) :=
  List.isChain_append.2 ⟨h₁, h₂, h⟩

private lemma rb_isReduced_replicate (n : ℕ) (a : Bool × Bool) : IsReduced (List.replicate n a) :=
  List.isChain_replicate_of_rel _ (fun _ => rfl)

private lemma rb_toWord_pow_mul (b : Bool) (n : ℕ) (g : rb_FG) (hg : ¬ rb_StartsW b g) :
    toWord (of b ^ n * g) = List.replicate n (b, true) ++ toWord g := by
  rw [toWord_mul, toWord_of_pow]
  apply IsReduced.reduce_eq
  apply rb_isReduced_append (rb_isReduced_replicate _ _) isReduced_toWord
  intro x hx y hy hxy
  rw [List.getLast?_replicate] at hx
  split_ifs at hx with hn
  · simp at hx
  · simp only [Option.mem_def, Option.some.injEq] at hx
    subst hx
    rw [Option.mem_def] at hy
    exact absurd ⟨y.2, by rw [hy]; exact congrArg some (Prod.ext hxy.symm rfl)⟩ hg

private lemma rb_suffix_append_split {l A L : List (Bool × Bool)} (h : l <:+ A ++ L) (h' : ¬ l <:+ L) :
    ∃ A', A' <:+ A ∧ A' ≠ [] ∧ l = A' ++ L := by
  obtain ⟨t, ht⟩ := h
  rcases List.append_eq_append_iff.1 ht with ⟨a', hA, hl⟩ | ⟨c', ht', hL⟩
  · refine ⟨a', ⟨t, hA.symm⟩, ?_, hl⟩
    rintro rfl
    exact h' (by simp [hl])
  · exact absurd ⟨c', hL.symm⟩ h'

private lemma rb_suffix_replicate {A' : List (Bool × Bool)} {n : ℕ} {a : Bool × Bool}
    (h : A' <:+ List.replicate n a) : A' = List.replicate A'.length a ∧ A'.length ≤ n := by
  refine ⟨List.eq_replicate_iff.2 ⟨rfl, fun x hx => ?_⟩, ?_⟩
  · exact List.eq_of_mem_replicate (h.subset hx)
  · simpa using h.length_le

private lemma rb_startsW_one (b : Bool) : ¬ rb_StartsW b 1 := by
  rintro ⟨s, hs⟩; simp at hs

private lemma rb_startsW_pow (b : Bool) (n : ℕ) (hn : 1 ≤ n) (g : rb_FG) (hg : ¬ rb_StartsW b g) :
    rb_StartsW b (of b ^ n * g) := by
  refine ⟨true, ?_⟩
  rw [rb_toWord_pow_mul b n g hg]
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  simp [List.replicate_succ]

private lemma rb_startsW_unique {b b' : Bool} {g : rb_FG} (h : rb_StartsW b g) (h' : rb_StartsW b' g) : b = b' := by
  obtain ⟨s, hs⟩ := h
  obtain ⟨s', hs'⟩ := h'
  rw [hs] at hs'
  simp only [Option.some.injEq, Prod.mk.injEq] at hs'
  exact hs'.1

private lemma rb_ne_one_of_startsW {b : Bool} {g : rb_FG} (h : rb_StartsW b g) : g ≠ 1 := by
  rintro rfl; exact rb_startsW_one b h

private lemma rb_startsW_of_ne_one {g : rb_FG} (hg : g ≠ 1) : rb_StartsW true g ∨ rb_StartsW false g := by
  have : toWord g ≠ [] := by rwa [Ne, toWord_eq_nil_iff]
  obtain ⟨x, l, hxl⟩ := List.exists_cons_of_ne_nil this
  rcases x with ⟨b, s⟩
  cases b
  · exact Or.inr ⟨s, by simp [hxl]⟩
  · exact Or.inl ⟨s, by simp [hxl]⟩

private lemma rb_isRep_one (h : rb_FG) : rb_IsRep h 1 := by
  intro hh
  refine ⟨?_, ?_⟩
  · intro hs
    have := hs.length_le
    simp only [toWord_one, List.length_nil, Nat.le_zero, List.length_eq_zero_iff,
      toWord_eq_nil_iff] at this
    exact hh this
  · intro c _
    simp

/-- The power `b^m`, for `m ≥ 0`, is a representative when `h` starts with `(b, true)` and
contains a letter of the other generator. -/
private lemma rb_isRep_pow (b : Bool) (m : ℕ) (h : rb_FG) (hb : (toWord h).head? = some (b, true))
    (hx : ∃ y ∈ toWord h, y.1 ≠ b) : rb_IsRep h (of b ^ m) := by
  intro _
  rw [toWord_of_pow]
  refine ⟨?_, ?_⟩
  · intro hs
    obtain ⟨y, hy, hyb⟩ := hx
    have := List.eq_of_mem_replicate (hs.subset hy)
    rw [this] at hyb
    exact hyb rfl
  · intro c hc
    rw [hb] at hc
    simp only [Option.mem_def, Option.some.injEq] at hc
    subst hc
    rw [List.getLast?_replicate]
    split_ifs <;> simp

/-- The core computation: multiplying a representative `g` not starting with `b` on the left by
`b^n` gives a representative, unless the word of `h` is `b^j g`. -/
private lemma rb_core (b : Bool) (h g : rb_FG) (hg : rb_IsRep h g) (hgb : ¬ rb_StartsW b g)
    (h1 : g = 1 → h ≠ 1 → ¬ rb_StartsW b h) (n : ℕ) :
    rb_IsRep h (of b ^ n * g) ∨
      (h ≠ 1 ∧ g ≠ 1 ∧ rb_StartsW b h ∧ ∃ j, 1 ≤ j ∧ j ≤ n ∧ h = of b ^ j * g ∧
        rb_IsRep h (of b ^ (n - j))) := by
  by_cases hrep : rb_IsRep h (of b ^ n * g)
  · exact Or.inl hrep
  right
  have hh : h ≠ 1 := fun hh => hrep (fun hh' => absurd hh hh')
  have hrep' : ¬ (¬ (toWord h <:+ toWord (of b ^ n * g)) ∧
      ∀ c ∈ (toWord h).head?, (toWord (of b ^ n * g)).getLast? ≠ some (c.1, !c.2)) :=
    fun H => hrep (fun _ => H)
  obtain ⟨hg1, hg2⟩ := hg hh
  rw [rb_toWord_pow_mul b n g hgb] at hrep'
  -- the last letter condition holds
  have hlast : ∀ c ∈ (toWord h).head?,
      (List.replicate n (b, true) ++ toWord g).getLast? ≠ some (c.1, !c.2) := by
    intro c hc
    by_cases hg0 : g = 1
    · subst hg0
      simp only [toWord_one, List.append_nil, List.getLast?_replicate]
      split_ifs
      · simp
      · simp only [ne_eq, Option.some.injEq, Prod.mk.injEq, not_and]
        intro hcb
        exact absurd ⟨c.2, by rw [Option.mem_def] at hc; rw [hc, hcb]⟩ (h1 rfl hh)
    · have hne : toWord g ≠ [] := by rwa [Ne, toWord_eq_nil_iff]
      rw [List.getLast?_append_of_ne_nil _ hne]
      exact hg2 c hc
  have hsuf : toWord h <:+ List.replicate n (b, true) ++ toWord g := by
    by_contra hs
    exact hrep' ⟨hs, hlast⟩
  obtain ⟨A', hA', hA'ne, hhA⟩ := rb_suffix_append_split hsuf hg1
  obtain ⟨hA'eq, hA'len⟩ := rb_suffix_replicate hA'
  set j := A'.length with hj
  have hj1 : 1 ≤ j := by
    rcases Nat.eq_zero_or_pos j with h0 | h0
    · exact absurd (List.length_eq_zero_iff.1 h0) hA'ne
    · exact h0
  have hhw : toWord h = List.replicate j (b, true) ++ toWord g := by rw [hhA, ← hA'eq]
  have hheq : h = of b ^ j * g := by
    rw [← toWord_inj, hhw, rb_toWord_pow_mul b j g hgb]
  have hstart : rb_StartsW b h := by rw [hheq]; exact rb_startsW_pow b j hj1 g hgb
  have hg0 : g ≠ 1 := fun hg0 => h1 hg0 hh hstart
  refine ⟨hh, hg0, hstart, j, hj1, hA'len, hheq, ?_⟩
  apply rb_isRep_pow
  · rw [hhw]
    obtain ⟨k, hk⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
    rw [hk]; simp [List.replicate_succ]
  · have hne : toWord g ≠ [] := by rwa [Ne, toWord_eq_nil_iff]
    obtain ⟨x, l, hxl⟩ := List.exists_cons_of_ne_nil hne
    refine ⟨x, by rw [hhw, hxl]; simp, ?_⟩
    intro hxb
    exact hgb ⟨x.2, by rw [hxl, ← hxb]; simp⟩


private lemma rb_not_startsW_pow (b c : Bool) (m : ℕ) (h : rb_StartsW c (of b ^ m)) : c = b := by
  obtain ⟨s, hs⟩ := h
  rw [toWord_of_pow] at hs
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := by
    rcases m with _ | k
    · simp at hs
    · exact ⟨k, rfl⟩
  simp [List.replicate_succ] at hs
  exact hs.1.symm

private lemma rb_step_sigma (h g : rb_FG) (hg : rb_IsRep h g) (hN : rb_NLab h g) (n : ℕ) (hn : 1 ≤ n) :
    ∃ g' : rb_FG, ∃ z : ℤ, of true ^ n * g = g' * h ^ z ∧ rb_IsRep h g' ∧ ¬ rb_NLab h g' ∧
      (h = 1 → g' ≠ 1) := by
  have hgb : ¬ rb_StartsW true g := by
    rcases hN with hN | ⟨rfl, _⟩
    · intro h'; exact absurd (rb_startsW_unique h' hN) (by decide)
    · exact rb_startsW_one true
  have h1 : g = 1 → h ≠ 1 → ¬ rb_StartsW true h := by
    rcases hN with hN | ⟨_, hN⟩
    · intro hg1; exact absurd hg1 (rb_ne_one_of_startsW hN)
    · exact fun _ _ => hN
  rcases rb_core true h g hg hgb h1 n with hrep | ⟨hh, _, hst, j, hj1, hjn, hheq, hrep⟩
  · have hs := rb_startsW_pow true n hn g hgb
    refine ⟨of true ^ n * g, 0, by simp, hrep, ?_, fun _ => rb_ne_one_of_startsW hs⟩
    rintro (h' | ⟨h', _⟩)
    · exact absurd (rb_startsW_unique hs h') (by decide)
    · exact rb_ne_one_of_startsW hs h'
  · refine ⟨of true ^ (n - j), 1, ?_, hrep, ?_, fun h' => absurd h' hh⟩
    · rw [hheq, zpow_one, ← mul_assoc, ← pow_add, Nat.sub_add_cancel hjn]
    · rintro (h' | ⟨_, h'⟩)
      · exact absurd (rb_not_startsW_pow _ _ _ h') (by decide)
      · exact h' hst

private lemma rb_step_tau (h g : rb_FG) (hg : rb_IsRep h g) (hN : ¬ rb_NLab h g) (n : ℕ) (hn : 1 ≤ n) :
    ∃ g' : rb_FG, ∃ z : ℤ, of false ^ n * g = g' * h ^ z ∧ rb_IsRep h g' ∧ rb_NLab h g' ∧
      (h = 1 → g' ≠ 1) := by
  have hgb : ¬ rb_StartsW false g := fun h' => hN (Or.inl h')
  have h1 : g = 1 → h ≠ 1 → ¬ rb_StartsW false h := by
    intro hg1 _ hst
    apply hN
    refine Or.inr ⟨hg1, fun h' => absurd (rb_startsW_unique h' hst) (by decide)⟩
  rcases rb_core false h g hg hgb h1 n with hrep | ⟨hh, _, hst, j, hj1, hjn, hheq, hrep⟩
  · have hs := rb_startsW_pow false n hn g hgb
    exact ⟨of false ^ n * g, 0, by simp, hrep, Or.inl hs, fun _ => rb_ne_one_of_startsW hs⟩
  · refine ⟨of false ^ (n - j), 1, ?_, hrep, ?_, fun h' => absurd h' hh⟩
    · rw [hheq, zpow_one, ← mul_assoc, ← pow_add, Nat.sub_add_cancel hjn]
    · rcases Nat.eq_zero_or_pos (n - j) with h0 | h0
      · right
        refine ⟨by rw [h0, pow_zero], fun h' => absurd (rb_startsW_unique h' hst) (by decide)⟩
      · left
        have := rb_startsW_pow false (n - j) h0 1 (rb_startsW_one false)
        rwa [mul_one] at this

private lemma rb_reduce_append_cancel :
    ∀ (n : ℕ) (A B : List (Bool × Bool)), A.length = n → IsReduced A → IsReduced B →
      ∃ k, k ≤ A.length ∧ k ≤ B.length ∧ reduce (A ++ B) = A.take (A.length - k) ++ B.drop k := by
  intro n
  induction n with
  | zero =>
    intro A B hA _ hB
    rw [List.length_eq_zero_iff] at hA
    subst hA
    exact ⟨0, le_rfl, Nat.zero_le _, by simp [hB.reduce_eq]⟩
  | succ n ih =>
    intro A B hA hAr hBr
    rcases B with _ | ⟨b, B'⟩
    · exact ⟨0, Nat.zero_le _, le_rfl, by simp [hAr.reduce_eq]⟩
    obtain ⟨A', a, rfl⟩ : ∃ A' a, A = A' ++ [a] := by
      have : A ≠ [] := by rintro rfl; simp at hA
      exact ⟨A.dropLast, A.getLast this, (List.dropLast_append_getLast this).symm⟩
    have hA' : A'.length = n := by simpa using hA
    have hA'r : IsReduced A' := hAr.infix List.infix_append_left
    have hB'r : IsReduced B' := hBr.infix (List.infix_cons (List.infix_refl B'))
    by_cases hc : a.1 = b.1 ∧ a.2 ≠ b.2
    · obtain ⟨k, hk1, hk2, hk⟩ := ih A' B' hA' hA'r hB'r
      refine ⟨k + 1, by simp; omega, by simp; omega, ?_⟩
      have hb : b = (a.1, !a.2) := by
        rcases a with ⟨a1, a2⟩; rcases b with ⟨b1, b2⟩
        simp only at hc ⊢
        obtain ⟨rfl, h2⟩ := hc
        cases a2 <;> cases b2 <;> simp_all
      have hstep : Red.Step (A' ++ (a.1, a.2) :: (a.1, !a.2) :: B') (A' ++ B') := Red.Step.not
      have : reduce (A' ++ [a] ++ b :: B') = reduce (A' ++ B') := by
        rw [← reduce.Step.eq hstep, hb]; simp
      rw [this, hk]
      simp only [List.length_append, List.length_singleton, List.drop_succ_cons]
      congr 1
      rw [List.take_append_of_le_length (by omega)]
      congr 1
      omega
    · refine ⟨0, Nat.zero_le _, Nat.zero_le _, ?_⟩
      simp only [Nat.sub_zero, List.take_length, List.drop_zero]
      apply IsReduced.reduce_eq
      apply rb_isReduced_append hAr hBr
      intro x hx y hy hxy
      simp only [List.getLast?_append, List.getLast?_singleton, Option.some_or,
        Option.mem_def, Option.some.injEq] at hx
      simp only [List.head?_cons, Option.mem_def, Option.some.injEq] at hy
      subst hx hy
      by_contra h2
      exact hc ⟨hxy, h2⟩

private lemma rb_boundary_of_isReduced {L₁ L₂ : List (Bool × Bool)} (h : IsReduced (L₁ ++ L₂)) :
    ∀ x ∈ L₁.getLast?, ∀ y ∈ L₂.head?, x.1 = y.1 → x.2 = y.2 :=
  (List.isChain_append.1 h).2.2

private lemma rb_toWord_mul_pow (h g : rb_FG) (hcr : IsCyclicallyReduced (toWord h))
    (hg2 : ∀ c ∈ (toWord h).head?, (toWord g).getLast? ≠ some (c.1, !c.2)) (m : ℕ) (hm : m ≠ 0) :
    toWord (g * h ^ m) = toWord g ++ (List.replicate m (toWord h)).flatten := by
  rw [toWord_mul, toWord_pow, (hcr.flatten_replicate m).isReduced.reduce_eq]
  apply IsReduced.reduce_eq
  have := IsReduced.append_flatten_replicate_append (L₁ := toWord g) (L₃ := []) hcr ?_ hm
  · simpa using this
  rw [List.append_nil]
  apply rb_isReduced_append isReduced_toWord isReduced_toWord
  intro x hx y hy hxy
  by_contra h2
  apply hg2 y hy
  rw [Option.mem_def] at hx
  rw [hx]
  congr 1
  rcases x with ⟨x1, x2⟩; rcases y with ⟨y1, y2⟩
  simp only at hxy h2 ⊢
  subst hxy
  cases x2 <;> cases y2 <;> simp_all

private lemma rb_rep_unique (h g₁ g₂ : rb_FG) (hgen : rb_GoodGen h) (h₁ : rb_IsRep h g₁) (h₂ : rb_IsRep h g₂)
    (z : ℤ) (hz : g₁ = g₂ * h ^ z) : g₁ = g₂ := by
  rcases hgen with rfl | hcr
  · simpa using hz
  by_cases hh : h = 1
  · subst hh; simpa using hz
  have key : ∀ (a b : rb_FG), rb_IsRep h a → rb_IsRep h b → ∀ m : ℕ, m ≠ 0 → a ≠ b * h ^ m := by
    intro a b ha hb m hm hab
    apply (ha hh).1
    rw [hab, rb_toWord_mul_pow h b hcr (hb hh).2 m hm]
    obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
    rw [List.replicate_succ', List.flatten_concat, ← List.append_assoc]
    exact List.suffix_append _ _
  rcases lt_trichotomy z 0 with hz0 | rfl | hz0
  · exfalso
    obtain ⟨m, hm⟩ : ∃ m : ℕ, z = -(m : ℤ) := ⟨z.natAbs, by omega⟩
    apply key g₂ g₁ h₂ h₁ m (by omega)
    rw [hz, hm, mul_assoc, ← zpow_natCast, ← zpow_add]; simp
  · simpa using hz
  · exfalso
    obtain ⟨m, hm⟩ : ∃ m : ℕ, z = (m : ℤ) := ⟨z.natAbs, by omega⟩
    apply key g₁ g₂ h₁ h₂ m (by omega)
    rw [hz, hm, zpow_natCast]

private lemma rb_rep_exists (h g : rb_FG) (hgen : rb_GoodGen h) : ∃ z : ℤ, rb_IsRep h (g * h ^ z) := by
  by_cases hh : h = 1
  · exact ⟨0, fun h' => absurd hh h'⟩
  have hcr : IsCyclicallyReduced (toWord h) := hgen.resolve_left hh
  have hex : ∃ k, ∃ z : ℤ, (toWord (g * h ^ z)).length = k := ⟨_, 0, rfl⟩
  classical
  obtain ⟨z0, hz0⟩ := Nat.find_spec hex
  have hmin : ∀ z : ℤ, Nat.find hex ≤ (toWord (g * h ^ z)).length :=
    fun z => Nat.find_min' hex ⟨z, rfl⟩
  set m := g * h ^ z0 with hm
  have hHne : toWord h ≠ [] := by rwa [Ne, toWord_eq_nil_iff]
  -- no representative of the class is shorter than `m`, so `m` does not end with the word of `h`
  have hsuf : ∀ z : ℤ, (toWord (g * h ^ z)).length = Nat.find hex →
      ¬ toWord h <:+ toWord (g * h ^ z) := by
    intro z hzl ⟨V, hV⟩
    have hVr : IsReduced V := isReduced_toWord.infix (by rw [← hV]; exact List.infix_append_left)
    have hmk : mk V = g * h ^ (z - 1) := by
      have : mk (V ++ toWord h) = g * h ^ z := by rw [hV, mk_toWord]
      rw [← mul_mk, mk_toWord] at this
      rw [zpow_sub_one, ← mul_assoc, ← this, mul_inv_cancel_right]
    have := hmin (z - 1)
    rw [← hmk, toWord_mk, hVr.reduce_eq] at this
    have hl := congrArg List.length hV
    rw [List.length_append] at hl
    have : 0 < (toWord h).length := List.length_pos_of_ne_nil hHne
    omega
  by_cases hlast : ∀ c ∈ (toWord h).head?, (toWord m).getLast? ≠ some (c.1, !c.2)
  · exact ⟨z0, fun _ => ⟨hsuf z0 hz0, hlast⟩⟩
  push Not at hlast
  obtain ⟨c, hc, hmc⟩ := hlast
  refine ⟨z0 + 1, fun _ => ?_⟩
  have hmh : g * h ^ (z0 + 1) = m * h := by rw [zpow_add_one, ← mul_assoc]
  rw [hmh]
  obtain ⟨k, hk1, hk2, hk⟩ := rb_reduce_append_cancel _ (toWord m) (toWord h) rfl isReduced_toWord
    isReduced_toWord
  have hw : toWord (m * h) = (toWord m).take ((toWord m).length - k) ++ (toWord h).drop k := by
    rw [toWord_mul, hk]
  rcases eq_or_lt_of_le hk2 with hk2 | hk2
  · exfalso
    have := hmin (z0 + 1)
    rw [hmh, hw, hk2, List.drop_length, List.append_nil, List.length_take] at this
    have : 0 < (toWord h).length := List.length_pos_of_ne_nil hHne
    have hz0' : (toWord m).length = Nat.find hex := hz0
    omega
  have hdrop : (toWord h).drop k ≠ [] := by simp; omega
  have hlastmh : (toWord (m * h)).getLast? = (toWord h).getLast? := by
    rw [hw, List.getLast?_append_of_ne_nil _ hdrop, List.getLast?_drop]
    simp; omega
  refine ⟨?_, ?_⟩
  · rintro ⟨V, hV⟩
    have hVH : IsReduced (V ++ toWord h) := by rw [hV]; exact isReduced_toWord
    have hmk : mk V = m := by
      have : mk (V ++ toWord h) = m * h := by rw [hV, mk_toWord]
      rw [← mul_mk, mk_toWord] at this
      exact mul_right_cancel this
    have hVr : IsReduced V := hVH.infix List.infix_append_left
    have hVm : V = toWord m := by rw [← hmk, toWord_mk, hVr.reduce_eq]
    have := rb_boundary_of_isReduced hVH (c.1, !c.2) (by rw [hVm]; exact hmc) c hc rfl
    cases c.2 <;> simp at this
  · intro c' hc'
    rw [hc] at hc'
    simp only [Option.mem_def, Option.some.injEq] at hc'
    subst hc'
    rw [hlastmh]
    intro hl
    have := hcr.2 (c.1, !c.2) hl c hc rfl
    cases c.2 <;> simp at this


section Orbits

open MulAction

variable {X : Type*} [MulAction rb_FG X]

/-! ### Orbits of an action of the free group -/

private lemma rb_exists_good_point (x : X) (h₀ : rb_FG) (hx : stabilizer rb_FG x = Subgroup.zpowers h₀) :
    ∃ k : rb_FG, ∃ h : rb_FG, rb_GoodGen h ∧ stabilizer rb_FG (k • x) = Subgroup.zpowers h := by
  classical
  set L := toWord h₀
  set c : rb_FG := FreeGroup.mk (reduceCyclically.conjugator L)
  set r : rb_FG := FreeGroup.mk (reduceCyclically L)
  have hcr : IsCyclicallyReduced (reduceCyclically L) :=
    reduceCyclically.isCyclicallyReduced isReduced_toWord
  have hr : toWord r = reduceCyclically L := by rw [toWord_mk, hcr.isReduced.reduce_eq]
  have hh₀ : h₀ = c * r * c⁻¹ := by
    have := congrArg mk (reduceCyclically.conj_conjugator_reduceCyclically L)
    rw [mk_toWord, ← mul_mk, ← mul_mk, ← inv_mk] at this
    exact this.symm
  refine ⟨c⁻¹, r, Or.inr (by rw [hr]; exact hcr), ?_⟩
  ext g
  rw [mem_stabilizer_iff, Subgroup.mem_zpowers_iff]
  constructor
  · intro hg
    have : c * g * c⁻¹ ∈ stabilizer rb_FG x := by
      rw [mem_stabilizer_iff, mul_smul, mul_smul, hg, ← mul_smul, mul_inv_cancel, one_smul]
    rw [hx, Subgroup.mem_zpowers_iff] at this
    obtain ⟨k, hk⟩ := this
    refine ⟨k, ?_⟩
    rw [hh₀] at hk
    rw [conj_zpow] at hk
    simpa using hk
  · rintro ⟨k, rfl⟩
    have : c * r ^ k * c⁻¹ ∈ stabilizer rb_FG x := by
      rw [hx, Subgroup.mem_zpowers_iff]
      refine ⟨k, ?_⟩
      rw [hh₀, conj_zpow]
    rw [mem_stabilizer_iff] at this
    rw [← mul_smul]
    calc (r ^ k * c⁻¹) • x = c⁻¹ • (c * r ^ k * c⁻¹) • x := by
          rw [← mul_smul]; group
      _ = c⁻¹ • x := by rw [this]

variable (P : X) (S : Set X)

/-- The chosen base point of an orbit: `P` on the orbit of `P`, otherwise a point whose stabilizer is
generated by a cyclically reduced word. -/
private noncomputable def rb_baseOf (O : Set X) : X :=
  open Classical in
  if P ∈ O then P else
    @Classical.epsilon X ⟨P⟩ (fun y => y ∈ O ∧ ∃ h : rb_FG, rb_GoodGen h ∧ stabilizer rb_FG y = Subgroup.zpowers h)

private noncomputable def rb_base (x : X) : X := rb_baseOf P (orbit rb_FG x)

private noncomputable def rb_genOf (y : X) : rb_FG :=
  Classical.epsilon (fun h : rb_FG => rb_GoodGen h ∧ stabilizer rb_FG y = Subgroup.zpowers h)

private noncomputable def rb_gen (x : X) : rb_FG := rb_genOf (rb_base P x)

private def rb_NRule (x : X) : Prop :=
  ∃ g : rb_FG, rb_IsRep (rb_gen P x) g ∧ g • rb_base P x = x ∧ rb_NLab (rb_gen P x) g

variable {P S}

variable (hcyc : ∀ x ∈ S, ∃ h : rb_FG, stabilizer rb_FG x = Subgroup.zpowers h)
  (hPS : P ∈ S) (hP : stabilizer rb_FG P = ⊥)

include hcyc hP in
private lemma rb_base_spec (x : X) (hx : x ∈ S) :
    rb_base P x ∈ orbit rb_FG x ∧ rb_GoodGen (rb_gen P x) ∧
      stabilizer rb_FG (rb_base P x) = Subgroup.zpowers (rb_gen P x) := by
  have hex : ∃ y, y ∈ orbit rb_FG x ∧ ∃ h : rb_FG, rb_GoodGen h ∧ stabilizer rb_FG y = Subgroup.zpowers h := by
    obtain ⟨h₀, hh₀⟩ := hcyc x hx
    obtain ⟨k, h, hg, hk⟩ := rb_exists_good_point x h₀ hh₀
    exact ⟨k • x, ⟨k, rfl⟩, h, hg, hk⟩
  have hb : rb_base P x ∈ orbit rb_FG x ∧ ∃ h : rb_FG, rb_GoodGen h ∧
      stabilizer rb_FG (rb_base P x) = Subgroup.zpowers h := by
    unfold rb_base rb_baseOf
    split_ifs with hPx
    · refine ⟨hPx, 1, Or.inl rfl, ?_⟩
      rw [hP, Subgroup.zpowers_one_eq_bot]
    · exact Classical.epsilon_spec hex
  have hg := Classical.epsilon_spec (p := fun h : rb_FG => rb_GoodGen h ∧
    stabilizer rb_FG (rb_base P x) = Subgroup.zpowers h) hb.2
  exact ⟨hb.1, hg⟩

private lemma rb_base_smul (g : rb_FG) (x : X) : rb_base P (g • x) = rb_base P x := by
  unfold rb_base; rw [orbit_smul]

private lemma rb_gen_smul (g : rb_FG) (x : X) : rb_gen P (g • x) = rb_gen P x := by
  unfold rb_gen; rw [rb_base_smul]

private lemma rb_base_P : rb_base P P = P := by
  unfold rb_base rb_baseOf; simp [mem_orbit_self]

include hcyc hP hPS in
private lemma rb_gen_P : rb_gen P P = 1 := by
  have := (rb_base_spec hcyc hP P hPS).2.2
  rw [rb_base_P, hP] at this
  exact (Subgroup.zpowers_eq_bot.1 this.symm)

include hcyc hP in
private lemma rb_rep_ex (x : X) (hx : x ∈ S) : ∃ g : rb_FG, rb_IsRep (rb_gen P x) g ∧ g • rb_base P x = x := by
  obtain ⟨⟨k, hk⟩, hgood, hstab⟩ := rb_base_spec hcyc hP x hx
  obtain ⟨z, hz⟩ := rb_rep_exists (rb_gen P x) k⁻¹ hgood
  refine ⟨k⁻¹ * rb_gen P x ^ z, hz, ?_⟩
  have : rb_gen P x ^ z ∈ stabilizer rb_FG (rb_base P x) := by
    rw [hstab]; exact Subgroup.zpow_mem_zpowers _ _
  rw [mem_stabilizer_iff] at this
  rw [mul_smul, this, ← hk, ← mul_smul, inv_mul_cancel, one_smul]

include hcyc hP in
private lemma rb_rep_uniq (x : X) (hx : x ∈ S) (g₁ g₂ : rb_FG) (h₁ : rb_IsRep (rb_gen P x) g₁)
    (h₂ : rb_IsRep (rb_gen P x) g₂) (he : g₁ • rb_base P x = g₂ • rb_base P x) : g₁ = g₂ := by
  obtain ⟨_, hgood, hstab⟩ := rb_base_spec hcyc hP x hx
  have : g₂⁻¹ * g₁ ∈ stabilizer rb_FG (rb_base P x) := by
    rw [mem_stabilizer_iff, mul_smul, he, ← mul_smul, inv_mul_cancel, one_smul]
  rw [hstab, Subgroup.mem_zpowers_iff] at this
  obtain ⟨z, hz⟩ := this
  exact rb_rep_unique _ g₁ g₂ hgood h₁ h₂ z (by rw [hz]; group)

include hcyc hP in
private lemma rb_sigma_step (y : X) (hy : y ∈ S) (hN : rb_NRule P y) (n : ℕ) (hn : 1 ≤ n) :
    ¬ rb_NRule P (of true ^ n • y) := by
  obtain ⟨g, hg, hgy, hNg⟩ := hN
  obtain ⟨g', z, heq, hrep, hNL, -⟩ := rb_step_sigma (rb_gen P y) g hg hNg n hn
  have hstab := (rb_base_spec hcyc hP y hy).2.2
  rintro ⟨g'', hg'', hg''y, hNL''⟩
  rw [rb_base_smul, rb_gen_smul] at *
  have hpt : of true ^ n • y = g' • rb_base P y := by
    have : rb_gen P y ^ z ∈ stabilizer rb_FG (rb_base P y) := by
      rw [hstab]; exact Subgroup.zpow_mem_zpowers _ _
    rw [mem_stabilizer_iff] at this
    conv_lhs => rw [← hgy]
    rw [← mul_smul, heq, mul_smul, this]
  have := rb_rep_uniq hcyc hP y hy g'' g' hg'' hrep (by rw [hg''y, hpt])
  subst this
  exact hNL hNL''

include hcyc hP hPS in
private lemma rb_tau_step (y : X) (hy : y ∈ S) (hN : ¬ rb_NRule P y ∨ y = P) (n : ℕ) (hn : 1 ≤ n) :
    rb_NRule P (of false ^ n • y) ∧ of false ^ n • y ≠ P := by
  have hstab := (rb_base_spec hcyc hP y hy).2.2
  rcases hN with hN | rfl
  · obtain ⟨g, hg, hgy⟩ := rb_rep_ex hcyc hP y hy
    have hNg : ¬ rb_NLab (rb_gen P y) g := fun h' => hN ⟨g, hg, hgy, h'⟩
    obtain ⟨g', z, heq, hrep, hNL, hne⟩ := rb_step_tau (rb_gen P y) g hg hNg n hn
    have hpt : of false ^ n • y = g' • rb_base P y := by
      have : rb_gen P y ^ z ∈ stabilizer rb_FG (rb_base P y) := by
        rw [hstab]; exact Subgroup.zpow_mem_zpowers _ _
      rw [mem_stabilizer_iff] at this
      conv_lhs => rw [← hgy]
      rw [← mul_smul, heq, mul_smul, this]
    refine ⟨⟨g', by rw [rb_gen_smul]; exact hrep, by rw [rb_base_smul, hpt], by rw [rb_gen_smul]; exact hNL⟩,
      ?_⟩
    intro hP'
    have hbase : rb_base P y = P := by rw [← rb_base_smul (of false ^ n), hP', rb_base_P]
    have hgen : rb_gen P y = 1 := by rw [← rb_gen_smul (of false ^ n), hP', rb_gen_P hcyc hPS hP]
    have := rb_rep_uniq hcyc hP y hy g' 1 hrep (rb_isRep_one _) (by rw [← hpt, hP', one_smul, hbase])
    exact hne hgen this
  · have hgP := rb_gen_P hcyc hPS hP
    have hs : rb_StartsW false (of false ^ n) := by
      have := rb_startsW_pow false n hn 1 (rb_startsW_one false); rwa [mul_one] at this
    refine ⟨⟨of false ^ n, ?_, by rw [rb_base_smul, rb_base_P], ?_⟩, ?_⟩
    · rw [rb_gen_smul, hgP]; intro h'; exact absurd rfl h'
    · exact Or.inl hs
    · intro h'
      have : of false ^ n ∈ stabilizer rb_FG y := h'
      rw [hP, Subgroup.mem_bot] at this
      exact rb_ne_one_of_startsW hs this

include hcyc hP hPS in
private lemma rb_NRule_P : rb_NRule P P := by
  refine ⟨1, rb_isRep_one _, by rw [one_smul, rb_base_P], Or.inr ⟨rfl, ?_⟩⟩
  rw [rb_gen_P hcyc hPS hP]; exact rb_startsW_one true

include hcyc hP hPS in
private theorem rb_comb_main : ∃ N M : Set X, N ⊆ S ∧ M ⊆ S ∧ N ∪ M = S ∧ N ∩ M = {P} ∧
    (∀ y ∈ N, ∀ n : ℕ, 1 ≤ n → of true ^ n • y ∉ N) ∧
    (∀ y ∈ M, ∀ n : ℕ, 1 ≤ n → of false ^ n • y ∉ M) := by
  refine ⟨{x | x ∈ S ∧ rb_NRule P x}, {x | x ∈ S ∧ (¬ rb_NRule P x ∨ x = P)}, fun x hx => hx.1,
    fun x hx => hx.1, ?_, ?_, ?_, ?_⟩
  · ext x
    simp only [Set.mem_union, Set.mem_ofPred_eq]
    constructor
    · rintro (h | h) <;> exact h.1
    · intro hx; by_cases h : rb_NRule P x
      · exact Or.inl ⟨hx, h⟩
      · exact Or.inr ⟨hx, Or.inl h⟩
  · ext x
    simp only [Set.mem_inter_iff, Set.mem_ofPred_eq, Set.mem_singleton_iff]
    constructor
    · rintro ⟨⟨_, h1⟩, _, h2 | h2⟩
      · exact absurd h1 h2
      · exact h2
    · rintro rfl
      exact ⟨⟨hPS, rb_NRule_P hcyc hPS hP⟩, hPS, Or.inr rfl⟩
  · rintro y ⟨hy, hN⟩ n hn ⟨_, h'⟩
    exact rb_sigma_step hcyc hP y hy hN n hn h'
  · rintro y ⟨hy, hM⟩ n hn ⟨_, h' | h'⟩
    · exact h' (rb_tau_step hcyc hPS hP y hy hM n hn).1
    · exact (rb_tau_step hcyc hPS hP y hy hM n hn).2 h'

end Orbits




/-! ### The free group of rotations -/

/-- The two generators: `true ↦ φ_1`, `false ↦ φ_2`. -/
private noncomputable def rb_rtGen (b : Bool) : SO3 := if b then robinsonPhi 1 else robinsonPhi 2

private noncomputable def rb_rtHom : FreeGroup Bool →* SO3 := FreeGroup.lift rb_rtGen

private def rb_rtIdx (b : Bool) : ℕ := if b then 1 else 2

private lemma rb_rtGen_eq (b : Bool) : rb_rtGen b = robinsonPhi (rb_rtIdx b) := by
  cases b <;> rfl

/-- The value of a syllable `(b, s, c)`: the generator `b` raised to `± c`. -/
private noncomputable def rb_sylVal (t : Bool × Bool × ℕ) : SO3 :=
  rb_rtGen t.1 ^ (if t.2.1 then (t.2.2 : ℤ) else -(t.2.2 : ℤ))

private def rb_sylExp (t : Bool × Bool × ℕ) : ℤ := if t.2.1 then (t.2.2 : ℤ) else -(t.2.2 : ℤ)

private lemma rb_syllables : ∀ (L : List (Bool × Bool)), IsReduced L → L ≠ [] →
    ∃ T : List (Bool × Bool × ℕ), T ≠ [] ∧ (∀ t ∈ T, 1 ≤ t.2.2) ∧
      T.IsChain (fun t t' => t.1 ≠ t'.1) ∧
      T.head?.map (fun t => (t.1, t.2.1)) = L.head? ∧
      rb_rtHom (FreeGroup.mk L) = (T.map rb_sylVal).prod
  | [], _, h => absurd rfl h
  | [a], _, _ => by
    refine ⟨[(a.1, a.2, 1)], by simp, by simp, by simp, by simp, ?_⟩
    rcases a with ⟨b, s⟩
    cases s <;> simp [rb_rtHom, rb_sylVal, FreeGroup.lift_mk]
  | a :: b :: L', hr, _ => by
    rw [isReduced_cons_cons] at hr
    obtain ⟨T, hTne, hT1, hTc, hTh, hTv⟩ := rb_syllables (b :: L') hr.2 (by simp)
    obtain ⟨t, T', rfl⟩ := List.exists_cons_of_ne_nil hTne
    simp only [List.head?_cons, Option.map_some, Option.some.injEq] at hTh
    have hval : rb_rtHom (FreeGroup.mk (a :: b :: L')) =
        rb_rtGen a.1 ^ (if a.2 then (1 : ℤ) else -1) * rb_rtHom (FreeGroup.mk (b :: L')) := by
      rcases a with ⟨a1, a2⟩
      cases a2 <;> simp [rb_rtHom, FreeGroup.lift_mk]
    by_cases hab : a.1 = b.1
    · have ha2 : a.2 = b.2 := hr.1 hab
      refine ⟨(t.1, t.2.1, t.2.2 + 1) :: T', by simp, ?_, ?_, ?_, ?_⟩
      · intro x hx
        simp only [List.mem_cons] at hx
        rcases hx with rfl | hx
        · simp
        · exact hT1 x (List.mem_cons_of_mem _ hx)
      · rcases T' with _ | ⟨t', T''⟩
        · simp
        · simp only [List.isChain_cons_cons] at hTc ⊢
          exact hTc
      · simp only [List.head?_cons, Option.map_some]
        rw [hTh]; exact congrArg some (Prod.ext hab.symm ha2.symm)
      · rw [hval, hTv]
        simp only [List.map_cons, List.prod_cons, rb_sylVal]
        have h1 : t.1 = a.1 := by rw [hab]; exact (congrArg Prod.fst hTh)
        have h2 : t.2.1 = a.2 := by rw [ha2]; exact (congrArg Prod.snd hTh)
        rw [h1, h2, ← mul_assoc, ← zpow_add]
        congr 2
        cases a.2
        · simp
        · simp; ring
    · refine ⟨(a.1, a.2, 1) :: t :: T', by simp, ?_, ?_, by simp, ?_⟩
      · intro x hx
        simp only [List.mem_cons] at hx
        rcases hx with rfl | hx
        · simp
        · exact hT1 x (List.mem_cons.2 hx)
      · rw [List.isChain_cons_cons]
        refine ⟨?_, hTc⟩
        have : t.1 = b.1 := congrArg Prod.fst hTh
        rw [this]; exact hab
      · rw [hval, hTv]
        simp only [List.map_cons, List.prod_cons, rb_sylVal]
        congr 1

private lemma rb_isChain_getElem {R : Bool × Bool × ℕ → Bool × Bool × ℕ → Prop} :
    ∀ (T : List (Bool × Bool × ℕ)), T.IsChain R → ∀ (n : ℕ) (h : n + 1 < T.length),
      R T[n] T[n + 1]
  | [], _, n, h => by simp at h
  | [_], _, n, h => by simp at h
  | a :: b :: T, hc, n, h => by
    rw [List.isChain_cons_cons] at hc
    rcases n with _ | n
    · simpa using hc.1
    · have := rb_isChain_getElem (b :: T) hc.2 n (by simp at h ⊢; omega)
      simp only [List.getElem_cons_succ]
      exact this

private lemma rb_rtHom_injective : Function.Injective rb_rtHom := by
  rw [injective_iff_map_eq_one]
  intro x hx
  by_contra hx1
  have hne : toWord x ≠ [] := by rwa [Ne, toWord_eq_nil_iff]
  obtain ⟨T, hTne, hT1, hTc, -, hTv⟩ := rb_syllables (toWord x) isReduced_toWord hne
  rw [mk_toWord] at hTv
  have hk : 1 ≤ T.length := List.length_pos_of_ne_nil hTne
  have := robinson_reduced_product_ne_one T.length hk (fun l => rb_sylExp T[l.val])
    (fun l => by
      have := hT1 T[l.val] (List.getElem_mem _)
      unfold rb_sylExp; split_ifs <;> omega)
    (fun l => rb_rtIdx T[l.val].1) (fun l => by unfold rb_rtIdx; split_ifs <;> simp)
    (fun l l' hll' => by
      have h1 := rb_isChain_getElem T hTc l.val (by omega)
      have h2 : T[l'.val] = T[l.val + 1] := by simp [hll']
      rw [h2]
      unfold rb_rtIdx
      intro h
      apply h1
      cases h3 : T[l.val].1 <;> cases h4 : T[l.val + 1].1 <;> simp_all)
  apply this
  rw [← hx, hTv]
  conv_rhs => rw [← List.ofFn_getElem (xs := T)]
  rw [List.map_ofFn]
  congr 1
  apply List.ofFn_inj.2
  funext l
  simp [rb_sylVal, rb_sylExp, rb_rtGen_eq]


section MatrixFacts

open Matrix

private lemma rb_so3_transpose_mul (g : SO3) :
    (g : Matrix (Fin 3) (Fin 3) ℝ)ᵀ * (g : Matrix (Fin 3) (Fin 3) ℝ) = 1 :=
  (Matrix.mem_orthogonalGroup_iff' (Fin 3) ℝ).1 (Matrix.mem_specialOrthogonalGroup_iff.1 g.2).1

private lemma rb_so3_det (g : SO3) : (g : Matrix (Fin 3) (Fin 3) ℝ).det = 1 :=
  (Matrix.mem_specialOrthogonalGroup_iff.1 g.2).2

private lemma rb_cross_mulVec_general (M : Matrix (Fin 3) (Fin 3) ℝ) (a b : Fin 3 → ℝ) :
    (M *ᵥ a) ⨯₃ (M *ᵥ b) = (adjugate M)ᵀ *ᵥ (a ⨯₃ b) := by
  ext i
  fin_cases i <;>
    simp [cross_apply, adjugate_fin_three, mulVec, dotProduct, Fin.sum_univ_three] <;> ring

private lemma rb_adjugate_so3 (g : SO3) :
    adjugate (g : Matrix (Fin 3) (Fin 3) ℝ) = (g : Matrix (Fin 3) (Fin 3) ℝ)ᵀ := by
  have h1 := mul_adjugate (g : Matrix (Fin 3) (Fin 3) ℝ)
  rw [rb_so3_det, one_smul] at h1
  calc adjugate (g : Matrix (Fin 3) (Fin 3) ℝ)
      = ((g : Matrix (Fin 3) (Fin 3) ℝ)ᵀ * g) * adjugate (g : Matrix (Fin 3) (Fin 3) ℝ) := by
        rw [rb_so3_transpose_mul, Matrix.one_mul]
    _ = (g : Matrix (Fin 3) (Fin 3) ℝ)ᵀ := by rw [Matrix.mul_assoc, h1, Matrix.mul_one]

private lemma rb_so3_mulVec_cross (g : SO3) (a b : Fin 3 → ℝ) :
    (g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ (a ⨯₃ b) =
      ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ a) ⨯₃ ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ b) := by
  rw [rb_cross_mulVec_general, rb_adjugate_so3, transpose_transpose]

private lemma rb_so3_dot (g : SO3) (a b : Fin 3 → ℝ) :
    ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ a) ⬝ᵥ ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ b) = a ⬝ᵥ b := by
  rw [dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, rb_so3_transpose_mul,
    Matrix.one_mulVec]

private lemma rb_gram_identity (u w z : Fin 3 → ℝ) :
    ((u ⬝ᵥ u) * (w ⬝ᵥ w) - (u ⬝ᵥ w) ^ 2) • z =
      ((u ⬝ᵥ z) * (w ⬝ᵥ w) - (w ⬝ᵥ z) * (u ⬝ᵥ w)) • u +
        ((w ⬝ᵥ z) * (u ⬝ᵥ u) - (u ⬝ᵥ z) * (u ⬝ᵥ w)) • w + ((u ⨯₃ w) ⬝ᵥ z) • (u ⨯₃ w) := by
  ext i
  fin_cases i <;> simp [dotProduct, Fin.sum_univ_three, cross_apply] <;> ring

private lemma rb_exists_perp (u : Fin 3 → ℝ) (hu : u ≠ 0) : ∃ w : Fin 3 → ℝ, w ≠ 0 ∧ u ⬝ᵥ w = 0 := by
  by_cases h1 : u ⨯₃ ![1, 0, 0] = 0
  · by_cases h2 : u ⨯₃ ![0, 1, 0] = 0
    · exfalso
      apply hu
      have e1 := congrFun h1 1
      have e2 := congrFun h1 2
      have e3 := congrFun h2 0
      have e4 := congrFun h2 2
      simp [cross_apply] at e1 e2 e3 e4
      ext i; fin_cases i <;> simp_all
    · exact ⟨_, h2, dot_self_cross _ _⟩
  · exact ⟨_, h1, dot_self_cross _ _⟩

private lemma rb_dot_self_ne_zero {v : Fin 3 → ℝ} (hv : v ≠ 0) : v ⬝ᵥ v ≠ 0 :=
  fun h => hv (dotProduct_self_eq_zero.1 h)

private lemma rb_so3_commute (A B : SO3) (u : Fin 3 → ℝ) (hu : u ≠ 0)
    (hA : (A : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ u = u) (hB : (B : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ u = u) :
    A * B = B * A := by
  obtain ⟨w, hw0, huw⟩ := rb_exists_perp u hu
  set s := u ⬝ᵥ u with hs
  set e := u ⨯₃ w with he
  set G := s * (w ⬝ᵥ w) with hG
  have hGne : G ≠ 0 := mul_ne_zero (rb_dot_self_ne_zero hu) (rb_dot_self_ne_zero hw0)
  have hue : u ⨯₃ e = -(s • w) := by
    rw [he, cross_cross_eq_smul_sub_smul', huw]; simp [hs]
  -- the action of a rotation fixing `u` on `w` and `e`
  have key : ∀ M : SO3, (M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ u = u → ∃ a b : ℝ,
      (M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ w = a • w + b • e ∧
        (M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ e = a • e - (b * s) • w := by
    intro M hM
    have hz : u ⬝ᵥ ((M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ w) = 0 := by
      conv_lhs => rw [← hM]
      rw [rb_so3_dot, huw]
    have h1 : G • ((M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ w) =
        ((w ⬝ᵥ ((M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ w)) * s) • w +
          (e ⬝ᵥ ((M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ w)) • e := by
      have := rb_gram_identity u w ((M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ w)
      rw [hz, huw] at this
      simpa [hG, hs] using this
    have h2 : (M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ w =
        (G⁻¹ * ((w ⬝ᵥ ((M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ w)) * s)) • w +
          (G⁻¹ * (e ⬝ᵥ ((M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ w))) • e := by
      calc (M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ w
          = G⁻¹ • (G • ((M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ w)) := (inv_smul_smul₀ hGne _).symm
        _ = _ := by rw [h1, smul_add, smul_smul, smul_smul]
    obtain ⟨a, b, h2⟩ : ∃ a b : ℝ, (M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ w = a • w + b • e :=
      ⟨_, _, h2⟩
    refine ⟨a, b, h2, ?_⟩
    have hMe : (M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ e =
        u ⨯₃ ((M : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ w) := by
      rw [he, rb_so3_mulVec_cross, hM]
    rw [hMe, h2, map_add, LinearMap.map_smul, LinearMap.map_smul, ← he, hue]
    module
  obtain ⟨aA, bA, hAw, hAe⟩ := key A hA
  obtain ⟨aB, bB, hBw, hBe⟩ := key B hB
  have cw : (A : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ ((B : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ w) =
      (B : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ ((A : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ w) := by
    conv_lhs => rw [hBw, mulVec_add, mulVec_smul, mulVec_smul, hAw, hAe]
    conv_rhs => rw [hAw, mulVec_add, mulVec_smul, mulVec_smul, hBw, hBe]
    module
  have ce : (A : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ ((B : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ e) =
      (B : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ ((A : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ e) := by
    conv_lhs => rw [hBe, mulVec_sub, mulVec_smul, mulVec_smul, hAw, hAe]
    conv_rhs => rw [hAe, mulVec_sub, mulVec_smul, mulVec_smul, hBw, hBe]
    module
  apply Subtype.ext
  apply Matrix.toLin'.injective
  apply LinearMap.ext
  intro z
  change ((A : Matrix (Fin 3) (Fin 3) ℝ) * (B : Matrix (Fin 3) (Fin 3) ℝ)) *ᵥ z =
    ((B : Matrix (Fin 3) (Fin 3) ℝ) * (A : Matrix (Fin 3) (Fin 3) ℝ)) *ᵥ z
  simp only [← Matrix.mulVec_mulVec]
  have hz : ∃ c₁ c₂ c₃ : ℝ, G • z = c₁ • u + c₂ • w + c₃ • e := by
    have := rb_gram_identity u w z
    rw [huw] at this
    exact ⟨_, _, _, by simpa [hG, hs] using this⟩
  obtain ⟨c₁, c₂, c₃, hz⟩ := hz
  apply smul_right_injective _ hGne
  simp only
  rw [← mulVec_smul, ← mulVec_smul, hz, ← mulVec_smul, ← mulVec_smul, hz]
  simp only [mulVec_add, mulVec_smul, hA, hB, cw, ce]


end MatrixFacts

private lemma rb_rtHom_one' : rb_rtHom 1 = 1 := map_one _

@[reducible] private noncomputable def rb_rtAct : MulAction (FreeGroup Bool) R3 where
  smul g x := rotate (rb_rtHom g) x
  one_smul x := by
    change rotate (rb_rtHom 1) x = x
    rw [_root_.map_one, rotate_one]
  mul_smul g h x := by
    change rotate (rb_rtHom (g * h)) x = rotate (rb_rtHom g) (rotate (rb_rtHom h) x)
    rw [_root_.map_mul, rotate_mul]

attribute [local instance] rb_rtAct

private lemma rb_rt_smul_def (g : FreeGroup Bool) (x : R3) : g • x = rotate (rb_rtHom g) x := rfl

private lemma rb_rotate_add' (g : SO3) (x y : R3) : rotate g (x + y) = rotate g x + rotate g y := by
  simp [rotate, Matrix.mulVec_add]

private lemma rb_rotate_smul' (g : SO3) (c : ℝ) (x : R3) : rotate g (c • x) = c • rotate g x := by
  simp [rotate, Matrix.mulVec_smul]

private lemma rb_rotate_zero' (g : SO3) : rotate g 0 = 0 := by
  simp [rotate]

private lemma rb_rotate_inv_rotate' (g : SO3) (x : R3) : rotate g⁻¹ (rotate g x) = x := by
  rw [← rotate_mul, inv_mul_cancel, rotate_one]

private lemma rb_rotate_rotate_inv' (g : SO3) (x : R3) : rotate g (rotate g⁻¹ x) = x := by
  rw [← rotate_mul, mul_inv_cancel, rotate_one]

private lemma rb_rotate_injective' (g : SO3) : Function.Injective (rotate g) := fun x y h => by
  rw [← rb_rotate_inv_rotate' g x, h, rb_rotate_inv_rotate']

open Matrix in
private lemma rb_rotate_norm' (g : SO3) (x : R3) : ‖rotate g x‖ = ‖x‖ := by
  have key : ∀ v : Fin 3 → ℝ,
      ∑ i, ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) i ^ 2 = ∑ i, v i ^ 2 := by
    intro v
    have e1 : ∑ i, ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) i ^ 2
        = ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) ⬝ᵥ ((g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ v) := by
      simp [dotProduct, sq]
    rw [e1, rb_so3_dot]
    simp [dotProduct, sq]
  rw [EuclideanSpace.norm_eq, EuclideanSpace.norm_eq]
  congr 1
  simpa [rotate, Real.norm_eq_abs, sq_abs] using key (WithLp.ofLp x)

open Matrix in
private lemma rb_stab_cyclic (x : R3) (hx : x ≠ 0) :
    ∃ h : FreeGroup Bool, MulAction.stabilizer (FreeGroup Bool) x = Subgroup.zpowers h := by
  set H := MulAction.stabilizer (FreeGroup Bool) x
  have hux : WithLp.ofLp x ≠ 0 := by
    intro h; apply hx; rw [← WithLp.toLp_ofLp (p := 2) x, h]; rfl
  have hfix : ∀ a ∈ H, ((rb_rtHom a : SO3) : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ WithLp.ofLp x =
      WithLp.ofLp x := by
    intro a ha
    have : rotate (rb_rtHom a) x = x := ha
    have := congrArg WithLp.ofLp this
    simpa [rotate] using this
  have hcomm : ∀ a ∈ H, ∀ b ∈ H, a * b = b * a := by
    intro a ha b hb
    apply rb_rtHom_injective
    rw [_root_.map_mul, _root_.map_mul]
    exact rb_so3_commute _ _ _ hux (hfix a ha) (hfix b hb)
  by_cases hbot : H = ⊥
  · exact ⟨1, by rw [hbot, Subgroup.zpowers_one_eq_bot]⟩
  obtain ⟨v, hv1⟩ := (Subgroup.ne_bot_iff_exists_ne_one.1 hbot)
  have hle : H ≤ Subgroup.centralizer {(v : FreeGroup Bool)} := by
    intro g hg
    rw [Subgroup.mem_centralizer_iff]
    intro m hm
    rw [Set.mem_singleton_iff] at hm
    subst hm
    exact hcomm _ v.2 g hg
  have hv1' : (v : FreeGroup Bool) ≠ 1 := fun h => hv1 (Subtype.ext h)
  have := IsFreeGroup.isCyclic_centralizer hv1'
  have := Subgroup.isCyclic_of_le hle
  obtain ⟨h, hh⟩ := (H.isCyclic_iff_exists_zpowers_eq).1 inferInstance
  exact ⟨h, hh.symm⟩


private lemma rb_rtHom_coe_ne_one (g : FreeGroup Bool) (hg : g ≠ 1) :
    ((rb_rtHom g : SO3) : Matrix (Fin 3) (Fin 3) ℝ) ≠ 1 := by
  intro h
  apply hg
  apply rb_rtHom_injective
  rw [_root_.map_one]
  exact Subtype.ext h

open Matrix in
private lemma rb_bad_finite (g : FreeGroup Bool) (hg : g ≠ 1) :
    {t : ℝ | rotate (rb_rtHom g) (WithLp.toLp 2 ![1, t, t ^ 2]) = WithLp.toLp 2 ![1, t, t ^ 2]}.Finite := by
  set N := ((rb_rtHom g : SO3) : Matrix (Fin 3) (Fin 3) ℝ) - 1 with hN
  obtain ⟨i, j, hij⟩ : ∃ i j, N i j ≠ 0 := by
    by_contra hc
    push Not at hc
    apply rb_rtHom_coe_ne_one g hg
    have : N = 0 := by ext i j; exact hc i j
    exact sub_eq_zero.1 this
  set p : Polynomial ℝ := Polynomial.C (N i 0) + Polynomial.C (N i 1) * Polynomial.X +
    Polynomial.C (N i 2) * Polynomial.X ^ 2 with hp
  have hc0 : p.coeff 0 = N i 0 := by simp [hp]
  have hc1 : p.coeff 1 = N i 1 := by simp [hp]
  have hc2 : p.coeff 2 = N i 2 := by simp [hp]
  have hp0 : p ≠ 0 := by
    intro h0
    rw [h0] at hc0 hc1 hc2
    simp only [Polynomial.coeff_zero] at hc0 hc1 hc2
    fin_cases j
    · exact hij hc0.symm
    · exact hij hc1.symm
    · exact hij hc2.symm
  apply (p.roots.toFinset.finite_toSet).subset
  intro t ht
  have ht' : rotate (rb_rtHom g) (WithLp.toLp 2 ![1, t, t ^ 2]) = WithLp.toLp 2 ![1, t, t ^ 2] := ht
  have h2 := congrArg (fun y : R3 => (WithLp.ofLp y) i) ht'
  simp only [rotate] at h2
  have h3 : (N *ᵥ ![1, t, t ^ 2]) i = 0 := by
    rw [hN, Matrix.sub_mulVec, Matrix.one_mulVec]
    simp only [Pi.sub_apply]
    simpa using sub_eq_zero.2 h2
  simp only [Finset.mem_coe, Multiset.mem_toFinset]
  rw [Polynomial.mem_roots hp0, Polynomial.IsRoot, hp]
  simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X,
    Polynomial.eval_pow]
  simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three] at h3
  linarith

private lemma rb_exists_free_point : ∃ P : R3, P ∈ Metric.closedBall (0 : R3) 1 ∧ P ≠ 0 ∧
    MulAction.stabilizer (FreeGroup Bool) P = ⊥ := by
  set v : ℝ → R3 := fun t => WithLp.toLp 2 ![1, t, t ^ 2] with hv
  set bad : Set ℝ := ⋃ g : {g : FreeGroup Bool // g ≠ 1},
    {t : ℝ | rotate (rb_rtHom g.1) (v t) = v t} with hbad
  have hcount : bad.Countable :=
    Set.countable_iUnion fun g => (rb_bad_finite g.1 g.2).countable
  obtain ⟨t, ht⟩ : ∃ t, t ∉ bad := by
    by_contra hc
    push Not at hc
    exact Set.not_countable_univ (hcount.mono fun t _ => hc t)
  have hv0 : v t ≠ 0 := by
    intro h
    have := congrArg (fun y : R3 => (WithLp.ofLp y) 0) h
    simp [hv] at this
  have hn : ‖v t‖ ≠ 0 := norm_ne_zero_iff.2 hv0
  refine ⟨‖v t‖⁻¹ • v t, ?_, ?_, ?_⟩
  · rw [Metric.mem_closedBall, dist_zero_right, norm_smul, norm_inv, norm_norm,
      inv_mul_cancel₀ hn]
  · exact smul_ne_zero (inv_ne_zero hn) hv0
  · rw [Subgroup.eq_bot_iff_forall]
    intro g hg
    by_contra hg1
    have hfix : rotate (rb_rtHom g) (‖v t‖⁻¹ • v t) = ‖v t‖⁻¹ • v t := hg
    rw [rb_rotate_smul'] at hfix
    have := smul_right_injective R3 (inv_ne_zero hn) hfix
    exact ht (Set.mem_iUnion.2 ⟨⟨g, hg1⟩, this⟩)


/-! ### From the two families `N` and `M` to the pieces -/

section Pieces

variable {X : Type*} [MulAction rb_FG X]

/-- One half of the paradoxical decomposition. If no positive power of `a` maps a point of `T` into
`T`, the points `a^n y` (`n ≥ 1`, `y ∈ T`) and the remaining points of `S \ T` form two sets `A`, `B`
with `S = A ∪ aB`, disjointly. -/
private lemma rb_half (a : rb_FG) (S T : Set X) (hS : ∀ g : rb_FG, ∀ x ∈ S, g • x ∈ S)
    (hTS : T ⊆ S) (hT : ∀ y ∈ T, ∀ n : ℕ, 1 ≤ n → a ^ n • y ∉ T) :
    ∃ A B : Set X, A ∪ B = S \ T ∧ Disjoint A B ∧ A ∪ (fun x => a • x) '' B = S ∧
      Disjoint A ((fun x => a • x) '' B) := by
  set A : Set X := {z | ∃ n : ℕ, 1 ≤ n ∧ ∃ y ∈ T, z = a ^ n • y} with hA
  have hAsub : A ⊆ S \ T := by
    rintro z ⟨n, hn, y, hy, rfl⟩
    exact ⟨hS _ y (hTS hy), hT y hy n hn⟩
  refine ⟨A, (S \ T) \ A, ?_, ?_, ?_, ?_⟩
  · ext z
    constructor
    · rintro (hz | hz)
      · exact hAsub hz
      · exact hz.1
    · intro hz
      by_cases hzA : z ∈ A
      · exact Or.inl hzA
      · exact Or.inr ⟨hz, hzA⟩
  · exact Set.disjoint_left.2 fun z hz hz' => hz'.2 hz
  · ext z
    constructor
    · rintro (hz | ⟨x, hx, rfl⟩)
      · exact (hAsub hz).1
      · exact hS a x hx.1.1
    · intro hz
      by_cases hzA : z ∈ A
      · exact Or.inl hzA
      right
      refine ⟨a⁻¹ • z, ⟨⟨hS _ z hz, ?_⟩, ?_⟩, by simp⟩
      · intro hT'
        exact hzA ⟨1, le_rfl, a⁻¹ • z, hT', by simp⟩
      · rintro ⟨n, hn, y, hy, hyz⟩
        apply hzA
        refine ⟨n + 1, by omega, y, hy, ?_⟩
        rw [pow_succ', mul_smul, ← hyz, smul_inv_smul]
  · refine Set.disjoint_left.2 ?_
    rintro z ⟨n, hn, y, hy, rfl⟩ ⟨x, hx, hxz⟩
    simp only at hxz
    rcases Nat.lt_or_ge n 2 with hn2 | hn2
    · obtain rfl : n = 1 := by omega
      rw [pow_one] at hxz
      have : x = y := MulAction.injective a hxz
      subst this
      exact hx.1.2 hy
    · apply hx.2
      refine ⟨n - 1, by omega, y, hy, ?_⟩
      apply MulAction.injective a
      simp only
      rw [hxz, ← mul_smul, ← pow_succ']
      congr 2
      omega

end Pieces

/-! ### Rigid motions -/

/-- The rigid motion `x ↦ g x + v`. -/
private def rb_mot (g : SO3) (v : R3) : R3 → R3 := fun x => rotate g x + v

private lemma rb_mot_injective (g : SO3) (v : R3) : Function.Injective (rb_mot g v) := by
  intro x y h
  exact rb_rotate_injective' g (add_right_cancel h)

private lemma rb_cong_mot (g : SO3) (v : R3) (X : Set R3) : IsCongruent X (rb_mot g v '' X) := by
  refine ⟨g⁻¹, -(rotate g⁻¹ v), ?_⟩
  rw [Set.image_image]
  have : (fun x => rotate g⁻¹ (rb_mot g v x) + -rotate g⁻¹ v) = id := by
    funext x
    simp [rb_mot, rb_rotate_add', rb_rotate_inv_rotate']
  rw [this, Set.image_id]

private lemma rb_mot_mot (g g' : SO3) (v v' : R3) (X : Set R3) :
    rb_mot g v '' (rb_mot g' v' '' X) = rb_mot (g * g') (rotate g v' + v) '' X := by
  rw [Set.image_image]
  congr 1
  funext x
  simp only [rb_mot, rb_rotate_add', rotate_mul]
  abel

private lemma rb_pairwise5 {α : Type*} (X₀ X₁ X₂ X₃ X₄ : Set α) (h01 : Disjoint X₀ X₁)
    (h02 : Disjoint X₀ X₂) (h03 : Disjoint X₀ X₃) (h04 : Disjoint X₀ X₄) (h12 : Disjoint X₁ X₂)
    (h13 : Disjoint X₁ X₃) (h14 : Disjoint X₁ X₄) (h23 : Disjoint X₂ X₃) (h24 : Disjoint X₂ X₄)
    (h34 : Disjoint X₃ X₄) :
    Pairwise (fun i j => Disjoint ((![X₀, X₁, X₂, X₃, X₄] : Fin 5 → Set α) i)
      ((![X₀, X₁, X₂, X₃, X₄] : Fin 5 → Set α) j)) := by
  intro i j hij
  fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;> first | assumption | exact Disjoint.symm ‹_›

private lemma rb_iUnion5 {α : Type*} (X₀ X₁ X₂ X₃ X₄ : Set α) :
    (⋃ i, (![X₀, X₁, X₂, X₃, X₄] : Fin 5 → Set α) i) = X₀ ∪ X₁ ∪ X₂ ∪ X₃ ∪ X₄ := by
  ext x
  simp only [Set.mem_iUnion, Set.mem_union, Fin.exists_fin_succ, Fin.exists_fin_zero]
  simp
  tauto

/-- Assembling an equidecomposition with five pieces: a partition of `B` into five pieces such that
the first two, moved by rigid motions, again partition `B`, and so do the last three. -/
private lemma rb_assemble (B D : Set R3) (hD : IsTwoDisjointCopies B D)
    (Q₀ Q₁ Q₂ Q₃ Q₄ : Set R3)
    (hQ : Pairwise (fun i j => Disjoint ((![Q₀, Q₁, Q₂, Q₃, Q₄] : Fin 5 → Set R3) i)
      ((![Q₀, Q₁, Q₂, Q₃, Q₄] : Fin 5 → Set R3) j)))
    (hQB : Q₀ ∪ Q₁ ∪ Q₂ ∪ Q₃ ∪ Q₄ = B)
    (g₀ g₁ g₂ g₃ g₄ : SO3) (v₀ v₁ v₂ v₃ v₄ : R3)
    (hB1 : rb_mot g₀ v₀ '' Q₀ ∪ rb_mot g₁ v₁ '' Q₁ = B)
    (hd1 : Disjoint (rb_mot g₀ v₀ '' Q₀) (rb_mot g₁ v₁ '' Q₁))
    (hB2 : rb_mot g₂ v₂ '' Q₂ ∪ rb_mot g₃ v₃ '' Q₃ ∪ rb_mot g₄ v₄ '' Q₄ = B)
    (hd23 : Disjoint (rb_mot g₂ v₂ '' Q₂) (rb_mot g₃ v₃ '' Q₃))
    (hd24 : Disjoint (rb_mot g₂ v₂ '' Q₂) (rb_mot g₄ v₄ '' Q₄))
    (hd34 : Disjoint (rb_mot g₃ v₃ '' Q₃) (rb_mot g₄ v₄ '' Q₄)) :
    EquidecomposableWith 5 B D := by
  obtain ⟨A₁, A₂, hdisj, rfl, ⟨h₁, w₁, hA₁⟩, ⟨h₂, w₂, hA₂⟩⟩ := hD
  have hA₁' : A₁ = rb_mot h₁ w₁ '' B := hA₁
  have hA₂' : A₂ = rb_mot h₂ w₂ '' B := hA₂
  set f₁ := rb_mot h₁ w₁
  set f₂ := rb_mot h₂ w₂
  have hi₁ : Function.Injective f₁ := rb_mot_injective h₁ w₁
  have hi₂ : Function.Injective f₂ := rb_mot_injective h₂ w₂
  have s0 : f₁ '' (rb_mot g₀ v₀ '' Q₀) ⊆ A₁ :=
    hA₁' ▸ Set.image_mono (hB1 ▸ Set.subset_union_left)
  have s1 : f₁ '' (rb_mot g₁ v₁ '' Q₁) ⊆ A₁ :=
    hA₁' ▸ Set.image_mono (hB1 ▸ Set.subset_union_right)
  have s2 : f₂ '' (rb_mot g₂ v₂ '' Q₂) ⊆ A₂ :=
    hA₂' ▸ Set.image_mono (hB2 ▸ (Set.subset_union_left.trans Set.subset_union_left))
  have s3 : f₂ '' (rb_mot g₃ v₃ '' Q₃) ⊆ A₂ :=
    hA₂' ▸ Set.image_mono (hB2 ▸ (Set.subset_union_right.trans Set.subset_union_left))
  have s4 : f₂ '' (rb_mot g₄ v₄ '' Q₄) ⊆ A₂ :=
    hA₂' ▸ Set.image_mono (hB2 ▸ Set.subset_union_right)
  refine ⟨![Q₀, Q₁, Q₂, Q₃, Q₄], ![f₁ '' (rb_mot g₀ v₀ '' Q₀), f₁ '' (rb_mot g₁ v₁ '' Q₁),
    f₂ '' (rb_mot g₂ v₂ '' Q₂), f₂ '' (rb_mot g₃ v₃ '' Q₃), f₂ '' (rb_mot g₄ v₄ '' Q₄)], hQ, ?_, ?_,
    ?_, ?_⟩
  · rw [rb_iUnion5, hQB]
  · apply rb_pairwise5
    · exact (Set.disjoint_image_iff hi₁).2 hd1
    · exact hdisj.mono s0 s2
    · exact hdisj.mono s0 s3
    · exact hdisj.mono s0 s4
    · exact hdisj.mono s1 s2
    · exact hdisj.mono s1 s3
    · exact hdisj.mono s1 s4
    · exact (Set.disjoint_image_iff hi₂).2 hd23
    · exact (Set.disjoint_image_iff hi₂).2 hd24
    · exact (Set.disjoint_image_iff hi₂).2 hd34
  · rw [rb_iUnion5, hA₁', hA₂']
    have e1 : f₁ '' B = f₁ '' (rb_mot g₀ v₀ '' Q₀) ∪ f₁ '' (rb_mot g₁ v₁ '' Q₁) := by
      rw [← Set.image_union, hB1]
    have e2 : f₂ '' B = f₂ '' (rb_mot g₂ v₂ '' Q₂) ∪ f₂ '' (rb_mot g₃ v₃ '' Q₃) ∪
        f₂ '' (rb_mot g₄ v₄ '' Q₄) := by
      rw [← Set.image_union, ← Set.image_union, hB2]
    rw [e1, e2]
    simp only [Set.union_assoc]
  · intro i
    fin_cases i <;> simp only [Fin.zero_eta, Fin.isValue, Matrix.cons_val_zero, Fin.mk_one,
      Matrix.cons_val_one, Fin.reduceFinMk, Matrix.cons_val] <;>
      first
      | (rw [rb_mot_mot]; exact rb_cong_mot _ _ _)

/-! ### The ball -/

attribute [local instance] rb_rtAct

/-- Halbeisen 7.S.robinson_two_balls. The solid unit ball in `ℝ³` is equidecomposable with at most five
pieces to any figure consisting of two disjoint copies of itself. -/
theorem robinson_two_balls :
    ∀ D : Set R3, IsTwoDisjointCopies (Metric.closedBall (0 : R3) 1) D →
      EquidecomposableWith 5 (Metric.closedBall (0 : R3) 1) D := by
  intro D hD
  set S : Set R3 := Metric.closedBall (0 : R3) 1 \ {0} with hSdef
  have hS : ∀ g : rb_FG, ∀ x ∈ S, g • x ∈ S := by
    intro g x hx
    refine ⟨?_, ?_⟩
    · have := hx.1
      rw [Metric.mem_closedBall, dist_zero_right] at this ⊢
      rw [rb_rt_smul_def, rb_rotate_norm']
      exact this
    · intro h0
      apply hx.2
      have : rotate (rb_rtHom g) x = rotate (rb_rtHom g) 0 := by
        rw [rb_rotate_zero']; exact h0
      exact rb_rotate_injective' _ this
  have hcyc : ∀ x ∈ S, ∃ h : rb_FG, MulAction.stabilizer rb_FG x = Subgroup.zpowers h :=
    fun x hx => rb_stab_cyclic x hx.2
  obtain ⟨P, hPB, hP0, hPstab⟩ := rb_exists_free_point
  have hPS : P ∈ S := ⟨hPB, hP0⟩
  obtain ⟨N, M, hNS, hMS, hNM, hNMP, hσ, hτ⟩ := rb_comb_main hcyc hPS hPstab
  obtain ⟨A₁, B₁, hAB₁, hd₁, hU₁, hD₁⟩ := rb_half (FreeGroup.of true) S N hS hNS hσ
  obtain ⟨A₂, B₂, hAB₂, hd₂, hU₂, hD₂⟩ := rb_half (FreeGroup.of false) S M hS hMS hτ
  have hPN : P ∈ N := (hNMP.symm ▸ Set.mem_singleton P : P ∈ N ∩ M).1
  have hPM : P ∈ M := (hNMP.symm ▸ Set.mem_singleton P : P ∈ N ∩ M).2
  have hA₁ : A₁ ⊆ S \ N := hAB₁ ▸ Set.subset_union_left
  have hB₁ : B₁ ⊆ S \ N := hAB₁ ▸ Set.subset_union_right
  have hA₂ : A₂ ⊆ S \ M := hAB₂ ▸ Set.subset_union_left
  have hB₂ : B₂ ⊆ S \ M := hAB₂ ▸ Set.subset_union_right
  have hNMd : Disjoint (S \ N) (S \ M) := by
    refine Set.disjoint_left.2 fun x hx hx' => ?_
    have : x ∈ N ∪ M := hNM ▸ hx.1
    rcases this with h | h
    · exact hx.2 h
    · exact hx'.2 h
  have h0S : (0 : R3) ∉ S := fun h => h.2 rfl
  have dz : ∀ T : Set R3, T ⊆ S → Disjoint ({0} : Set R3) T :=
    fun T hT => Set.disjoint_singleton_left.2 fun h => h0S (hT h)
  have dP : ∀ T : Set R3, T ⊆ S \ N ∨ T ⊆ S \ M → Disjoint T ({P} : Set R3) := by
    intro T hT
    refine Set.disjoint_singleton_right.2 fun h => ?_
    rcases hT with hT | hT
    · exact (hT h).2 hPN
    · exact (hT h).2 hPM
  have hball : Metric.closedBall (0 : R3) 1 = S ∪ {0} := by
    rw [hSdef, Set.sdiff_union_self, Set.union_eq_left.2
      (Set.singleton_subset_iff.2 (Metric.mem_closedBall_self zero_le_one))]
  have hmot_id : ∀ T : Set R3, rb_mot 1 0 '' T = T := by
    intro T
    have : rb_mot 1 0 = id := by
      funext x; simp only [rb_mot, rotate_one, add_zero, id]
    rw [this, Set.image_id]
  have hmot_rot : ∀ (b : Bool) (T : Set R3),
      rb_mot (rb_rtHom (FreeGroup.of b)) 0 '' T = (fun x => FreeGroup.of b • x) '' T := by
    intro b T
    have : rb_mot (rb_rtHom (FreeGroup.of b)) 0 = fun x => FreeGroup.of b • x := by
      funext x; simp only [rb_mot, add_zero, rb_rt_smul_def]
    rw [this]
  have hmot_P : rb_mot 1 (-P) '' {P} = {0} := by
    simp only [Set.image_singleton, rb_mot, rotate_one, add_neg_cancel]
  have himS : ∀ (b : Bool) (T : Set R3), T ⊆ S → (fun x => FreeGroup.of b • x) '' T ⊆ S := by
    rintro b T hT _ ⟨x, hx, rfl⟩
    exact hS _ x (hT hx)
  refine rb_assemble _ D hD (A₁ ∪ {0}) B₁ A₂ B₂ {P} ?hQ ?hQB 1 (rb_rtHom (FreeGroup.of true)) 1
    (rb_rtHom (FreeGroup.of false)) 1 0 0 0 0 (-P) ?hB1 ?hd1 ?hB2 ?hd23 ?hd24 ?hd34
  case hQ =>
    apply rb_pairwise5
    · exact Disjoint.union_left hd₁ (dz _ (hB₁.trans Set.sdiff_subset))
    · exact Disjoint.union_left (hNMd.mono hA₁ hA₂) (dz _ (hA₂.trans Set.sdiff_subset))
    · exact Disjoint.union_left (hNMd.mono hA₁ hB₂) (dz _ (hB₂.trans Set.sdiff_subset))
    · exact Disjoint.union_left (dP _ (Or.inl hA₁))
        (Set.disjoint_singleton.2 fun h => hP0 h.symm)
    · exact hNMd.mono hB₁ hA₂
    · exact hNMd.mono hB₁ hB₂
    · exact dP _ (Or.inl hB₁)
    · exact hd₂
    · exact dP _ (Or.inr hA₂)
    · exact dP _ (Or.inr hB₂)
  case hQB =>
    rw [hball]
    apply Set.Subset.antisymm
    · refine Set.union_subset (Set.union_subset (Set.union_subset (Set.union_subset
        (Set.union_subset ?_ Set.subset_union_right) ?_) ?_) ?_) ?_
      · exact (hA₁.trans Set.sdiff_subset).trans Set.subset_union_left
      · exact (hB₁.trans Set.sdiff_subset).trans Set.subset_union_left
      · exact (hA₂.trans Set.sdiff_subset).trans Set.subset_union_left
      · exact (hB₂.trans Set.sdiff_subset).trans Set.subset_union_left
      · exact (Set.singleton_subset_iff.2 hPS).trans Set.subset_union_left
    · rintro x (hx | hx)
      · by_cases hxP : x = P
        · subst hxP; exact Or.inr rfl
        have hxNM : x ∈ N ∪ M := hNM ▸ hx
        have hnot : ¬ (x ∈ N ∧ x ∈ M) := fun h => hxP (by
          have : x ∈ N ∩ M := h
          rw [hNMP] at this; exact this)
        rcases hxNM with hxN | hxM
        · have : x ∈ A₂ ∪ B₂ := hAB₂ ▸ ⟨hx, fun h => hnot ⟨hxN, h⟩⟩
          rcases this with h | h
          · exact Or.inl (Or.inl (Or.inr h))
          · exact Or.inl (Or.inr h)
        · have : x ∈ A₁ ∪ B₁ := hAB₁ ▸ ⟨hx, fun h => hnot ⟨h, hxM⟩⟩
          rcases this with h | h
          · exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inl h))))
          · exact Or.inl (Or.inl (Or.inl (Or.inr h)))
      · exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inr hx))))
  case hB1 =>
    rw [hmot_id, hmot_rot, hball, ← hU₁, Set.union_right_comm]
  case hd1 =>
    rw [hmot_id, hmot_rot]
    exact Disjoint.union_left hD₁ (dz _ (himS _ _ (hB₁.trans Set.sdiff_subset)))
  case hB2 =>
    rw [hmot_id, hmot_rot, hmot_P, hball, ← hU₂]
  case hd23 =>
    rw [hmot_id, hmot_rot]
    exact hD₂
  case hd24 =>
    rw [hmot_id, hmot_P]
    exact (dz _ (hA₂.trans Set.sdiff_subset)).symm
  case hd34 =>
    rw [hmot_rot, hmot_P]
    exact (dz _ (himS _ _ (hB₂.trans Set.sdiff_subset))).symm

end Halbeisen

end S_robinson_two_balls

section S_not_four_pieces

/-!
## Halbeisen 7.S.not_four_pieces: the solid ball is not four-piece equidecomposable with two copies of itself

The item says that the decomposition of the solid unit ball into five pieces (7.S.robinson_two_balls) cannot
be improved to four: the solid unit ball `B₁` is not equidecomposable with `B₁ ⊔ B₁` using at most four
pieces. The Lean statement uses the glossary's `Metric.closedBall (0 : R3) 1` for `B₁`, the glossary's
`EquidecomposableWith 4` for "at most four pieces", and quantifies over every set `D` that is a disjoint
union of two congruent copies of `B₁` (`IsTwoDisjointCopies`), as the glossary prescribes for `B₁ ⊔ B₁`.
Congruence is the glossary's `IsCongruent`, which uses rotations and translations only. The book's argument
is phrased with all distance-preserving maps, which would also give the stronger version in which reflections
are allowed; that version is not stated here, since the book's definition of congruence is the one above.
The optimality remark in the book is a comment on the five-piece item and is not a separate claim here.

The proof follows the book's hemisphere argument, extended to cover a point the book passes over: the
definition of `EquidecomposableWith` allows a piece of `D` to meet both copies of the ball, while the book
assumes that two pieces rebuild each copy. Each piece of `D` is carried into the ball by a motion; call
it centred at a copy when it moves that copy's centre to the origin. A piece that is not centred at a copy
meets that copy's boundary sphere in a cap lying in an open hemisphere, and since the two centres are more
than `2` apart, the two caps of such a piece have heights adding up to more than `1`. The argument splits
by how many pieces are centred at each copy. If some piece is centred at one copy and none at the other,
the other sphere would be covered by three caps in open hemispheres, which is impossible. If every piece is
centred at a copy, both centres would come from the centre of the ball, which lies in one piece only. In the
remaining cases the disjointness of the pieces forces the unit sphere to be covered by a few caps whose
heights are too large; this is ruled out by measuring caps by the volume of the cones over them, where
Archimedes' formula gives the cap at height `h` the size `2π(1 - h)/3`, against `4π/3` for the whole
sphere. The measure is only ever applied to caps, never to the pieces.

No degenerate-case hypothesis is needed, no labelling is involved (so the lightface convention does not
apply), and no part of the item is deferred.
-/

namespace Halbeisen

open Set MeasureTheory Metric Real

/-! ### Volume of a disc and of a spherical sector -/

/-- The area of a disc of squared radius `ρ` in the coordinate plane. -/
private lemma nf_vol_disk (ρ : ℝ) (hρ : 0 ≤ ρ) :
    volume {w : Fin 2 → ℝ | w 0 ^ 2 + w 1 ^ 2 ≤ ρ} = ENNReal.ofReal (π * ρ) := by
  have h := (PiLp.volume_preserving_toLp (Fin 2)).measure_preimage
    (s := closedBall (0 : EuclideanSpace ℝ (Fin 2)) (Real.sqrt ρ))
    measurableSet_closedBall.nullMeasurableSet
  have hset : (WithLp.toLp 2 : (Fin 2 → ℝ) → EuclideanSpace ℝ (Fin 2)) ⁻¹'
      closedBall 0 (Real.sqrt ρ) = {w : Fin 2 → ℝ | w 0 ^ 2 + w 1 ^ 2 ≤ ρ} := by
    ext w
    simp only [mem_preimage, mem_closedBall, dist_zero_right, EuclideanSpace.norm_eq,
      Fin.sum_univ_two, Real.norm_eq_abs, sq_abs]
    exact Real.sqrt_le_sqrt_iff hρ
  rw [hset] at h
  rw [h, EuclideanSpace.volume_closedBall_fin_two, ← ENNReal.ofReal_pow (Real.sqrt_nonneg _),
    Real.sq_sqrt hρ, ← ENNReal.ofReal_mul hρ, mul_comm]

/-- The region of `ℝ × ℝ²` that contains the image of a solid sector of the unit ball. -/
private def nfY (h : ℝ) : Set (ℝ × (Fin 2 → ℝ)) :=
  {p | p.1 ^ 2 + p.2 0 ^ 2 + p.2 1 ^ 2 ≤ 1 ∧
    h ^ 2 * (p.1 ^ 2 + p.2 0 ^ 2 + p.2 1 ^ 2) ≤ p.1 ^ 2 ∧ 0 ≤ p.1}

private lemma nfY_meas (h : ℝ) : MeasurableSet (nfY h) := by
  have c1 : IsClosed {p : ℝ × (Fin 2 → ℝ) | p.1 ^ 2 + p.2 0 ^ 2 + p.2 1 ^ 2 ≤ 1} :=
    isClosed_le (by fun_prop) (by fun_prop)
  have c2 : IsClosed {p : ℝ × (Fin 2 → ℝ) |
      h ^ 2 * (p.1 ^ 2 + p.2 0 ^ 2 + p.2 1 ^ 2) ≤ p.1 ^ 2} :=
    isClosed_le (by fun_prop) (by fun_prop)
  have c3 : IsClosed {p : ℝ × (Fin 2 → ℝ) | 0 ≤ p.1} := isClosed_le (by fun_prop) (by fun_prop)
  exact (c1.inter (c2.inter c3)).measurableSet

/-- The profile of the slices of `nfY h`: the area of the slice at height `t`. -/
private noncomputable def nfF (h t : ℝ) : ENNReal :=
  indicator (Icc 0 h) (fun t => ENNReal.ofReal (π * ((1 - h ^ 2) / h ^ 2 * t ^ 2))) t +
    indicator (Ioc h 1) (fun t => ENNReal.ofReal (π * (1 - t ^ 2))) t

private lemma nf_slice (h : ℝ) (h0 : 0 < h) (h1 : h ≤ 1) (t : ℝ) :
    volume (Prod.mk t ⁻¹' nfY h) ≤ nfF h t := by
  have hk0 : 0 ≤ (1 - h ^ 2) / h ^ 2 := div_nonneg (by nlinarith) (by positivity)
  unfold nfF
  by_cases ht1 : t ∈ Icc 0 h
  · rw [indicator_of_mem ht1]
    refine le_trans ?_ le_self_add
    calc volume (Prod.mk t ⁻¹' nfY h)
        ≤ volume {w : Fin 2 → ℝ | w 0 ^ 2 + w 1 ^ 2 ≤ (1 - h ^ 2) / h ^ 2 * t ^ 2} := by
          refine measure_mono ?_
          intro w hw
          have hw2 : h ^ 2 * (t ^ 2 + w 0 ^ 2 + w 1 ^ 2) ≤ t ^ 2 := hw.2.1
          show w 0 ^ 2 + w 1 ^ 2 ≤ (1 - h ^ 2) / h ^ 2 * t ^ 2
          rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
          nlinarith
      _ = ENNReal.ofReal (π * ((1 - h ^ 2) / h ^ 2 * t ^ 2)) :=
          nf_vol_disk _ (mul_nonneg hk0 (sq_nonneg t))
  · by_cases ht2 : t ∈ Ioc h 1
    · rw [indicator_of_notMem ht1, indicator_of_mem ht2, zero_add]
      have ht0 : 0 ≤ t := le_trans h0.le ht2.1.le
      have ht21 : t ^ 2 ≤ 1 := pow_le_one₀ ht0 ht2.2
      calc volume (Prod.mk t ⁻¹' nfY h)
          ≤ volume {w : Fin 2 → ℝ | w 0 ^ 2 + w 1 ^ 2 ≤ 1 - t ^ 2} := by
            refine measure_mono ?_
            intro w hw
            have hw1 : t ^ 2 + w 0 ^ 2 + w 1 ^ 2 ≤ 1 := hw.1
            show w 0 ^ 2 + w 1 ^ 2 ≤ 1 - t ^ 2
            linarith
        _ = ENNReal.ofReal (π * (1 - t ^ 2)) := nf_vol_disk (1 - t ^ 2) (sub_nonneg.2 ht21)
    · have hempty : Prod.mk t ⁻¹' nfY h = ∅ := by
        refine eq_empty_iff_forall_notMem.2 ?_
        intro w hw
        have hw1 : t ^ 2 + w 0 ^ 2 + w 1 ^ 2 ≤ 1 := hw.1
        have ht0 : (0 : ℝ) ≤ t := hw.2.2
        have htle : t ≤ 1 := by nlinarith [sq_nonneg (w 0), sq_nonneg (w 1)]
        by_cases hth : t ≤ h
        · exact ht1 ⟨ht0, hth⟩
        · exact ht2 ⟨lt_of_not_ge hth, htle⟩
      rw [hempty, measure_empty]
      exact bot_le

private lemma nf_lintegral_F (h : ℝ) (h0 : 0 < h) (h1 : h ≤ 1) :
    ∫⁻ t, nfF h t = ENNReal.ofReal (2 * π / 3 * (1 - h)) := by
  have hk0 : 0 ≤ (1 - h ^ 2) / h ^ 2 := div_nonneg (by nlinarith) (by positivity)
  have hm1 : Measurable (indicator (Icc 0 h)
      (fun t : ℝ => ENNReal.ofReal (π * ((1 - h ^ 2) / h ^ 2 * t ^ 2)))) :=
    (Measurable.ennreal_ofReal (by fun_prop)).indicator measurableSet_Icc
  have hI1 : ∫⁻ t, indicator (Icc 0 h)
      (fun t : ℝ => ENNReal.ofReal (π * ((1 - h ^ 2) / h ^ 2 * t ^ 2))) t =
      ENNReal.ofReal (π * ((1 - h ^ 2) / h ^ 2 * (h ^ 3 / 3))) := by
    rw [lintegral_indicator measurableSet_Icc, ← ofReal_integral_eq_lintegral_ofReal
      ((by fun_prop : Continuous fun t : ℝ =>
        π * ((1 - h ^ 2) / h ^ 2 * t ^ 2)).integrableOn_Icc)
      (Filter.Eventually.of_forall fun t => mul_nonneg pi_pos.le (mul_nonneg hk0 (sq_nonneg t))),
      integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le h0.le,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, integral_pow]
    norm_num
  have hI2 : ∫⁻ t, indicator (Ioc h 1) (fun t : ℝ => ENNReal.ofReal (π * (1 - t ^ 2))) t =
      ENNReal.ofReal (π * ((1 - h) - (1 - h ^ 3) / 3)) := by
    rw [lintegral_indicator measurableSet_Ioc, ← ofReal_integral_eq_lintegral_ofReal
      ((by fun_prop : Continuous fun t : ℝ => π * (1 - t ^ 2)).integrableOn_Icc.mono_set
        Ioc_subset_Icc_self)
      ((ae_restrict_iff' measurableSet_Ioc).2 (Filter.Eventually.of_forall fun t ht =>
        mul_nonneg pi_pos.le (by nlinarith [ht.1, ht.2]))),
      ← intervalIntegral.integral_of_le h1, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_sub intervalIntegrable_const
        (intervalIntegral.intervalIntegrable_pow 2), integral_pow]
    norm_num
  unfold nfF
  rw [lintegral_add_left hm1, hI1, hI2]
  have hA : 0 ≤ π * ((1 - h ^ 2) / h ^ 2 * (h ^ 3 / 3)) := by positivity
  have hB : 0 ≤ π * ((1 - h) - (1 - h ^ 3) / 3) := by
    refine mul_nonneg pi_pos.le ?_
    nlinarith [pow_le_one₀ h0.le h1 (n := 2), mul_pos h0 h0]
  rw [← ENNReal.ofReal_add hA hB]
  congr 1
  field_simp
  ring

/-- The solid sector of the unit ball around the first coordinate axis, cut out by the cone
`h ‖z‖ ≤ z₀`, has volume at most `2π(1 - h)/3`. The proof slices along the axis: each slice is a
disc, of squared radius `(1 - h²) t² / h²` below height `h` and `1 - t²` above it. -/
private lemma nf_vol_sector (h : ℝ) (h0 : 0 < h) (h1 : h ≤ 1) :
    volume {z : R3 | ‖z‖ ≤ 1 ∧ h * ‖z‖ ≤ z 0} ≤ ENNReal.ofReal (2 * π / 3 * (1 - h)) := by
  have hΦ : MeasurePreserving (fun z : R3 =>
      MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3 => ℝ) 0 (WithLp.ofLp z)) volume volume :=
    (volume_preserving_piFinSuccAbove (fun _ : Fin 3 => ℝ) 0).comp
      (PiLp.volume_preserving_ofLp (Fin 3))
  have hsub : {z : R3 | ‖z‖ ≤ 1 ∧ h * ‖z‖ ≤ z 0} ⊆ (fun z : R3 =>
      MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3 => ℝ) 0 (WithLp.ofLp z)) ⁻¹' nfY h := by
    rintro z ⟨hz1, hz2⟩
    have hn : ‖z‖ ^ 2 = z 0 ^ 2 + z 1 ^ 2 + z 2 ^ 2 := by
      rw [EuclideanSpace.norm_eq, Real.sq_sqrt (by positivity)]
      simp [Fin.sum_univ_three]
    have hz0 : 0 ≤ z 0 := le_trans (by positivity) hz2
    have hsq : (h * ‖z‖) ^ 2 ≤ z 0 ^ 2 := pow_le_pow_left₀ (by positivity) hz2 2
    show z 0 ^ 2 + z 1 ^ 2 + z 2 ^ 2 ≤ 1 ∧
      h ^ 2 * (z 0 ^ 2 + z 1 ^ 2 + z 2 ^ 2) ≤ z 0 ^ 2 ∧ 0 ≤ z 0
    rw [← hn]
    refine ⟨by nlinarith [norm_nonneg z], by nlinarith, hz0⟩
  calc volume {z : R3 | ‖z‖ ≤ 1 ∧ h * ‖z‖ ≤ z 0}
      ≤ volume ((fun z : R3 =>
          MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3 => ℝ) 0 (WithLp.ofLp z)) ⁻¹' nfY h) :=
        measure_mono hsub
    _ ≤ volume (nfY h) := hΦ.measure_preimage_le _
    _ = ∫⁻ t, volume (Prod.mk t ⁻¹' nfY h) := by
      rw [Measure.volume_eq_prod, Measure.prod_apply (nfY_meas h)]
    _ ≤ ∫⁻ t, nfF h t := lintegral_mono (nf_slice h h0 h1)
    _ = ENNReal.ofReal (2 * π / 3 * (1 - h)) := nf_lintegral_F h h0 h1

/-- The same bound for the sector around any unit vector `v`, by a reflection carrying `v` to the
first coordinate vector. -/
private lemma nf_vol_sector_dir (v : R3) (hv : ‖v‖ = 1) (h : ℝ) (h0 : 0 < h) (h1 : h ≤ 1) :
    volume {z : R3 | ‖z‖ ≤ 1 ∧ h * ‖z‖ ≤ inner ℝ z v} ≤
      ENNReal.ofReal (2 * π / 3 * (1 - h)) := by
  set e₀ : R3 := EuclideanSpace.single 0 1 with he₀
  have he : ‖v‖ = ‖e₀‖ := by simp [e₀, hv]
  set T := (ℝ ∙ (v - e₀))ᗮ.reflection with hTdef
  have hT : T v = e₀ := Submodule.reflection_sub he
  have hset : {z : R3 | ‖z‖ ≤ 1 ∧ h * ‖z‖ ≤ inner ℝ z v} =
      T ⁻¹' {z : R3 | ‖z‖ ≤ 1 ∧ h * ‖z‖ ≤ z 0} := by
    ext z
    have hz : (T z) 0 = inner ℝ z v := by
      rw [← T.inner_map_map z v, hT, he₀, EuclideanSpace.inner_single_right]
      simp
    show (‖z‖ ≤ 1 ∧ h * ‖z‖ ≤ inner ℝ z v) ↔ (‖T z‖ ≤ 1 ∧ h * ‖T z‖ ≤ (T z).ofLp 0)
    rw [LinearIsometryEquiv.norm_map, hz]
  rw [hset]
  exact (T.measurePreserving.measure_preimage_le _).trans (nf_vol_sector h h0 h1)

/-! ### A measure on the subsets of the sphere -/

/-- The cone over a set of directions: the nonzero points of the closed unit ball whose
direction lies in `X`. -/
private def nfCone (X : Set R3) : Set R3 := {z | z ≠ 0 ∧ ‖z‖ ≤ 1 ∧ ‖z‖⁻¹ • z ∈ X}

/-- The size of a set of directions: the volume of the cone over it. It is an outer measure on
the sphere that is defined on all subsets. -/
private noncomputable def nfNu (X : Set R3) : ENNReal := volume (nfCone X)

private lemma nfNu_union {X Y Z : Set R3} (h : X ⊆ Y ∪ Z) : nfNu X ≤ nfNu Y + nfNu Z := by
  refine (measure_mono ?_).trans (measure_union_le _ _)
  rintro z ⟨hz0, hz1, hz⟩
  rcases h hz with hy | hy
  · exact Or.inl ⟨hz0, hz1, hy⟩
  · exact Or.inr ⟨hz0, hz1, hy⟩

private lemma nfNu_mono {X Y : Set R3} (h : X ⊆ Y) : nfNu X ≤ nfNu Y :=
  measure_mono fun _ ⟨hz0, hz1, hz⟩ => ⟨hz0, hz1, h hz⟩

/-- The whole sphere has size `4π/3`, the volume of the ball. -/
private lemma nfNu_sphere : ENNReal.ofReal (π * 4 / 3) ≤ nfNu {y : R3 | ‖y‖ = 1} := by
  have hsub : closedBall (0 : R3) 1 \ {0} ⊆ nfCone {y : R3 | ‖y‖ = 1} := by
    rintro z ⟨hz1, hz0⟩
    refine ⟨hz0, by simpa using hz1, ?_⟩
    exact norm_smul_inv_norm hz0
  calc ENNReal.ofReal (π * 4 / 3) = volume (closedBall (0 : R3) 1 \ {0}) := by
        rw [measure_sdiff_null (measure_singleton 0), EuclideanSpace.volume_closedBall_fin_three]
        simp
    _ ≤ nfNu {y : R3 | ‖y‖ = 1} := measure_mono hsub

/-- The cap of the sphere inside the closed unit ball around `u`. -/
private def nfCap (u : R3) : Set R3 := {y | ‖y‖ = 1 ∧ ‖y - u‖ ≤ 1}

/-- The bound for the size of a cap, by Archimedes' formula: a cap at height `h` has size at most
`2π(1 - h)/3`, and the cap inside the unit ball around `u` lies at height `min (‖u‖/2) 1`. -/
private lemma nfNu_cap (u : R3) (hu : u ≠ 0) :
    nfNu (nfCap u) ≤ ENNReal.ofReal (2 * π / 3 * (1 - min (‖u‖ / 2) 1)) := by
  have hun : 0 < ‖u‖ := norm_pos_iff.2 hu
  set h := min (‖u‖ / 2) 1 with hh
  have h0 : 0 < h := lt_min (half_pos hun) one_pos
  have h1 : h ≤ 1 := min_le_right _ _
  have hv : ‖‖u‖⁻¹ • u‖ = 1 := norm_smul_inv_norm hu
  refine le_trans (measure_mono ?_) (nf_vol_sector_dir _ hv h h0 h1)
  rintro z ⟨hz0, hz1, hy1, hy2⟩
  refine ⟨hz1, ?_⟩
  set y := ‖z‖⁻¹ • z with hy
  have hzn : 0 < ‖z‖ := norm_pos_iff.2 hz0
  have hzy : z = ‖z‖ • y := by rw [hy, smul_inv_smul₀ hzn.ne']
  have hsq : ‖y - u‖ ^ 2 ≤ 1 := by nlinarith [norm_nonneg (y - u)]
  rw [norm_sub_sq_real, hy1] at hsq
  have hyu : ‖u‖ ^ 2 / 2 ≤ inner ℝ y u := by nlinarith
  have hin : inner ℝ z (‖u‖⁻¹ • u) = ‖z‖ * ‖u‖⁻¹ * inner ℝ y u := by
    conv_lhs => rw [hzy]
    rw [real_inner_smul_left, real_inner_smul_right]
    ring
  rw [hin]
  have hhu : h ≤ ‖u‖ / 2 := min_le_left _ _
  have : ‖u‖ / 2 ≤ ‖u‖⁻¹ * inner ℝ y u := by
    rw [le_inv_mul_iff₀ hun]
    nlinarith
  calc h * ‖z‖ ≤ ‖u‖ / 2 * ‖z‖ := mul_le_mul_of_nonneg_right hhu hzn.le
    _ ≤ ‖u‖⁻¹ * inner ℝ y u * ‖z‖ := mul_le_mul_of_nonneg_right this hzn.le
    _ = ‖z‖ * ‖u‖⁻¹ * inner ℝ y u := by ring

/-! ### Rotations -/

open Matrix in
/-- Rotations preserve the Euclidean norm, because their matrices are orthogonal. -/
private lemma nf_rotate_norm (g : SO3) (x : R3) : ‖rotate g x‖ = ‖x‖ := by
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

private lemma nf_rotate_sub (g : SO3) (x y : R3) : rotate g (x - y) = rotate g x - rotate g y := by
  simp [rotate, Matrix.mulVec_sub]

private lemma nf_rotate_add (g : SO3) (x y : R3) : rotate g (x + y) = rotate g x + rotate g y := by
  simp [rotate, Matrix.mulVec_add]

private lemma nf_rotate_inv_rotate (g : SO3) (x : R3) : rotate g⁻¹ (rotate g x) = x := by
  rw [← rotate_mul, inv_mul_cancel, rotate_one]

private lemma nf_rotate_rotate_inv (g : SO3) (x : R3) : rotate g (rotate g⁻¹ x) = x := by
  rw [← rotate_mul, mul_inv_cancel, rotate_one]

/-- If a rotation moves `z` to `y`, then `y` is as close to the rotated `d` as `z` is to `d`. -/
private lemma nf_rotate_dist (g : SO3) (z d : R3) :
    ‖rotate g z - rotate g d‖ = ‖z - d‖ := by
  rw [← nf_rotate_sub, nf_rotate_norm]

private lemma nf_rot_ne (g : SO3) {x : R3} (hx : x ≠ 0) : rotate g x ≠ 0 := by
  rw [← norm_ne_zero_iff, nf_rotate_norm, norm_ne_zero_iff]
  exact hx

/-! ### Elementary geometry of the two balls -/

/-- A point of the unit ball is more than distance `1` from a vector of length more than `2`. -/
private lemma nf_far {y w : R3} (hy : ‖y‖ ≤ 1) (hw : 2 < ‖w‖) : 1 < ‖y - w‖ := by
  have := norm_sub_norm_le w y
  rw [norm_sub_rev] at this
  linarith

/-- A centre different from both `c` and `c'`, which are more than `2` apart, gives two caps whose
heights add up to more than `1`. -/
private lemma nf_heights {e c c' : R3} (hc : 2 < ‖c - c'‖) (he : e ≠ c) (he' : e ≠ c') :
    (1 - min (‖e - c‖ / 2) 1) + (1 - min (‖e - c'‖ / 2) 1) < 1 := by
  have h1 : 0 < ‖e - c‖ := norm_pos_iff.2 (sub_ne_zero.2 he)
  have h2 : 0 < ‖e - c'‖ := norm_pos_iff.2 (sub_ne_zero.2 he')
  have htri : ‖c - c'‖ ≤ ‖e - c‖ + ‖e - c'‖ := by
    calc ‖c - c'‖ = ‖(e - c') - (e - c)‖ := by congr 1; abel
      _ ≤ ‖e - c'‖ + ‖e - c‖ := norm_sub_le _ _
      _ = _ := add_comm _ _
  rcases le_total (‖e - c‖ / 2) 1 with ha | ha <;> rcases le_total (‖e - c'‖ / 2) 1 with hb | hb
  · rw [min_eq_left ha, min_eq_left hb]; linarith
  · rw [min_eq_left ha, min_eq_right hb]; linarith
  · rw [min_eq_right ha, min_eq_left hb]; linarith
  · rw [min_eq_right ha, min_eq_right hb]; linarith

private lemma nf_kappa_le (u : R3) : 1 - min (‖u‖ / 2) 1 ≤ 1 := by
  have : 0 ≤ min (‖u‖ / 2) 1 := le_min (by positivity) zero_le_one
  linarith

/-- The measure-theoretic core: if the unit sphere is covered by the caps inside the unit balls
around the nonzero vectors `u i`, then the heights of the caps leave at least `2` in total. -/
private lemma nf_measure_bound {ι : Type*} [Fintype ι] (u : ι → R3) (hu : ∀ i, u i ≠ 0)
    (h : ∀ y : R3, ‖y‖ = 1 → ∃ i, ‖y - u i‖ ≤ 1) :
    2 ≤ ∑ i, (1 - min (‖u i‖ / 2) 1) := by
  have hcov : nfCone {y : R3 | ‖y‖ = 1} ⊆ ⋃ i, nfCone (nfCap (u i)) := by
    rintro z ⟨hz0, hz1, hz⟩
    obtain ⟨i, hi⟩ := h _ hz
    exact mem_iUnion.2 ⟨i, hz0, hz1, hz, hi⟩
  have hk : ∀ i, 0 ≤ 2 * π / 3 * (1 - min (‖u i‖ / 2) 1) := fun i => by
    have : min (‖u i‖ / 2) 1 ≤ 1 := min_le_right _ _
    have := pi_pos
    positivity
  have hle : ENNReal.ofReal (π * 4 / 3) ≤
      ENNReal.ofReal (∑ i, 2 * π / 3 * (1 - min (‖u i‖ / 2) 1)) := by
    rw [ENNReal.ofReal_sum_of_nonneg fun i _ => hk i]
    calc ENNReal.ofReal (π * 4 / 3) ≤ nfNu {y : R3 | ‖y‖ = 1} := nfNu_sphere
      _ ≤ ∑ i, nfNu (nfCap (u i)) := (measure_mono hcov).trans (measure_iUnion_fintype_le _ _)
      _ ≤ _ := Finset.sum_le_sum fun i _ => nfNu_cap (u i) (hu i)
  rw [ENNReal.ofReal_le_ofReal_iff (Finset.sum_nonneg fun i _ => hk i), ← Finset.mul_sum] at hle
  nlinarith [pi_pos]

/-- Three vectors of `ℝ³` all have non-positive inner product with some unit vector. -/
private lemma nf_three_halfspaces (u₁ u₂ u₃ : R3) :
    ∃ y : R3, ‖y‖ = 1 ∧ inner ℝ y u₁ ≤ 0 ∧ inner ℝ y u₂ ≤ 0 ∧ inner ℝ y u₃ ≤ 0 := by
  set W : Submodule ℝ R3 := Submodule.span ℝ (Set.range ![u₁, u₂]) with hW
  have hWr : Module.finrank ℝ W ≤ 2 := by
    have h := finrank_range_le_card (R := ℝ) ![u₁, u₂]
    rw [Fintype.card_fin] at h
    exact h
  have hsum := W.finrank_add_finrank_orthogonal
  rw [finrank_euclideanSpace_fin] at hsum
  have hne : Wᗮ ≠ ⊥ := by
    intro hbot
    rw [hbot, finrank_bot] at hsum
    omega
  obtain ⟨q, hq, hq0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
  have h1 : inner ℝ q u₁ = 0 := by
    rw [real_inner_comm]
    exact Submodule.inner_right_of_mem_orthogonal
      (Submodule.subset_span (R := ℝ) (s := Set.range ![u₁, u₂]) ⟨0, rfl⟩ : u₁ ∈ W) hq
  have h2 : inner ℝ q u₂ = 0 := by
    rw [real_inner_comm]
    exact Submodule.inner_right_of_mem_orthogonal
      (Submodule.subset_span (R := ℝ) (s := Set.range ![u₁, u₂]) ⟨1, rfl⟩ : u₂ ∈ W) hq
  have hqn : 0 < ‖q‖ := norm_pos_iff.2 hq0
  rcases le_total (inner ℝ q u₃) 0 with h3 | h3
  · refine ⟨‖q‖⁻¹ • q, norm_smul_inv_norm hq0, ?_, ?_, ?_⟩ <;>
      rw [real_inner_smul_left]
    · rw [h1, mul_zero]
    · rw [h2, mul_zero]
    · exact mul_nonpos_of_nonneg_of_nonpos (inv_nonneg.2 hqn.le) h3
  · refine ⟨-(‖q‖⁻¹ • q), by rw [norm_neg]; exact norm_smul_inv_norm hq0, ?_, ?_, ?_⟩ <;>
      rw [inner_neg_left, real_inner_smul_left]
    · rw [h1, mul_zero, neg_zero]
    · rw [h2, mul_zero, neg_zero]
    · have := mul_nonneg (inv_nonneg.2 hqn.le) h3
      linarith

private lemma nf_three_others (a : Fin 4) :
    ∃ i₁ i₂ i₃ : Fin 4, ∀ i, i ≠ a → i = i₁ ∨ i = i₂ ∨ i = i₃ := by
  revert a; decide

private lemma nf_fourth_aux (a b n : Fin 4) :
    ∃ m : Fin 4, a = b ∨ n = a ∨ n = b ∨ ∀ i, i = a ∨ i = b ∨ i = n ∨ i = m := by
  revert a b n; decide

private lemma nf_fourth (a b n : Fin 4) (hab : a ≠ b) (hna : n ≠ a) (hnb : n ≠ b) :
    ∃ m : Fin 4, ∀ i, i = a ∨ i = b ∨ i = n ∨ i = m := by
  obtain ⟨m, hm⟩ := nf_fourth_aux a b n
  rcases hm with h | h | h | h
  · exact absurd h hab
  · exact absurd h hna
  · exact absurd h hnb
  · exact ⟨m, h⟩

/-! ### The covering argument

Throughout, `e i` is the point that the `i`-th motion sends to the origin, `g i` its rotation,
and `P i` the `i`-th piece of the ball. The hypothesis `NfCov c` says that every point `c + y` of
the unit ball around `c` lies in the preimage of some piece: it lies within distance `1` of `e i`
and the motion sends it into `P i`. -/

/-- The covering property of the unit ball around `c`. -/
private def NfCov (e : Fin 4 → R3) (g : Fin 4 → SO3) (P : Fin 4 → Set R3) (c : R3) : Prop :=
  ∀ y : R3, ‖y‖ ≤ 1 → ∃ i, ‖y - (e i - c)‖ ≤ 1 ∧ rotate (g i) (y - (e i - c)) ∈ P i

/-- If `a` is centred at `c` and the point `y` of the sphere is not in `P a`, then the rotated
point `g a⁻¹ y` of the sphere around `c` is reached by another piece. -/
private lemma nf_one {e : Fin 4 → R3} {g : Fin 4 → SO3} {P : Fin 4 → Set R3} {c : R3}
    (H : NfCov e g P c) {a : Fin 4} (ha : e a = c) {y : R3} (hy : ‖y‖ = 1) (hya : y ∉ P a) :
    ∃ i, i ≠ a ∧ ‖rotate (g a)⁻¹ y - (e i - c)‖ ≤ 1 ∧
      rotate (g i) (rotate (g a)⁻¹ y - (e i - c)) ∈ P i := by
  obtain ⟨i, hi1, hi2⟩ := H (rotate (g a)⁻¹ y) (by rw [nf_rotate_norm, hy])
  refine ⟨i, ?_, hi1, hi2⟩
  rintro rfl
  rw [ha, sub_self, sub_zero, nf_rotate_rotate_inv] at hi2
  exact hya hi2

/-- No piece centred at `c`, while some piece is centred at `c'`: the sphere around `c` would be
covered by three caps, each inside an open hemisphere. -/
private lemma nf_case_hemi {e : Fin 4 → R3} {g : Fin 4 → SO3} {P : Fin 4 → Set R3} {c c' : R3}
    (hc : 2 < ‖c' - c‖) (H : NfCov e g P c) (hnone : ∀ i, e i ≠ c) {a : Fin 4} (ha : e a = c') :
    False := by
  obtain ⟨i₁, i₂, i₃, hi⟩ := nf_three_others a
  obtain ⟨y, hy, h1, h2, h3⟩ := nf_three_halfspaces (e i₁ - c) (e i₂ - c) (e i₃ - c)
  obtain ⟨i, hi1, -⟩ := H y hy.le
  by_cases hia : i = a
  · subst hia
    rw [ha] at hi1
    exact absurd hi1 (not_le.2 (nf_far hy.le hc))
  have hneg : inner ℝ y (e i - c) ≤ 0 := by
    rcases hi i hia with rfl | rfl | rfl
    · exact h1
    · exact h2
    · exact h3
  have hpos : 0 < ‖e i - c‖ := norm_pos_iff.2 (sub_ne_zero.2 (hnone i))
  have hsq : ‖y - (e i - c)‖ ^ 2 ≤ 1 := by nlinarith [norm_nonneg (y - (e i - c))]
  rw [norm_sub_sq_real, hy] at hsq
  nlinarith

/-- No piece is centred at either centre: both spheres are covered by the caps of all four
pieces, and the heights are too large. -/
private lemma nf_case_none {e : Fin 4 → R3} {g : Fin 4 → SO3} {P : Fin 4 → Set R3} {c c' : R3}
    (hc : 2 < ‖c - c'‖) (H : NfCov e g P c) (H' : NfCov e g P c') (h1 : ∀ i, e i ≠ c)
    (h2 : ∀ i, e i ≠ c') : False := by
  have b1 := nf_measure_bound (fun i => e i - c) (fun i => sub_ne_zero.2 (h1 i))
    (fun y hy => (H y hy.le).imp fun _ h => h.1)
  have b2 := nf_measure_bound (fun i => e i - c') (fun i => sub_ne_zero.2 (h2 i))
    (fun y hy => (H' y hy.le).imp fun _ h => h.1)
  simp only [Fin.sum_univ_four] at b1 b2
  have := nf_heights hc (h1 0) (h2 0)
  have := nf_heights hc (h1 1) (h2 1)
  have := nf_heights hc (h1 2) (h2 2)
  have := nf_heights hc (h1 3) (h2 3)
  linarith

/-- Every piece is centred at one of the two centres: the two centres themselves would both come
from the centre of the ball, which lies in only one piece. -/
private lemma nf_case_centres {e : Fin 4 → R3} {g : Fin 4 → SO3} {P : Fin 4 → Set R3} {c c' : R3}
    (hP : Pairwise fun i j => Disjoint (P i) (P j))
    (hc : 2 < ‖c - c'‖) (H : NfCov e g P c) (H' : NfCov e g P c')
    (hall : ∀ i, e i = c ∨ e i = c') : False := by
  have hcc : c ≠ c' := by
    intro h
    rw [h, sub_self, norm_zero] at hc
    norm_num at hc
  have hc' : 2 < ‖c' - c‖ := by rwa [norm_sub_rev]
  obtain ⟨i, hi1, hi2⟩ := H 0 (by simp)
  obtain ⟨j, hj1, hj2⟩ := H' 0 (by simp)
  have hei : e i = c := by
    rcases hall i with h | h
    · exact h
    · rw [h] at hi1
      exact absurd hi1 (not_le.2 (nf_far (by simp) hc'))
  have hej : e j = c' := by
    rcases hall j with h | h
    · rw [h] at hj1
      exact absurd hj1 (not_le.2 (nf_far (by simp) hc))
    · exact h
  rw [hei, sub_self, sub_zero] at hi2
  rw [hej, sub_self, sub_zero] at hj2
  have h0 : rotate (g i) (0 : R3) = 0 := by simp [rotate]
  have h0' : rotate (g j) (0 : R3) = 0 := by simp [rotate]
  rw [h0] at hi2
  rw [h0'] at hj2
  have hij : i ≠ j := by
    rintro rfl
    exact hcc (hei.symm.trans hej)
  exact Set.disjoint_left.1 (hP hij) hi2 hj2

/-- One piece `a` centred at `c`, one piece `b` centred at `c'`, and two uncentred pieces `m`
and `n`: every point of the sphere lies in one of four caps, whose heights are too large. -/
private lemma nf_case_one_one {e : Fin 4 → R3} {g : Fin 4 → SO3} {P : Fin 4 → Set R3} {c c' : R3}
    (hP : Pairwise fun i j => Disjoint (P i) (P j))
    (hc : 2 < ‖c - c'‖) (H : NfCov e g P c) (H' : NfCov e g P c')
    {a b m n : Fin 4} (ha : e a = c) (hb : e b = c') (hm : e m ≠ c) (hm' : e m ≠ c')
    (hn : e n ≠ c) (hn' : e n ≠ c') (hall : ∀ i, i = a ∨ i = b ∨ i = n ∨ i = m) : False := by
  have hc' : 2 < ‖c' - c‖ := by rwa [norm_sub_rev]
  have hab : a ≠ b := by
    rintro rfl
    rw [ha] at hb
    rw [hb, sub_self, norm_zero] at hc
    norm_num at hc
  let u : Fin 4 → R3 := ![rotate (g a) (e m - c), rotate (g a) (e n - c),
    rotate (g b) (e m - c'), rotate (g b) (e n - c')]
  have hu : ∀ i, u i ≠ 0 := by
    intro i
    fin_cases i
    exacts [nf_rot_ne _ (sub_ne_zero.2 hm), nf_rot_ne _ (sub_ne_zero.2 hn),
      nf_rot_ne _ (sub_ne_zero.2 hm'), nf_rot_ne _ (sub_ne_zero.2 hn')]
  have hcov : ∀ y : R3, ‖y‖ = 1 → ∃ i, ‖y - u i‖ ≤ 1 := by
    intro y hy
    by_cases hya : y ∈ P a
    · have hyb : y ∉ P b := fun h => Set.disjoint_left.1 (hP hab) hya h
      obtain ⟨i, hib, hi1, -⟩ := nf_one H' hb hy hyb
      have key : ‖y - rotate (g b) (e i - c')‖ ≤ 1 := by
        rw [← nf_rotate_rotate_inv (g b) y, nf_rotate_dist]
        exact hi1
      rcases hall i with rfl | rfl | rfl | rfl
      · rw [ha] at hi1
        exact absurd hi1 (not_le.2 (nf_far (by rw [nf_rotate_norm, hy]) hc))
      · exact absurd rfl hib
      · exact ⟨3, key⟩
      · exact ⟨2, key⟩
    · obtain ⟨i, hia, hi1, -⟩ := nf_one H ha hy hya
      have key : ‖y - rotate (g a) (e i - c)‖ ≤ 1 := by
        rw [← nf_rotate_rotate_inv (g a) y, nf_rotate_dist]
        exact hi1
      rcases hall i with rfl | rfl | rfl | rfl
      · exact absurd rfl hia
      · rw [hb] at hi1
        exact absurd hi1 (not_le.2 (nf_far (by rw [nf_rotate_norm, hy]) hc'))
      · exact ⟨1, key⟩
      · exact ⟨0, key⟩
  have hb := nf_measure_bound u hu hcov
  have n0 : ‖u 0‖ = ‖e m - c‖ := nf_rotate_norm (g a) (e m - c)
  have n1 : ‖u 1‖ = ‖e n - c‖ := nf_rotate_norm (g a) (e n - c)
  have n2 : ‖u 2‖ = ‖e m - c'‖ := nf_rotate_norm (g b) (e m - c')
  have n3 : ‖u 3‖ = ‖e n - c'‖ := nf_rotate_norm (g b) (e n - c')
  rw [Fin.sum_univ_four, n0, n1, n2, n3] at hb
  have := nf_heights hc hm hm'
  have := nf_heights hc hn hn'
  linarith

/-- Two pieces `a` and `m` centred at `c`, one piece `b` centred at `c'`, and one uncentred piece
`n`: every point of the sphere lies in one of three caps, whose heights are too large. -/
private lemma nf_case_two_one {e : Fin 4 → R3} {g : Fin 4 → SO3} {P : Fin 4 → Set R3} {c c' : R3}
    (hP : Pairwise fun i j => Disjoint (P i) (P j))
    (hc : 2 < ‖c - c'‖) (H : NfCov e g P c) (H' : NfCov e g P c')
    {a b m n : Fin 4} (ha : e a = c) (hb : e b = c') (hm : e m = c)
    (hn : e n ≠ c) (hn' : e n ≠ c') (hall : ∀ i, i = a ∨ i = b ∨ i = n ∨ i = m) : False := by
  have hc' : 2 < ‖c' - c‖ := by rwa [norm_sub_rev]
  have hab : a ≠ b := by
    rintro rfl
    rw [ha] at hb
    rw [hb, sub_self, norm_zero] at hc
    norm_num at hc
  have hmb : m ≠ b := by
    rintro rfl
    rw [hm] at hb
    rw [hb, sub_self, norm_zero] at hc
    norm_num at hc
  -- Points of the sphere outside `P b` lie in the cap of `n` seen from `c'`, rotated by `g b`.
  have hQ : ∀ w : R3, ‖w‖ = 1 → w ∉ P b → ‖w - rotate (g b) (e n - c')‖ ≤ 1 := by
    intro w hw hwb
    obtain ⟨i, hib, hi1, -⟩ := nf_one H' hb hw hwb
    have key : ‖w - rotate (g b) (e i - c')‖ ≤ 1 := by
      rw [← nf_rotate_rotate_inv (g b) w, nf_rotate_dist]
      exact hi1
    rcases hall i with rfl | rfl | rfl | rfl
    · rw [ha] at hi1
      exact absurd hi1 (not_le.2 (nf_far (by rw [nf_rotate_norm, hw]) hc))
    · exact absurd rfl hib
    · exact key
    · rw [hm] at hi1
      exact absurd hi1 (not_le.2 (nf_far (by rw [nf_rotate_norm, hw]) hc))
  let u : Fin 3 → R3 := ![rotate (g a) (e n - c), rotate (g b) (e n - c'),
    rotate (g a) (rotate (g m)⁻¹ (rotate (g b) (e n - c')))]
  have hu : ∀ i, u i ≠ 0 := by
    intro i
    fin_cases i
    exacts [nf_rot_ne _ (sub_ne_zero.2 hn), nf_rot_ne _ (sub_ne_zero.2 hn'),
      nf_rot_ne _ (nf_rot_ne _ (nf_rot_ne _ (sub_ne_zero.2 hn')))]
  have hcov : ∀ y : R3, ‖y‖ = 1 → ∃ i, ‖y - u i‖ ≤ 1 := by
    intro y hy
    by_cases hyb : y ∈ P b
    · have hya : y ∉ P a := fun h => Set.disjoint_left.1 (hP hab) h hyb
      obtain ⟨i, hia, hi1, hi2⟩ := nf_one H ha hy hya
      rcases hall i with rfl | rfl | rfl | rfl
      · exact absurd rfl hia
      · rw [hb] at hi1
        exact absurd hi1 (not_le.2 (nf_far (by rw [nf_rotate_norm, hy]) hc'))
      · refine ⟨0, ?_⟩
        show ‖y - rotate (g a) (e i - c)‖ ≤ 1
        rw [← nf_rotate_rotate_inv (g a) y, nf_rotate_dist]
        exact hi1
      · rw [hm, sub_self, sub_zero] at hi2
        set w := rotate (g i) (rotate (g a)⁻¹ y) with hw
        have hwn : ‖w‖ = 1 := by rw [hw, nf_rotate_norm, nf_rotate_norm, hy]
        have hwb : w ∉ P b := fun h => Set.disjoint_left.1 (hP hmb) hi2 h
        refine ⟨2, ?_⟩
        show ‖y - rotate (g a) (rotate (g i)⁻¹ (rotate (g b) (e n - c')))‖ ≤ 1
        have hy' : y = rotate (g a) (rotate (g i)⁻¹ w) := by
          rw [hw, nf_rotate_inv_rotate, nf_rotate_rotate_inv]
        rw [hy', nf_rotate_dist, ← nf_rotate_sub, nf_rotate_norm]
        exact hQ w hwn hwb
    · exact ⟨1, hQ y hy hyb⟩
  have hb3 := nf_measure_bound u hu hcov
  have n0 : ‖u 0‖ = ‖e n - c‖ := nf_rotate_norm (g a) (e n - c)
  have n1 : ‖u 1‖ = ‖e n - c'‖ := nf_rotate_norm (g b) (e n - c')
  have n2 : ‖u 2‖ = ‖e n - c'‖ := by
    show ‖rotate (g a) (rotate (g m)⁻¹ (rotate (g b) (e n - c')))‖ = _
    rw [nf_rotate_norm, nf_rotate_norm, nf_rotate_norm]
  rw [Fin.sum_univ_three, n0, n1, n2] at hb3
  have := nf_heights hc hn hn'
  have := nf_kappa_le (e n - c')
  linarith

/-- The abstract form of the theorem: four pieces cannot cover the unit balls around two centres
more than `2` apart in the required way. -/
private lemma nf_core {e : Fin 4 → R3} {g : Fin 4 → SO3} {P : Fin 4 → Set R3} {c₁ c₂ : R3}
    (hP : Pairwise fun i j => Disjoint (P i) (P j))
    (hc : 2 < ‖c₁ - c₂‖) (H₁ : NfCov e g P c₁) (H₂ : NfCov e g P c₂) : False := by
  have hc' : 2 < ‖c₂ - c₁‖ := by rwa [norm_sub_rev]
  by_cases h1 : ∃ a, e a = c₁ <;> by_cases h2 : ∃ b, e b = c₂
  · obtain ⟨a, ha⟩ := h1
    obtain ⟨b, hb⟩ := h2
    by_cases hN : ∃ n, e n ≠ c₁ ∧ e n ≠ c₂
    · obtain ⟨n, hn1, hn2⟩ := hN
      have hab : a ≠ b := by
        rintro rfl
        rw [ha] at hb
        rw [hb, sub_self, norm_zero] at hc
        norm_num at hc
      have hna : n ≠ a := by rintro rfl; exact hn1 ha
      have hnb : n ≠ b := by rintro rfl; exact hn2 hb
      obtain ⟨m, hall⟩ := nf_fourth a b n hab hna hnb
      by_cases hm1 : e m = c₁
      · exact nf_case_two_one hP hc H₁ H₂ ha hb hm1 hn1 hn2 hall
      · by_cases hm2 : e m = c₂
        · refine nf_case_two_one hP hc' H₂ H₁ hb ha hm2 hn2 hn1 ?_
          intro i
          rcases hall i with h | h | h | h
          · exact Or.inr (Or.inl h)
          · exact Or.inl h
          · exact Or.inr (Or.inr (Or.inl h))
          · exact Or.inr (Or.inr (Or.inr h))
        · exact nf_case_one_one hP hc H₁ H₂ ha hb hm1 hm2 hn1 hn2 hall
    · push Not at hN
      refine nf_case_centres hP hc H₁ H₂ fun i => ?_
      by_cases h : e i = c₁
      · exact Or.inl h
      · exact Or.inr (hN i h)
  · push Not at h2
    obtain ⟨a, ha⟩ := h1
    exact nf_case_hemi hc H₂ h2 ha
  · push Not at h1
    obtain ⟨b, hb⟩ := h2
    exact nf_case_hemi hc' H₁ h1 hb
  · push Not at h1 h2
    exact nf_case_none hc H₁ H₂ h1 h2

/-- Halbeisen 7.S.not_four_pieces. The solid unit ball is not equidecomposable, using at most four pieces,
with any figure consisting of two disjoint congruent copies of itself. new (the statement of the item,
rendered through the glossary's `EquidecomposableWith` and `IsTwoDisjointCopies`). -/
theorem closedBall_not_equidecomposableWith_four_two_copies :
    ∀ D : Set R3, IsTwoDisjointCopies (Metric.closedBall (0 : R3) 1) D →
      ¬ EquidecomposableWith 4 (Metric.closedBall (0 : R3) 1) D := by
  intro D hD hE
  obtain ⟨A₁, A₂, hdisj, rfl, ⟨r₁, c₁, hA₁⟩, ⟨r₂, c₂, hA₂⟩⟩ := hD
  obtain ⟨P, P', hP, hPU, -, hP'U, hcong⟩ := hE
  choose g v hgv using hcong
  let e : Fin 4 → R3 := fun i => rotate (g i)⁻¹ (-(v i))
  -- Every point within distance `1` of the centre of a copy lies in that copy.
  have hin : ∀ (r : SO3) (c : R3) (A : Set R3),
      A = (fun x => rotate r x + c) '' closedBall 0 1 → ∀ y : R3, ‖y‖ ≤ 1 → c + y ∈ A := by
    rintro r c A rfl y hy
    refine ⟨rotate r⁻¹ y, ?_, ?_⟩
    · rw [mem_closedBall, dist_zero_right, nf_rotate_norm]
      exact hy
    · simp only [nf_rotate_rotate_inv]
      exact add_comm _ _
  -- Each copy is covered by the preimages of the pieces.
  have hcov : ∀ (r : SO3) (c : R3) (A : Set R3),
      A = (fun x => rotate r x + c) '' closedBall 0 1 → A ⊆ A₁ ∪ A₂ → NfCov e g P c := by
    intro r c A hA hsub y hy
    have hx : c + y ∈ ⋃ i, P' i := by
      rw [hP'U]
      exact hsub (hin r c A hA y hy)
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    have hmem : rotate (g i) (c + y) + v i ∈ P i := by
      rw [hgv i]
      exact ⟨_, hi, rfl⟩
    have hre : rotate (g i) (e i) = -(v i) := nf_rotate_rotate_inv _ _
    have heq : rotate (g i) (c + y) + v i = rotate (g i) (y - (e i - c)) := by
      rw [nf_rotate_sub, nf_rotate_sub, hre, nf_rotate_add]
      abel
    rw [heq] at hmem
    refine ⟨i, ?_, hmem⟩
    have hPB : P i ⊆ closedBall 0 1 := hPU ▸ subset_iUnion P i
    have := hPB hmem
    rwa [mem_closedBall, dist_zero_right, nf_rotate_norm] at this
  -- The two copies are disjoint unit balls, so their centres are more than `2` apart.
  have hdist : 2 < ‖c₁ - c₂‖ := by
    by_contra hle
    push Not at hle
    have h1 : c₁ + (1 / 2 : ℝ) • (c₂ - c₁) ∈ A₁ := hin r₁ c₁ A₁ hA₁ _ (by
      rw [norm_smul, norm_sub_rev]
      norm_num
      linarith)
    have h2 : c₂ + (1 / 2 : ℝ) • (c₁ - c₂) ∈ A₂ := hin r₂ c₂ A₂ hA₂ _ (by
      rw [norm_smul]
      norm_num
      linarith)
    have heq : c₂ + (1 / 2 : ℝ) • (c₁ - c₂) = c₁ + (1 / 2 : ℝ) • (c₂ - c₁) := by module
    rw [heq] at h2
    exact Set.disjoint_left.1 hdisj h1 h2
  exact nf_core hP hdist (hcov r₁ c₁ A₁ hA₁ subset_union_left)
    (hcov r₂ c₂ A₂ hA₂ subset_union_right)

end Halbeisen

end S_not_four_pieces

section S_no_volume_function

/-!
## Halbeisen 7.S.no_volume_function: there is no volume function on all subsets of ℝ³

The item concludes that no volume function can be defined on all subsets of three-dimensional space. Its
justification is that a unit ball is equidecomposable with two disjoint unit balls, which the book proves
as Robinson's decomposition (7.S.robinson_two_balls); that fact is not a hypothesis of the statement and
is used in the proof. The proof: a volume function is additive over finitely many pairwise disjoint pieces,
so it takes equal values on equidecomposable figures; applied to the ball and to two disjoint congruent copies
of it, this gives `μ(B₁) = 2 μ(B₁)`, hence `μ(B₁) = 0`, contradicting positivity on the ball.

The statement says that no total function `μ` from
the subsets of `ℝ³` to the reals satisfies `IsVolumeFunction` (the glossary's definition of a volume
function, 7.D.volume_function), which is the book's reading of "μ is not defined for all subsets". No
degenerate-case hypothesis is added.

The item's aside that the same conclusion follows from Hausdorff's result is not formalized as a separate
claim: it is a remark pointing to the Hausdorff partition of the sphere and is not stated here.
-/

namespace Halbeisen

/-- A volume function is additive over a finite family of pairwise disjoint sets: the measure of a finite
union of pairwise disjoint pieces is the sum of their measures. Proved by induction on the index set. -/
private lemma volume_biUnion_finset {μ : Set R3 → ℝ} (h0 : μ ∅ = 0)
    (hadd : ∀ X Y : Set R3, Disjoint X Y → μ (X ∪ Y) = μ X + μ Y) {ι : Type} [DecidableEq ι]
    (P : ι → Set R3) (hP : Pairwise (fun i j => Disjoint (P i) (P j))) (s : Finset ι) :
    μ (⋃ i ∈ s, P i) = ∑ i ∈ s, μ (P i) := by
  induction s using Finset.induction_on with
  | empty => simpa using h0
  | insert a s ha ih =>
    have hdisj : Disjoint (P a) (⋃ i ∈ s, P i) := by
      rw [Set.disjoint_iUnion₂_right]
      intro i hi
      exact hP (fun h => ha (by rw [h]; exact hi))
    rw [Finset.set_biUnion_insert, Finset.sum_insert ha, hadd _ _ hdisj, ih]

/-- The measure of a union of a finite family of pairwise disjoint sets indexed by `Fin n` is the sum
of the measures of the pieces. -/
private lemma volume_iUnion_fin {μ : Set R3 → ℝ} (h0 : μ ∅ = 0)
    (hadd : ∀ X Y : Set R3, Disjoint X Y → μ (X ∪ Y) = μ X + μ Y) {n : ℕ}
    (P : Fin n → Set R3) (hP : Pairwise (fun i j => Disjoint (P i) (P j))) :
    μ (⋃ i, P i) = ∑ i, μ (P i) := by
  have h := volume_biUnion_finset h0 hadd P hP Finset.univ
  simpa using h

/-- Two disjoint copies of the closed unit ball exist: the ball itself together with its translate by
`3` along the first coordinate axis, which is congruent to the ball (the rotation is the identity). The
translate is at distance `3 > 2` from the origin, so it misses the closed unit ball. -/
private lemma exists_two_disjoint_copies_ball :
    ∃ D : Set R3, IsTwoDisjointCopies (Metric.closedBall (0 : R3) 1) D := by
  refine ⟨Metric.closedBall (0 : R3) 1 ∪
      ((fun x => rotate (1 : SO3) x + EuclideanSpace.single (0 : Fin 3) (3 : ℝ)) ''
        Metric.closedBall (0 : R3) 1), Metric.closedBall (0 : R3) 1,
    ((fun x => rotate (1 : SO3) x + EuclideanSpace.single (0 : Fin 3) (3 : ℝ)) ''
        Metric.closedBall (0 : R3) 1), ?_, rfl, ⟨1, 0, by simp [rotate_one]⟩,
    ⟨1, EuclideanSpace.single (0 : Fin 3) (3 : ℝ), rfl⟩⟩
  rw [Set.disjoint_left]
  rintro y hy ⟨x, hx, rfl⟩
  simp only [Metric.mem_closedBall, dist_zero_right, rotate_one] at hy hx
  have hv : ‖EuclideanSpace.single (0 : Fin 3) (3 : ℝ)‖ = 3 := by simp
  have h3 := norm_sub_le (x + EuclideanSpace.single (0 : Fin 3) (3 : ℝ)) x
  have e : x + EuclideanSpace.single (0 : Fin 3) (3 : ℝ) - x =
      EuclideanSpace.single (0 : Fin 3) (3 : ℝ) := by
    abel
  rw [e, hv] at h3
  linarith

/-- Halbeisen 7.S.no_volume_function. No function `μ` on all subsets of `ℝ³` is a volume function. -/
theorem not_exists_isVolumeFunction : ¬ ∃ μ : Set R3 → ℝ, IsVolumeFunction μ := by
  rintro ⟨μ, hnn, h0, hpos, hadd, hcong⟩
  obtain ⟨D, hD⟩ := exists_two_disjoint_copies_ball
  obtain ⟨P, P', hPd, hPu, hP'd, hP'u, hpieces⟩ := robinson_two_balls D hD
  have hsplit : μ (Metric.closedBall (0 : R3) 1) = μ D := by
    rw [← hPu, ← hP'u, volume_iUnion_fin h0 hadd P hPd, volume_iUnion_fin h0 hadd P' hP'd]
    exact Finset.sum_congr rfl fun i _ => hcong _ _ (hpieces i)
  have hdouble : μ D = μ (Metric.closedBall (0 : R3) 1) + μ (Metric.closedBall (0 : R3) 1) := by
    obtain ⟨A₁, A₂, hdisj, hDeq, h1, h2⟩ := hD
    rw [hDeq, hadd A₁ A₂ hdisj, hcong _ _ h1, hcong _ _ h2]
  linarith

end Halbeisen

end S_no_volume_function

section S_banach_tarski_notes

/-!
## Halbeisen 7.S.banach_tarski_notes: the Banach–Tarski equidecomposability results

The notes record a result of Banach and Tarski from 1924, which the book cites without proof: any two
bounded subsets of Euclidean space of dimension three or more, each having interior points, are
equidecomposable. The book also draws the corollary for the unit ball `B₁` and a figure `B₁ ⊔ B₁` made of
two disjoint copies of it.

The general claim is `Cited.banach_tarski_bounded_equidecomposable`, with boundedness given by
`Bornology.IsBounded`, interior points by `(interior A).Nonempty`, and equidecomposability by the glossary's
`Equidecomposable` on `EuclideanSpace ℝ (Fin d)`. The corollary is `Cited.banach_tarski_ball_two_copies`,
stated in `ℝ³` (the glossary's `R3`) with the closed unit ball as `B₁`. The figure `B₁ ⊔ B₁` is not
exhibited by the book, only described as two disjoint copies of `B₁`, so the corollary is stated for every
set `D` satisfying `IsTwoDisjointCopies`; see the reading choice recorded for this item. Both claims are
cited, so each is a `Prop`-valued definition rather than a theorem. No degenerate case is excluded, no
hypothesis is added beyond those the book states, and no part of the item is deferred.
-/

namespace Halbeisen

/-- Halbeisen 7.S.banach_tarski_notes (cited, not proved in the book). For every dimension `d ≥ 3`, any two
bounded subsets of `ℝ^d` that each have interior points are equidecomposable. -/
def Cited.banach_tarski_bounded_equidecomposable : Prop :=
  ∀ d : ℕ, 3 ≤ d → ∀ A A' : Set (EuclideanSpace ℝ (Fin d)),
    Bornology.IsBounded A → Bornology.IsBounded A' →
      (interior A).Nonempty → (interior A').Nonempty → Equidecomposable A A'

/-- Halbeisen 7.S.banach_tarski_notes (cited, not proved in the book). In `ℝ³`, the closed unit ball `B₁` is
equidecomposable with every set `D` that is two disjoint congruent copies of `B₁`. This is the special case
`A = B₁`, `A' = B₁ ⊔ B₁` of the general claim, with `B₁ ⊔ B₁` read as any such `D`. -/
def Cited.banach_tarski_ball_two_copies : Prop :=
  ∀ D : Set R3, IsTwoDisjointCopies (Metric.closedBall (0 : R3) 1) D →
    Equidecomposable (Metric.closedBall (0 : R3) 1) D

end Halbeisen

end S_banach_tarski_notes

section RR047

/-!
## Halbeisen, Related Result 47: smaller by finite decomposition for intervals and discs

This file records the claims of the Related Result on von Neumann's comparison of sets by finite decomposition.
The comparison is not in the glossary, and only this item uses it, so both notions are local definitions here:
`MetricallySmaller A B` asks for a bijection from `B` onto `A` that strictly shrinks the distance between any two
distinct points of `B`, and `SmallerByFiniteDecomposition A B` asks for a common number `n` of pieces, with each
piece of `A` metrically smaller than the piece of `B` with the same index. Pieces may be empty, as partitions of
sets usually allow. The two claims are von Neumann's theorem for intervals of the real line and Sierpiński's
two-dimensional analogue for discs, both stated for distinct sets, as the book's phrase "every other" requires.

Two degenerate cases are excluded by hypothesis, which the book leaves implicit. For a point or the empty set the
literal claim is false: a one-point set cannot be smaller by finite decomposition than an interval with more than
one point, and the empty set cannot be smaller than any nonempty set. So intervals are required to contain at
least two points, and discs to have positive radius.

Two readings are fixed by the statement, each recorded as a difference from the literal text. First, the claim
about intervals is restricted to bounded intervals. Read with unbounded intervals it is false: if the whole line or
a ray were smaller by finite decomposition than a bounded interval, each of its pieces would have diameter at most
the diameter of the corresponding piece of that bounded interval, so finitely many pieces could not cover it.
Second, the book's word "disc" is not qualified, so the claim about discs covers both open
and closed discs, with each disc given by its centre and a positive radius. Both claims are cited results of the
book, not proved here, and nothing in this file is proved.
-/

namespace Halbeisen

open Set

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 47 (local notion). In a metric space, a set `A` is metrically smaller than a set
`B` when some bijection from `B` onto `A` strictly decreases the distance between any two distinct points of `B`. -/
def MetricallySmaller {X : Type u} [MetricSpace X] (A B : Set X) : Prop :=
  ∃ f : B → A, Function.Bijective f ∧
    ∀ x y : B, x ≠ y → dist (f x : X) (f y : X) < dist (x : X) (y : X)

-- LOCAL DEF
/-- Halbeisen, Related Result 47 (local notion). A set `A` is smaller than a set `B` by finite decomposition when
there is a positive number `n` and partitions of both sets into `n` pieces, indexed by `Fin n`, such that the
piece of `A` with each index is metrically smaller than the piece of `B` with the same index. -/
def SmallerByFiniteDecomposition {X : Type u} [MetricSpace X] (A B : Set X) : Prop :=
  ∃ n : ℕ, 0 < n ∧ ∃ A' B' : Fin n → Set X,
    Pairwise (Function.onFun Disjoint A') ∧ (⋃ i, A' i) = A ∧
    Pairwise (Function.onFun Disjoint B') ∧ (⋃ i, B' i) = B ∧
    ∀ i, MetricallySmaller (A' i) (B' i)

/-- Halbeisen, Related Result 47, von Neumann's result for the real line. Any two distinct bounded intervals of the
real line, each containing at least two points, are such that the first is smaller by finite decomposition than
the second. The hypotheses that each interval has two points and is bounded are added (see the module docstring:
the boundedness is a difference from the literal text, which is false for unbounded intervals). -/
def RelatedResult.interval_smaller_by_finite_decomposition : Prop :=
  ∀ I J : Set ℝ, I.OrdConnected → J.OrdConnected → I.Nontrivial → J.Nontrivial →
    Bornology.IsBounded I → Bornology.IsBounded J → I ≠ J →
    SmallerByFiniteDecomposition I J

/-- Halbeisen, Related Result 47, Sierpiński's analogue in the Euclidean plane. Any two distinct discs of positive
radius, each open or closed, are such that the first is smaller by finite decomposition than the second. The
positivity of the radii is added for the degenerate cases (see the module docstring). -/
def RelatedResult.disc_smaller_by_finite_decomposition : Prop :=
  ∀ D D' : Set (EuclideanSpace ℝ (Fin 2)),
    (∃ (c : EuclideanSpace ℝ (Fin 2)) (r : ℝ), 0 < r ∧
      (D = Metric.closedBall c r ∨ D = Metric.ball c r)) →
    (∃ (c : EuclideanSpace ℝ (Fin 2)) (r : ℝ), 0 < r ∧
      (D' = Metric.closedBall c r ∨ D' = Metric.ball c r)) →
    D ≠ D' → SmallerByFiniteDecomposition D D'

end Halbeisen

end RR047

section RR048

/-!
## Halbeisen, Related Result 48: limits of decomposability

This file records the claims of the Related Result on the limits of decomposability in the plane. It has three
claims, each stated as a proposition with no proof: the existence of a finitely additive, congruence-invariant
measure on all subsets of the plane that extends Lebesgue measure; the consequence that equidecomposable
Lebesgue measurable plane figures have equal area; and the consequence that the closed unit disc is not
equidecomposable with two disjoint congruent copies of itself. The plane is `EuclideanSpace ℝ (Fin 2)`, and
the measure takes values in `ENNReal`, so that it may be infinite on unbounded sets. Congruence is the
glossary's notion, which uses rotations and translations only. The Related Result's two remarks about
the Axiom of Choice and about models of set theory are metamathematical and are not stated here.
-/

namespace Halbeisen

open Set

/-- Halbeisen, Related Result 48. Banach's theorem: there is a finitely additive measure on all subsets of the
plane that agrees with Lebesgue measure on the Lebesgue measurable sets and gives congruent sets equal
measure. Here the measure is a function with values in `ENNReal`. -/
def RelatedResult.banach_congruence_invariant_measure : Prop :=
  ∃ m : Set (EuclideanSpace ℝ (Fin 2)) → ENNReal,
    (∀ A : Set (EuclideanSpace ℝ (Fin 2)), IsLebesgueMeasurable A → m A = MeasureTheory.volume A) ∧
    (∀ A B : Set (EuclideanSpace ℝ (Fin 2)), Disjoint A B → m (A ∪ B) = m A + m B) ∧
    (∀ A B : Set (EuclideanSpace ℝ (Fin 2)), IsCongruent A B → m A = m B)

/-- Halbeisen, Related Result 48. Consequence of the existence of such a measure: if two Lebesgue measurable
plane figures are equidecomposable, then they have the same Lebesgue measure. -/
def RelatedResult.lebesgue_measure_invariant_under_equidecomposition : Prop :=
  ∀ A A' : Set (EuclideanSpace ℝ (Fin 2)), IsLebesgueMeasurable A → IsLebesgueMeasurable A' →
    Equidecomposable A A' → MeasureTheory.volume A = MeasureTheory.volume A'

/-- Halbeisen, Related Result 48. The closed unit disc in the plane is not equidecomposable with any figure
consisting of two disjoint congruent copies of itself. -/
def RelatedResult.unit_disc_not_equidecomposable_with_two_copies : Prop :=
  ∀ D : Set (EuclideanSpace ℝ (Fin 2)),
    IsTwoDisjointCopies (Metric.closedBall (0 : EuclideanSpace ℝ (Fin 2)) 1) D →
      ¬ Equidecomposable (Metric.closedBall (0 : EuclideanSpace ℝ (Fin 2)) 1) D

end Halbeisen

end RR048

section RR049

/-!
## Halbeisen, Related Result 49: squaring the disc

This file translates the claims of Related Result 49 of Chapter 7. The first claim is that no two
unit discs can be made from one unit disc by congruences, the planar counterpart of the doubling of
the ball. The glossary's `IsTwoDisjointCopies` and `Equidecomposable` express it, with the unit disc
as the closed ball of radius one in the plane. The second claim is Laczkovich's theorem: every disc is
equidecomposable with a square of the same area, using translations only. The glossary has no
translation-only notion, so `EquidecomposableByTranslations` is a local definition here, with the
pieces of one figure moved onto the pieces of the other by translations. A square is a figure
congruent to a closed axis-parallel square `squareOfSide s` of side `s > 0`; this is local too.

The remarks on the method of the cited construction (its reliance on choice, and the rough count of
its pieces) are not mathematical claims about the statement, so they are recorded as deferred and not
formalised. The first claim leans on the earlier Related Result 48, which concerns the same
non-equidecomposability of a disc and two discs; here it is restated in the form used by the book.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Two figures of `ℝ^d` are equidecomposable by translations when each is cut into finitely many
pieces, pairwise disjoint on each side, and the pieces of the first are translates of the corresponding
pieces of the second. Local to Related Result 49; the glossary's `Equidecomposable` allows rotations as
well. -/
def EquidecomposableByTranslations {d : ℕ} (A A' : Set (EuclideanSpace ℝ (Fin d))) : Prop :=
  ∃ n : ℕ, 0 < n ∧ ∃ P P' : Fin n → Set (EuclideanSpace ℝ (Fin d)),
    ∃ v : Fin n → EuclideanSpace ℝ (Fin d),
      Pairwise (fun i j => Disjoint (P i) (P j)) ∧ (⋃ i, P i) = A ∧
      Pairwise (fun i j => Disjoint (P' i) (P' j)) ∧ (⋃ i, P' i) = A' ∧
      ∀ i, P' i = (fun x => x + v i) '' P i

-- LOCAL DEF
/-- The closed axis-parallel square of side `s` in the plane, with corner at the origin. Local to
Related Result 49; a square of side `s` is any figure congruent to it. -/
def squareOfSide (s : ℝ) : Set (EuclideanSpace ℝ (Fin 2)) :=
  {x | ∀ i : Fin 2, 0 ≤ (WithLp.ofLp x) i ∧ (WithLp.ofLp x) i ≤ s}

/-- Halbeisen, Related Result 49, first claim. No two unit discs can be made from one unit disc: the
closed unit disc `D₁` of the plane is not equidecomposable with any figure that is the union of two
disjoint copies of `D₁`. This is the book's remark that there is no planar analogue of Robinson's
decomposition, stated in the form the book uses. Stated, not proved. -/
def RelatedResult.no_two_unit_discs_from_one_unit_disc : Prop :=
  ¬ ∃ D : Set (EuclideanSpace ℝ (Fin 2)),
    IsTwoDisjointCopies (Metric.closedBall (0 : EuclideanSpace ℝ (Fin 2)) 1) D ∧
      Equidecomposable (Metric.closedBall (0 : EuclideanSpace ℝ (Fin 2)) 1) D

/-- Halbeisen, Related Result 49, second claim (Laczkovich). Every disc, here a closed disc of positive
radius, is equidecomposable by translations with some square of the same area, that is, a figure
congruent to a square of positive side whose Lebesgue measure equals that of the disc. The book's
construction is not formalised. Stated, not proved. -/
def RelatedResult.disc_equidecomposable_by_translations_with_square : Prop :=
  ∀ (c : EuclideanSpace ℝ (Fin 2)) (r : ℝ), 0 < r →
    ∃ Q : Set (EuclideanSpace ℝ (Fin 2)),
      (∃ s : ℝ, 0 < s ∧ IsCongruent Q (squareOfSide s)) ∧
        MeasureTheory.volume Q = MeasureTheory.volume (Metric.closedBall c r) ∧
        EquidecomposableByTranslations (Metric.closedBall c r) Q

end Halbeisen

end RR049
