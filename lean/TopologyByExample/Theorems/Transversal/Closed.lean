/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Local
public import TopologyByExample.Operators.SparseTwin001
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The transversal dichotomies on the closed extension

The original subspace omits just one point, so it determines both
dichotomies at its points. The new point is isolated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ClosedExtension

open Alpha

variable {X : Type*} [TopologicalSpace X]

/-- The old subspace determines the two dichotomies at each old point. -/
theorem transversalAt_some (x : X) :
    (FullAt (some x) ↔ FullAt x) ∧ (PartialAt (some x) ↔ PartialAt x) := by
  apply transversalAt_iff_of_embedding isEmbedding_some
  intro A _
  rw [range_some, sdiff_eq, compl_compl]
  exact (finite_singleton point).inter_of_right _

/-- At the extra point there are no infinite converging rows. -/
theorem transversalAt_point :
    FullAt (point : ClosedExtension X) ∧ PartialAt (point : ClosedExtension X) := by
  have h (s : ℕ → Set (ClosedExtension X)) (hs : Rows point s) : False :=
    (hs 0).2.1 (((hs 0).2.2 _ (isOpen_singleton_point.mem_nhds rfl)).of_sdiff
      (finite_singleton _))
  exact ⟨fun s hs ↦ (h s hs).elim, fun s hs ↦ (h s hs).elim⟩

/-- The closed extension preserves and reflects the full transversal dichotomy. -/
theorem fullTransversalDichotomy_iff :
    FullTransversalDichotomy (ClosedExtension X) ↔ FullTransversalDichotomy X := by
  refine ⟨fun h ↦ h.of_embedding isEmbedding_some, fun h ↦ ⟨?_⟩⟩
  intro z
  cases z with
  | point => exact transversalAt_point.1
  | coe x => exact (transversalAt_some x).1.mpr (h.out x)

/-- The closed extension preserves and reflects the partial transversal dichotomy. -/
theorem partialTransversalDichotomy_iff :
    PartialTransversalDichotomy (ClosedExtension X) ↔ PartialTransversalDichotomy X := by
  refine ⟨fun h ↦ h.of_embedding isEmbedding_some, fun h ↦ ⟨?_⟩⟩
  intro z
  cases z with
  | point => exact transversalAt_point.2
  | coe x => exact (transversalAt_some x).2.mpr (h.out x)

end TopologyByExample.ClosedExtension
