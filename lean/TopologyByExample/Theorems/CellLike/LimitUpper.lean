/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ProjectedCover
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# An upper bound on the dimension of an inverse limit

Shrink an open cover at a stage where the complements of
the projected closed sets cover, and pull back the shrinking.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set SequentialInverseLimit Topology TopologicalSpace

namespace Inverse

variable {X : ℕ → Type*} [∀ i, TopologicalSpace (X i)]
  (f : ∀ i, C(X (i + 1), X i))

variable [∀ i, T2Space (X i)] [∀ i, CompactSpace (X i)]

theorem upper {n : ℕ} (h : ∀ i, CoveringDimLe (X i) n) :
    CoveringDimLe (Limit f) n := by
  intro m U ho hc
  rcases isEmpty_or_nonempty (Limit f) with he | he
  · exact ⟨U, ho, fun _ ↦ Subset.rfl, hc, fun x ↦ isEmptyElim x⟩
  have : ∀ i, Nonempty (X i) := fun i ↦ he.map (projection f i)
  obtain ⟨i, V, hv, hv', hs⟩ := projected_cover f U ho hc
  obtain ⟨W, hw, hw', he, hn⟩ := h i m V hv hv'
  refine ⟨fun j ↦ projection f i ⁻¹' W j, fun j ↦ (hw j).preimage (projection f i).continuous,
    fun j ↦ Subset.trans (preimage_mono (hw' j)) (hs j), ?_, fun x ↦ hn _⟩
  rw [← preimage_iUnion, he, preimage_univ]

end Inverse

end TopologyByExample.CellLike
