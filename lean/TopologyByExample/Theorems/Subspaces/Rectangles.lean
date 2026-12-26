/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Module.Cardinality
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.SparseTwin052
public import TopologyByExample.Theorems.SparseTwin004

/-!
# Nested rectangles in the plane, the torus and the square

The possible abscissae on vertical sides and ordinates on horizontal sides
belong to countable sets. This gives a nowhere dense closed subset of the
plane, and thus a locally closed nowhere dense subset in every planar chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Subspaces

open NestedRectangles

private theorem avoid_abs {s : Set ℝ} (hs : s.Countable) : Dense {x : ℝ | |x| ∉ s} := by
  refine ((hs.union (hs.image Neg.neg)).dense_compl ℝ).mono ?_
  intro x hx h
  rcases le_total 0 x with h' | h'
  · exact hx (.inl (by rwa [abs_of_nonneg h'] at h))
  exact hx (.inr ⟨|x|, h, by rw [abs_of_nonpos h', neg_neg]⟩)

/-- The nested rectangles are closed and nowhere dense in the plane. -/
theorem rectangles_plane :
    IsClosedEmbedding (Subtype.val : NestedRectangles → ℝ × ℝ) ∧
      IsNowhereDense nestedRectangles := by
  have hd : Dense nestedRectanglesᶜ := by
    rw [nestedRectangles_eq]
    refine ((avoid_abs countable_widths).prod
      (avoid_abs (countable_range fun n : ℕ ↦ (n : ℝ) + 1))).mono ?_
    exact fun _ hx h ↦ h.elim (fun hv ↦ hx.1 hv.1) (fun hh ↦ hx.2 hh.1)
  refine ⟨isClosed_nestedRectangles.isClosedEmbedding_subtypeVal, ?_⟩
  simpa only [compl_compl] using (isClosed_compl_and_isNowhereDense_compl.mpr
    ⟨isClosed_nestedRectangles.isOpen_compl, hd⟩).2

/-- A planar chart contains a locally closed nowhere dense copy of the nested rectangles. -/
theorem rectangles_chart {X : Type*} [TopologicalSpace X] {e : ℝ × ℝ → X}
    (h : IsOpenEmbedding e) :
    ∃ f : NestedRectangles → X, IsEmbedding f ∧ IsLocallyClosed (range f) ∧
      IsNowhereDense (range f) := by
  refine ⟨e ∘ Subtype.val, h.isEmbedding.comp IsEmbedding.subtypeVal, ?_⟩
  rw [range_comp, Subtype.range_val]
  exact ⟨isClosed_nestedRectangles.isLocallyClosed.image h.isInducing
      h.isOpen_range.isLocallyClosed,
    h.isInducing.isNowhereDense_image rectangles_plane.2⟩

/-- Puncture both circle factors to give an open copy of the plane in the torus. -/
theorem rectangles_torus :
    ∃ f : NestedRectangles → Circle × Circle, IsEmbedding f ∧ IsLocallyClosed (range f) ∧
      IsNowhereDense (range f) := by
  obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
  have he := e.isOpenEmbedding.comp OnePoint.isOpenEmbedding_coe
  exact rectangles_chart (he.prodMap he)

/-- The interior of the closed unit square supplies the same planar chart. -/
theorem rectangles_square :
    ∃ f : NestedRectangles → unitInterval × unitInterval, IsEmbedding f ∧
      IsLocallyClosed (range f) ∧ IsNowhereDense (range f) := by
  have hi : IsOpenEmbedding (inclusion (Ioo_subset_Icc_self : Ioo (0 : ℝ) 1 ⊆ unitInterval)) :=
    .inclusion _ (isOpen_Ioo.preimage continuous_subtypeVal)
  have he := hi.comp (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one).symm.isOpenEmbedding
  exact rectangles_chart (he.prodMap he)

end TopologyByExample.Subspaces
