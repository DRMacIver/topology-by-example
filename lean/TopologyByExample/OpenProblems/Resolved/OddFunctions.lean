/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.Tactic

/-!
# Odd functions on a space with a free involution

A compact metrizable space of covering dimension at most `d` with a free involution has `2 (d + 1)`
odd real functions without a common zero. For the proof we take functions which are supported in the
members of a finite open cover of order `d + 1` whose members are disjoint from their images, and we
combine them with the powers of different numbers.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OrbitZeros

/-- Odd functions without a common zero. -/
theorem exists_odd {X : Type*} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X] {d : ℕ}
    (h : CoveringDimLe d X) {σ : X → X} (hσ : Continuous σ) (h2 : ∀ x, σ (σ x) = x)
    (hne : ∀ x, σ x ≠ x) : ∃ u : Fin (2 * (d + 1)) → C(X, ℝ), (∀ i x, u i (σ x) = -u i x) ∧
      ∀ x, ∃ i, u i x ≠ 0 := by
  classical
  let := metrizableSpaceMetric X
  have hW (x : X) : ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ ∀ y ∈ W, σ y ∉ W := by
    obtain ⟨U, V, hU, hV, hxU, hxV, hUV⟩ := t2_separation (hne x).symm
    exact ⟨U ∩ σ ⁻¹' V, hU.inter (hV.preimage hσ), ⟨hxU, hxV⟩,
      fun y hy hy' ↦ disjoint_left.1 hUV hy'.1 hy.2⟩
  choose W hWo hxW hWσ using hW
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover W hWo fun x _ ↦ mem_iUnion.2 ⟨x, hxW x⟩
  obtain ⟨m, V, hV, hVc, hVn⟩ := h t.card (fun i ↦ W (t.equivFin.symm i)) (fun i ↦ hWo _) (by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (ht (mem_univ x))
    exact mem_iUnion.2 ⟨t.equivFin ⟨y, hy⟩, by rwa [Equiv.symm_apply_apply]⟩)
  have hVσ (j : Fin m) (x : X) (hx : x ∈ V j) : σ x ∉ V j := by
    obtain ⟨i, hi⟩ := (hV j).2
    exact fun hx' ↦ hWσ _ x (hi hx) (hi hx')
  let φ (j : Fin m) (x : X) : ℝ := Metric.infDist x (V j)ᶜ
  have hφc (j : Fin m) : Continuous (φ j) := Metric.continuous_infDist_pt _
  have hφ (j : Fin m) (x : X) : 0 < φ j x ↔ x ∈ V j := by
    have h1 : ((V j)ᶜ).Nonempty := by
      by_cases hx : x ∈ V j
      · exact ⟨σ x, hVσ j x hx⟩
      · exact ⟨x, hx⟩
    rw [← (hV j).1.isClosed_compl.notMem_iff_infDist_pos h1, notMem_compl_iff]
  have hφ0 (j : Fin m) (x : X) (hx : x ∉ V j) : φ j x = 0 :=
    le_antisymm (not_lt.1 fun h1 ↦ hx ((hφ j x).1 h1)) Metric.infDist_nonneg
  let c (x : X) (j : Fin m) : ℝ := φ j x - φ j (σ x)
  let u (i : Fin (2 * (d + 1))) : C(X, ℝ) :=
    ⟨fun x ↦ ∑ j, c x j * (j.val : ℝ) ^ i.val, by
      refine continuous_finsetSum _ fun j _ ↦ Continuous.mul ?_ continuous_const
      exact (hφc j).sub ((hφc j).comp hσ)⟩
  refine ⟨u, fun i x ↦ ?_, fun x ↦ ?_⟩
  · change ∑ j, (φ j (σ x) - φ j (σ (σ x))) * (j.val : ℝ) ^ i.val =
      -∑ j, (φ j x - φ j (σ x)) * (j.val : ℝ) ^ i.val
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    rw [h2]
    ring
  by_contra! hu
  let J : Finset (Fin m) := Finset.univ.filter fun j ↦ x ∈ V j ∨ σ x ∈ V j
  have hJ : J.card ≤ 2 * (d + 1) := by
    have h3 (y : X) : (Finset.univ.filter fun j ↦ y ∈ V j).card ≤ d + 1 := by
      have := hVn y
      rwa [ncard_eq_toFinset_card', toFinset_ofPred] at this
    have h4 : J = (Finset.univ.filter fun j ↦ x ∈ V j) ∪ Finset.univ.filter fun j ↦ σ x ∈ V j :=
      Finset.filter_or _ _ _
    rw [h4]
    exact (Finset.card_union_le _ _).trans (by linarith [h3 x, h3 (σ x)])
  have hc (j : Fin m) (hj : j ∉ J) : c x j = 0 := by
    have h3 : ¬ (x ∈ V j ∨ σ x ∈ V j) := fun h3 ↦ hj (Finset.mem_filter.2 ⟨Finset.mem_univ _, h3⟩)
    rw [not_or] at h3
    change φ j x - φ j (σ x) = 0
    rw [hφ0 j x h3.1, hφ0 j _ h3.2, sub_self]
  let e := J.equivFin.symm
  have hv : (fun a : Fin J.card ↦ c x (e a)) = 0 := by
    refine Matrix.eq_zero_of_forall_pow_sum_mul_pow_eq_zero
      (f := fun a ↦ ((e a).val.val : ℝ)) (fun a b hab ↦ ?_) fun i ↦ ?_
    · exact e.injective (Subtype.ext (Fin.ext (Nat.cast_injective hab)))
    · have h3 : ∑ j, c x j * (j.val : ℝ) ^ i.val = 0 := hu ⟨i.val, i.isLt.trans_le hJ⟩
      rw [← h3, ← Finset.sum_subset (Finset.subset_univ J) fun j _ hj ↦ by rw [hc j hj, zero_mul],
        ← Finset.sum_coe_sort J]
      exact Equiv.sum_comp e fun j : J ↦ c x j * (j.val.val : ℝ) ^ i.val
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hVc.symm.subset (mem_univ x))
  have h3 := congrFun hv (J.equivFin ⟨j, Finset.mem_filter.2 ⟨Finset.mem_univ _, Or.inl hj⟩⟩)
  have h4 : c x j = 0 := by simpa [e] using h3
  have h5 : c x j = φ j x - 0 := congrArg (φ j x - ·) (hφ0 j _ (hVσ j x hj))
  rw [h5, sub_zero] at h4
  exact ((hφ j x).2 hj).ne' h4

end TopologyByExample.OpenProblems.Resolved.OrbitZeros
