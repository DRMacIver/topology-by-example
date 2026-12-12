/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Homotopy.HomotopyGroup
public import TopologyByExample.Theorems.HurewiczSingKan

/-!
# Cubes, simplices and null homotopies

The map from the cube `Iⁿ⁺¹` to the simplex `Δⁿ⁺¹` with coordinates
`(1 - t₀, t₀ (1 - t₁), t₀ t₁ (1 - t₂), …, t₀ ⋯ tₙ)` is a continuous surjection that sends a
point to the boundary of the simplex exactly when the point lies on the boundary of the cube,
and is injective on the interior of the cube. Hence every map of the cube that is constant on its
boundary factors through a map of the simplex that is constant on its boundary.

If such a map `φ` of the simplex is a face of an `(n + 2)`-simplex `τ` whose other faces, but
one, are constant, then the cube map is null-homotopic relative to the boundary: the homotopy
slides along `τ` from the face `φ` to the adjacent constant face.

## Main results

* `TopologyByExample.CubeSimplex.exists_factor`: a generalized loop factors through a map of the
  simplex that is constant on the boundary.
* `TopologyByExample.CubeSimplex.homotopic_const`: such a loop is null-homotopic when its simplex
  is the face of a simplex whose other faces, but one adjacent face, are constant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Convexity Topology Topology.Homotopy unitInterval
open TopologyByExample.SingKan

namespace TopologyByExample.CubeSimplex

variable {n : ℕ}

section CubeToSimplex

/-- The cube coordinates, extended by zero. -/
noncomputable def ext0 (t : Fin (n + 1) → I) (l : ℕ) : ℝ :=
  if h : l < n + 1 then (t ⟨l, h⟩ : ℝ) else 0

theorem ext0_nonneg (t : Fin (n + 1) → I) (l : ℕ) : 0 ≤ ext0 t l := by
  unfold ext0
  split_ifs
  exacts [unitInterval.nonneg _, le_rfl]

theorem ext0_le_one (t : Fin (n + 1) → I) (l : ℕ) : ext0 t l ≤ 1 := by
  unfold ext0
  split_ifs
  exacts [unitInterval.le_one _, zero_le_one]

theorem continuous_ext0 (l : ℕ) : Continuous fun t : Fin (n + 1) → I ↦ ext0 t l := by
  unfold ext0
  split_ifs
  · exact continuous_subtypeVal.comp (continuous_apply _)
  · exact continuous_const

/-- The product of the first `k` cube coordinates. -/
noncomputable def prodTo (t : Fin (n + 1) → I) (k : ℕ) : ℝ :=
  ∏ l ∈ Finset.range k, ext0 t l

theorem prodTo_zero (t : Fin (n + 1) → I) : prodTo t 0 = 1 := by simp [prodTo]

theorem prodTo_succ (t : Fin (n + 1) → I) (k : ℕ) :
    prodTo t (k + 1) = prodTo t k * ext0 t k := Finset.prod_range_succ _ _

theorem prodTo_nonneg (t : Fin (n + 1) → I) (k : ℕ) : 0 ≤ prodTo t k :=
  Finset.prod_nonneg fun l _ ↦ ext0_nonneg t l

theorem prodTo_last (t : Fin (n + 1) → I) : prodTo t (n + 2) = 0 := by
  rw [prodTo_succ]
  simp [ext0]

theorem continuous_prodTo (k : ℕ) : Continuous fun t : Fin (n + 1) → I ↦ prodTo t k :=
  continuous_finsetProd _ fun l _ ↦ continuous_ext0 l

/-- The map from the cube onto the simplex. -/
noncomputable def cubeToSimplex (t : Fin (n + 1) → I) : StdSimplex ℝ (Fin (n + 2)) :=
  mkPoint (fun k ↦ prodTo t k - prodTo t (k + 1))
    (fun k ↦ by
      rw [prodTo_succ, sub_nonneg]
      exact mul_le_of_le_one_right (prodTo_nonneg t k) (ext0_le_one t k))
    (by
      rw [Fin.sum_univ_eq_sum_range (fun k ↦ prodTo t k - prodTo t (k + 1)),
        Finset.sum_range_sub', prodTo_zero, prodTo_last, sub_zero])

theorem cubeToSimplex_weights (t : Fin (n + 1) → I) (k : Fin (n + 2)) :
    (cubeToSimplex t).weights k = prodTo t k - prodTo t (k + 1) :=
  mkPoint_weights _ _ _ k

theorem continuous_cubeToSimplex : Continuous (cubeToSimplex (n := n)) :=
  continuous_of_weights fun k ↦ by
    simp only [cubeToSimplex_weights]
    exact (continuous_prodTo _).sub (continuous_prodTo _)

/-- A boundary point of the cube goes to the boundary of the simplex. -/
theorem exists_weights_eq_zero {t : Fin (n + 1) → I} (ht : t ∈ Cube.boundary (Fin (n + 1))) :
    ∃ k, (cubeToSimplex t).weights k = 0 := by
  obtain ⟨l, hl | hl⟩ := ht
  · refine ⟨l.succ, ?_⟩
    have h0 : ext0 t l = 0 := by simp [ext0, l.isLt, hl]
    rw [cubeToSimplex_weights, Fin.val_succ, prodTo_succ t (l + 1), prodTo_succ t l, h0]
    ring
  · refine ⟨l.castSucc, ?_⟩
    have h1 : ext0 t l = 1 := by simp [ext0, l.isLt, hl]
    rw [cubeToSimplex_weights, Fin.val_castSucc, prodTo_succ, h1]
    ring

/-- Off the boundary of the cube the partial products are positive. -/
theorem prodTo_pos {t : Fin (n + 1) → I} (ht : t ∉ Cube.boundary (Fin (n + 1))) {k : ℕ}
    (hk : k ≤ n + 1) : 0 < prodTo t k := by
  refine Finset.prod_pos fun l hl ↦ ?_
  have hl' : l < n + 1 := by have := Finset.mem_range.mp hl; omega
  have h0 : (t ⟨l, hl'⟩ : ℝ) ≠ 0 := fun h ↦ ht ⟨⟨l, hl'⟩, Or.inl (Subtype.ext h)⟩
  simpa [ext0, hl'] using lt_of_le_of_ne (unitInterval.nonneg (t ⟨l, hl'⟩)) (Ne.symm h0)

theorem prodTo_eq_of_eq {t t' : Fin (n + 1) → I} (h : cubeToSimplex t = cubeToSimplex t')
    {k : ℕ} (hk : k ≤ n + 2) : prodTo t k = prodTo t' k := by
  induction k with
  | zero => rw [prodTo_zero, prodTo_zero]
  | succ k ih =>
    have hw := congrArg (fun w ↦ w.weights ⟨k, by omega⟩) h
    simp only [cubeToSimplex_weights] at hw
    linarith [ih (by omega)]

/-- The map from the cube to the simplex is injective off the boundary of the cube. -/
theorem eq_of_cubeToSimplex_eq {t t' : Fin (n + 1) → I} (h : cubeToSimplex t = cubeToSimplex t')
    (ht : t ∉ Cube.boundary (Fin (n + 1))) : t = t' := by
  funext l
  apply Subtype.ext
  have hp := prodTo_pos ht (k := l) (by omega)
  have q0 := prodTo_eq_of_eq h (k := l) (by omega)
  have q1 := prodTo_eq_of_eq h (k := l + 1) (by omega)
  have e : prodTo t l * ext0 t l = prodTo t l * ext0 t' l := by
    rw [← prodTo_succ, q1, prodTo_succ, ← q0]
  have : ext0 t l = ext0 t' l := mul_left_cancel₀ hp.ne' e
  simpa [ext0, l.isLt] using this

/-- The tail mass `1 - (w₀ + ⋯ + w_{k-1})` of a point of the simplex. -/
noncomputable def tail (w : StdSimplex ℝ (Fin (n + 2))) (k : ℕ) : ℝ :=
  1 - ∑ j ∈ Finset.range k, if h : j < n + 2 then w.weights ⟨j, h⟩ else 0

theorem sum_range_weights (w : StdSimplex ℝ (Fin (n + 2))) :
    ∑ j ∈ Finset.range (n + 2), (if h : j < n + 2 then w.weights ⟨j, h⟩ else 0) = 1 := by
  rw [← sum_weights w, ← Fin.sum_univ_eq_sum_range]
  simp

theorem tail_succ (w : StdSimplex ℝ (Fin (n + 2))) (k : ℕ) :
    tail w (k + 1) = tail w k - if h : k < n + 2 then w.weights ⟨k, h⟩ else 0 := by
  rw [tail, tail, Finset.sum_range_succ]
  ring

theorem tail_nonneg (w : StdSimplex ℝ (Fin (n + 2))) (k : ℕ) : 0 ≤ tail w k := by
  rw [tail, sub_nonneg]
  have hs := sum_range_weights w
  rcases le_total k (n + 2) with hk | hk
  · calc _ ≤ ∑ j ∈ Finset.range (n + 2), if h : j < n + 2 then w.weights ⟨j, h⟩ else 0 :=
          Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_subset_range.mpr hk)
            fun j _ _ ↦ by split_ifs <;> simp
      _ = 1 := hs
  · refine le_of_eq (Eq.trans ?_ hs)
    refine (Finset.sum_subset (Finset.range_subset_range.mpr hk) fun j _ hj ↦ ?_).symm
    simp only [Finset.mem_range] at hj
    simp [hj]

theorem tail_succ_le (w : StdSimplex ℝ (Fin (n + 2))) (k : ℕ) : tail w (k + 1) ≤ tail w k := by
  rw [tail_succ, sub_le_self_iff]
  split_ifs <;> simp

theorem tail_last (w : StdSimplex ℝ (Fin (n + 2))) : tail w (n + 2) = 0 := by
  rw [tail, sub_eq_zero]
  exact (sum_range_weights w).symm

/-- A preimage of a point of the simplex in the cube. -/
noncomputable def simplexToCube (w : StdSimplex ℝ (Fin (n + 2))) : Fin (n + 1) → I :=
  fun l ↦ ⟨tail w (l + 1) / tail w l,
    div_nonneg (tail_nonneg w _) (tail_nonneg w _),
    div_le_one_of_le₀ (tail_succ_le w l) (tail_nonneg w l)⟩

theorem prodTo_simplexToCube (w : StdSimplex ℝ (Fin (n + 2))) {k : ℕ} (hk : k ≤ n + 1) :
    prodTo (simplexToCube w) k = tail w k := by
  induction k with
  | zero => simp [prodTo_zero, tail]
  | succ k ih =>
    rw [prodTo_succ, ih (by omega)]
    have hk' : k < n + 1 := by omega
    simp only [ext0, hk', ↓reduceDIte, simplexToCube]
    by_cases h0 : tail w k = 0
    · have := tail_succ_le w k
      have := tail_nonneg w (k + 1)
      rw [h0, zero_mul]
      linarith
    · field_simp

theorem cubeToSimplex_simplexToCube (w : StdSimplex ℝ (Fin (n + 2))) :
    cubeToSimplex (simplexToCube w) = w := by
  have hP : ∀ k, k ≤ n + 2 → prodTo (simplexToCube w) k = tail w k := by
    intro k hk
    rcases Nat.lt_or_ge k (n + 2) with h | h
    · exact prodTo_simplexToCube w (by omega)
    · obtain rfl : k = n + 2 := by omega
      rw [prodTo_last, tail_last]
  refine ext_weights fun k ↦ ?_
  rw [cubeToSimplex_weights, hP _ (by omega), hP _ (by omega), tail_succ]
  simp [k.isLt]

theorem surjective_cubeToSimplex : Function.Surjective (cubeToSimplex (n := n)) :=
  fun w ↦ ⟨simplexToCube w, cubeToSimplex_simplexToCube w⟩

instance (m : ℕ) : T2Space (StdSimplex ℝ (Fin m)) :=
  (StdSimplex.isEmbedding_toFun_comp_weights (R := ℝ) (Fin m)).t2Space

theorem isQuotientMap_cubeToSimplex : IsQuotientMap (cubeToSimplex (n := n)) :=
  .of_surjective_continuous surjective_cubeToSimplex continuous_cubeToSimplex

/-- A point of the cube goes to the boundary of the simplex exactly when it lies on the boundary
of the cube. -/
theorem mem_boundary_of_weights_eq_zero {t : Fin (n + 1) → I} {k : Fin (n + 2)}
    (hk : (cubeToSimplex t).weights k = 0) : t ∈ Cube.boundary (Fin (n + 1)) := by
  by_contra ht
  have h1 := prodTo_pos ht (k := k) (by omega)
  rw [cubeToSimplex_weights, prodTo_succ, sub_eq_zero] at hk
  have h2 : ext0 t k = 1 := by
    have := mul_left_cancel₀ h1.ne' (hk.symm.trans (mul_one _).symm)
    exact this
  have hk' : (k : ℕ) < n + 1 := by
    by_contra hk'
    simp [ext0, hk'] at h2
  exact ht ⟨⟨k, hk'⟩, Or.inr (Subtype.ext (by simpa [ext0, hk'] using h2))⟩

end CubeToSimplex

section Factor

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- Every generalized loop factors through a map of the simplex that is constant on its
boundary. -/
theorem exists_factor (γ : Ω^ (Fin (n + 1)) X x) :
    ∃ φ : C(StdSimplex ℝ (Fin (n + 2)), X), (∀ t, φ (cubeToSimplex t) = γ t) ∧
      ∀ w : StdSimplex ℝ (Fin (n + 2)), ∀ k, w.weights k = 0 → φ w = x := by
  let c : C(Fin (n + 1) → I, StdSimplex ℝ (Fin (n + 2))) :=
    ⟨cubeToSimplex, continuous_cubeToSimplex⟩
  have hq : IsQuotientMap c := isQuotientMap_cubeToSimplex
  have hf : Function.FactorsThrough γ.val c := by
    intro t t' h
    by_cases ht : t ∈ Cube.boundary (Fin (n + 1))
    · by_cases ht' : t' ∈ Cube.boundary (Fin (n + 1))
      · rw [γ.property t ht, γ.property t' ht']
      · rw [eq_of_cubeToSimplex_eq h.symm ht']
    · rw [eq_of_cubeToSimplex_eq h ht]
  have hl : ∀ t, hq.lift γ.val hf (cubeToSimplex t) = γ t :=
    fun t ↦ DFunLike.congr_fun (hq.lift_comp γ.val hf) t
  refine ⟨hq.lift γ.val hf, hl, fun w k hw ↦ ?_⟩
  obtain ⟨t, rfl⟩ := surjective_cubeToSimplex w
  rw [hl t]
  exact γ.property t (mem_boundary_of_weights_eq_zero hw)

end Factor

section Homotopy

variable {X : Type*} [TopologicalSpace X] {x : X}

theorem succAbove_castSucc_eq_succAbove_succ {i k : Fin (n + 2)} (hk : k ≠ i) :
    i.castSucc.succAbove k = i.succ.succAbove k := by
  rw [Fin.ne_iff_vne] at hk
  simp only [Fin.ext_iff, Fin.succAbove, Fin.lt_def, Fin.val_castSucc, Fin.val_succ]
  split_ifs <;> simp_all <;> omega

/-- The segment from the `i.castSucc`-th face of a point to its `i.succ`-th face. -/
noncomputable def slide (i : Fin (n + 2)) (w : StdSimplex ℝ (Fin (n + 2))) (s : I) :
    StdSimplex ℝ (Fin (n + 3)) :=
  mkPoint (fun l ↦ (1 - s) * (face i.castSucc w).weights l + s * (face i.succ w).weights l)
    (fun l ↦ add_nonneg (mul_nonneg (by simp [unitInterval.le_one s]) (StdSimplex.weights_nonneg _))
      (mul_nonneg (unitInterval.nonneg s) (StdSimplex.weights_nonneg _)))
    (by
      rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, sum_weights, sum_weights]
      ring)

theorem slide_weights (i : Fin (n + 2)) (w : StdSimplex ℝ (Fin (n + 2))) (s : I) (l) :
    (slide i w s).weights l =
      (1 - s) * (face i.castSucc w).weights l + s * (face i.succ w).weights l :=
  mkPoint_weights _ _ _ l

theorem continuous_slide (i : Fin (n + 2)) :
    Continuous fun p : I × StdSimplex ℝ (Fin (n + 2)) ↦ slide i p.2 p.1 :=
  continuous_of_weights fun l ↦ by
    simp only [slide_weights]
    have h1 : Continuous fun p : I × StdSimplex ℝ (Fin (n + 2)) ↦
        (face i.castSucc p.2).weights l :=
      (StdSimplex.continuous_weights_apply ℝ l).comp
        ((StdSimplex.continuous_map ℝ _).comp continuous_snd)
    have h2 : Continuous fun p : I × StdSimplex ℝ (Fin (n + 2)) ↦
        (face i.succ p.2).weights l :=
      (StdSimplex.continuous_weights_apply ℝ l).comp
        ((StdSimplex.continuous_map ℝ _).comp continuous_snd)
    have hs : Continuous fun p : I × StdSimplex ℝ (Fin (n + 2)) ↦ (p.1 : ℝ) :=
      continuous_subtypeVal.comp continuous_fst
    exact ((continuous_const.sub hs).mul h1).add (hs.mul h2)

theorem slide_zero (i : Fin (n + 2)) (w : StdSimplex ℝ (Fin (n + 2))) :
    slide i w 0 = face i.castSucc w :=
  ext_weights fun l ↦ by simp [slide_weights]

theorem slide_one (i : Fin (n + 2)) (w : StdSimplex ℝ (Fin (n + 2))) :
    slide i w 1 = face i.succ w :=
  ext_weights fun l ↦ by simp [slide_weights]

/-- If a point lies on the boundary, the segment stays on a face other than the
`i.castSucc`-th. -/
theorem exists_slide_weights_eq_zero (i : Fin (n + 2)) {w : StdSimplex ℝ (Fin (n + 2))}
    {k : Fin (n + 2)} (hk : w.weights k = 0) (s : I) :
    ∃ j, j ≠ i.castSucc ∧ (slide i w s).weights j = 0 := by
  by_cases hki : k = i
  · subst hki
    refine ⟨k.succ, Fin.castSucc_lt_succ.ne', ?_⟩
    rw [slide_weights, face_weights_self, ← Fin.succAbove_castSucc_self, face_weights_succAbove,
      hk]
    ring
  · refine ⟨i.castSucc.succAbove k, Fin.succAbove_ne _ _, ?_⟩
    rw [slide_weights, face_weights_succAbove, succAbove_castSucc_eq_succAbove_succ hki,
      face_weights_succAbove, hk]
    ring

/-- A map of the simplex is constant on a point of a face on which it is constant. -/
theorem apply_eq_of_weights_eq_zero {m : ℕ} {τ : C(StdSimplex ℝ (Fin (m + 2)), X)}
    {j : Fin (m + 2)} (hτ : ∀ z, τ (face j z) = x) {y : StdSimplex ℝ (Fin (m + 2))}
    (hy : y.weights j = 0) : τ y = x := by
  rw [← face_proj j hy, hτ]

/-- A generalized loop that factors through a face `φ` of a simplex `τ` whose other faces, but
the next one, are constant, is null-homotopic relative to the boundary. -/
theorem homotopic_const (γ : Ω^ (Fin (n + 1)) X x) (φ : C(StdSimplex ℝ (Fin (n + 2)), X))
    (hφ : ∀ t, φ (cubeToSimplex t) = γ t) (i : Fin (n + 2)) (τ : C(StdSimplex ℝ (Fin (n + 3)), X))
    (hτi : ∀ z, τ (face i.castSucc z) = φ z)
    (hτ : ∀ j, j ≠ i.castSucc → ∀ z, τ (face j z) = x) :
    GenLoop.Homotopic γ GenLoop.const := by
  let F : C(I × (Fin (n + 1) → I), X) :=
    ⟨fun p ↦ τ (slide i (cubeToSimplex p.2) p.1),
      τ.continuous.comp ((continuous_slide i).comp
        (continuous_fst.prodMk (continuous_cubeToSimplex.comp continuous_snd)))⟩
  refine ⟨{
    toFun := F
    continuous_toFun := F.continuous
    map_zero_left := fun t ↦ by
      change τ (slide i (cubeToSimplex t) 0) = γ t
      rw [slide_zero, hτi, hφ]
    map_one_left := fun t ↦ by
      change τ (slide i (cubeToSimplex t) 1) = x
      rw [slide_one, hτ _ Fin.castSucc_lt_succ.ne']
    prop' := fun s t ht ↦ ?_ }⟩
  change τ (slide i (cubeToSimplex t) s) = γ t
  rw [show γ t = x from γ.property t ht]
  obtain ⟨k, hk⟩ := exists_weights_eq_zero ht
  obtain ⟨j, hj, hz⟩ := exists_slide_weights_eq_zero i hk s
  exact apply_eq_of_weights_eq_zero (hτ j hj) hz

end Homotopy

end TopologyByExample.CubeSimplex
