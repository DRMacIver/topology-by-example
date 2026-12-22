/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Manifolds of covering dimension at most one

A chart of dimension at least two contains a closed square, which has covering dimension two. So
the charts of a manifold of covering dimension at most one have dimension zero or one.

## Main statements

* `LocalModels.charts_real_of_dimAtMostOne`: a manifold of covering dimension at most one is
  discrete or locally homeomorphic to the real line.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology unitInterval

namespace TopologyByExample.LocalModels

variable {X : Type*} [TopologicalSpace X]

private theorem isOpen_singleton_of_at {x : X} (h : At x (Fin 0 → ℝ)) : IsOpen ({x} : Set X) := by
  obtain ⟨e, he⟩ := h
  convert e.open_source
  exact Subset.antisymm (singleton_subset_iff.mpr he)
    fun y hy ↦ e.injOn hy he (Subsingleton.elim _ _)

private theorem not_dimAtMostOne [T2Space X] {n : ℕ} {x : X} (h : At x (Fin (n + 2) → ℝ)) :
    ¬ DimAtMostOneSpace X := by
  intro hX
  obtain ⟨e, he⟩ := h
  obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.mp e.open_target _ (e.map_source he)
  let q (z : I × I) : Fin (n + 2) → ℝ := Fin.cons (z.1 : ℝ) (Fin.cons (z.2 : ℝ) 0)
  let g (z : I × I) : Fin (n + 2) → ℝ := e x + (r / 2) • q z
  have hq : Continuous q := by
    refine continuous_pi fun i ↦ ?_
    refine Fin.cases ?_ (fun i ↦ Fin.cases ?_ (fun i ↦ ?_) i) i
    · simpa [q] using (by fun_prop : Continuous fun z : I × I ↦ (z.1 : ℝ))
    · simpa [q] using (by fun_prop : Continuous fun z : I × I ↦ (z.2 : ℝ))
    · simpa [q] using continuous_const
  have hg : Continuous g := by unfold g; fun_prop
  have hi : Function.Injective g := fun z w h ↦ by
    have h' (i : Fin (n + 2)) := congrFun (smul_right_injective _ (half_pos hr).ne'
      (add_left_cancel h)) i
    exact Prod.ext (Subtype.ext (by simpa [q] using h' 0))
      (Subtype.ext (by simpa [q] using h' 1))
  have ht (z : I × I) : g z ∈ e.target := by
    refine hb ?_
    rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul,
      Real.norm_of_nonneg (half_pos hr).le]
    refine (mul_le_of_le_one_right (half_pos hr).le ?_).trans_lt (half_lt_self hr)
    refine (pi_norm_le_iff_of_nonneg zero_le_one).mpr fun i ↦ ?_
    refine Fin.cases ?_ (fun i ↦ Fin.cases ?_ (fun i ↦ ?_) i) i
    · simpa [q, abs_of_nonneg z.1.prop.1] using z.1.prop.2
    · simpa [q, abs_of_nonneg z.2.prop.1] using z.2.prop.2
    · simp [q]
  have hc : Continuous (e.symm ∘ g) := e.continuousOn_symm.comp_continuous hg ht
  have hj : Function.Injective (e.symm ∘ g) := fun z w h ↦ hi (e.symm.injOn (ht z) (ht w) h)
  exact PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
    (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding (hc.isClosedEmbedding hj))

/-- A manifold of covering dimension at most one that is not discrete is locally homeomorphic to
the real line. -/
theorem charts_real_of_dimAtMostOne (hX : Manifold false X) [DimAtMostOneSpace X]
    (hd : ¬ DiscreteTopology X) : Charts X ℝ := by
  obtain ⟨⟨n, hn⟩, _, -⟩ := hX
  simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn
  match n with
  | 0 => exact absurd (discreteTopology_iff_isOpen_singleton.mpr
      fun x ↦ isOpen_singleton_of_at (hn x)) hd
  | 1 => exact ⟨fun x ↦ (hn x).change (Homeomorph.funUnique (Fin 1) ℝ)⟩
  | n + 2 =>
    refine absurd (discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_) hd
    exact (not_dimAtMostOne (hn x) inferInstance).elim

end TopologyByExample.LocalModels
