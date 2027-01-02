/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.Transversal.Symmetric.Binary
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The transversal dichotomies on the open extension

The original subspace and a singleton cover the extension. At an old
point the test on the singleton is vacuous. At the added point every
set converges.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenExtension

open Alpha

variable {X : Type*} [TopologicalSpace X]

/-- At each old point both local dichotomies agree with those in the original space. -/
theorem transversalAt_some (x : X) :
    (FullAt (some x) ↔ FullAt x) ∧ (PartialAt (some x) ↔ PartialAt x) := by
  let g : Unit → OpenExtension X := fun _ ↦ point
  have hi : Injective g := fun _ _ _ ↦ Subsingleton.elim _ _
  have hg (S : Set Unit) : Converges (some x) (g '' S) ↔ Converges () S :=
    iff_of_true (fun _ _ ↦ ((S.toFinite).image _).sdiff) (fun _ _ ↦ S.toFinite.sdiff)
  have hc (p : OpenExtension X) : p ∈ range some ∨ p ∈ range g := by
    cases p with
    | point => exact .inr ⟨(), rfl⟩
    | coe y => exact .inl (mem_range_self y)
  have hf : FullAt () := fun _ hs ↦ ((hs 0).2.1 (Set.toFinite _)).elim
  have hp : PartialAt () := fun _ hs ↦ ((hs 0).2.1 (Set.toFinite _)).elim
  have he : IsEmbedding (some : X → OpenExtension X) := isEmbedding_some
  exact ⟨(fullAt_iff_binary he.injective hi (converges_image_iff he rfl) hg hc).trans
      (and_iff_left hf),
    (partialAt_iff_binary he.injective hi (converges_image_iff he rfl) hg hc).trans
      (and_iff_left hp)⟩

/-- At the extra point the entire extension is the only neighbourhood. -/
theorem transversalAt_point :
    FullAt (point : OpenExtension X) ∧ PartialAt (point : OpenExtension X) := by
  have h : (𝓝 (point : OpenExtension X)).IsCountablyGenerated := by
    rw [nhds_point]
    infer_instance
  exact ⟨(half_iff_two_full.mp (selects_of_countable h)).2,
    (three_iff_four_partial.mp (selects_of_countable h)).2⟩

/-- The open extension preserves and reflects the full transversal dichotomy. -/
theorem fullTransversalDichotomy_iff :
    FullTransversalDichotomy (OpenExtension X) ↔ FullTransversalDichotomy X := by
  refine ⟨fun h ↦ ⟨fun x ↦ (transversalAt_some x).1.mp (h.out _)⟩, fun h ↦ ⟨?_⟩⟩
  intro p
  cases p with
  | point => exact transversalAt_point.1
  | coe x => exact (transversalAt_some x).1.mpr (h.out x)

/-- The open extension preserves and reflects the partial transversal dichotomy. -/
theorem partialTransversalDichotomy_iff :
    PartialTransversalDichotomy (OpenExtension X) ↔ PartialTransversalDichotomy X := by
  refine ⟨fun h ↦ ⟨fun x ↦ (transversalAt_some x).2.mp (h.out _)⟩, fun h ↦ ⟨?_⟩⟩
  intro p
  cases p with
  | point => exact transversalAt_point.2
  | coe x => exact (transversalAt_some x).2.mpr (h.out x)

end TopologyByExample.OpenExtension
