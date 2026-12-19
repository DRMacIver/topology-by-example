/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.WeaklyLindelof
import Mathlib.Tactic.TypeStar

/-!
# Disjoint neighbourhoods in normal weakly Lindelöf spaces

Separating a closed discrete set from the complement of its disjoint open expansion
gives a cover in which each member of the expansion is needed even for density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.WeaklyLindelofSpace

/-- A normal weakly Lindelöf collectionwise Hausdorff space has countable extent. -/
theorem countableExtent_of_normal {X : Type*} [TopologicalSpace X] [NormalSpace X]
    [WeaklyLindelofSpace X] [CollectionwiseHausdorffSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_iff.mpr
  intro D hc hd
  obtain ⟨U, ho, hm, hp⟩ := CollectionwiseHausdorffSpace.expand D hc hd
  have hsub : D ⊆ ⋃ i, U i := fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hm _⟩
  obtain ⟨V, W, hv, hw, hvd, hwd, hvw⟩ := normal_separation hc (isOpen_iUnion ho).isClosed_compl
    (disjoint_compl_right.mono_left hsub)
  obtain rfl | ⟨x, hx⟩ := D.eq_empty_or_nonempty
  · exact countable_empty
  have hcov (y : X) : ∃ i, y ∈ U i ∪ W := by
    by_cases hy : y ∈ ⋃ i, U i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hy
      exact ⟨i, .inl hi⟩
    · exact ⟨⟨x, hx⟩, .inr (hwd hy)⟩
  obtain ⟨s, hs, hden⟩ := elim (fun i ↦ U i ∪ W) (fun i ↦ (ho i).union hw) hcov
  refine (hs.image Subtype.val).mono fun d h ↦ ?_
  let i : D := ⟨d, h⟩
  obtain ⟨z, ⟨hz, hzv⟩, hz'⟩ :=
    hden.inter_open_nonempty _ ((ho i).inter hv) ⟨d, hm i, hvd h⟩
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp hz'
  have he : i = j := by
    by_contra hne
    exact hzj.elim (disjoint_left.mp (hp hne) hz) (disjoint_left.mp hvw hzv)
  exact ⟨i, he.symm ▸ hj, rfl⟩

end TopologyByExample.WeaklyLindelofSpace
