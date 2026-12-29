/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactHulls.Evaluation
import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.Tactic

/-!
# Testing continuity on a compact separable subgroup

A function determined by countably many coordinates factors through
a compact metrizable image. A countable dense subset of that image
lifts to generators of a closed separable subgroup. The subgroup
projects onto the whole image, so continuity can be tested there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactHulls

variable {Y Z : Type} [CommGroup Y] [TopologicalSpace Y] [IsTopologicalGroup Y]
  [CompactSpace Y] [TopologicalSpace Z] [T2Space Z]

omit [CompactSpace Y] in
private theorem separable_generated (s : Set Y) (hs : s.Countable) :
    SeparableSpace (Subgroup.closure s).topologicalClosure := by
  have := hs.to_subtype
  let H := Subgroup.closure s
  have hc : (H : Set Y).Countable := by
    rw [show H = _ from FreeGroup.closure_eq_range s, MonoidHom.coe_range]
    exact countable_range _
  have := hc.to_subtype
  exact ((denseRange_inclusion_iff (show (H : Set Y) ⊆ H.topologicalClosure from
    H.le_topologicalClosure)).mpr (Subset.refl _)).separableSpace (continuous_inclusion _)

/-- A separable compact subgroup with unchanged projection. -/
theorem matching_projection [SecondCountableTopology Z] (q : Y → Z) (hq : Continuous q) :
    ∃ L : Subgroup Y, CompactSpace L ∧ SeparableSpace L ∧
      ∀ y, ∃ a : L, q a.val = q y := by
  let d := denseSeq (range q)
  choose v hv using fun n ↦ (d n).property
  let H := Subgroup.closure (range v)
  let L := H.topologicalClosure
  have hL : CompactSpace L := isCompact_iff_compactSpace.mp H.isClosed_topologicalClosure.isCompact
  refine ⟨L, hL, separable_generated _ (countable_range v), fun y ↦ ?_⟩
  let P : L → range q := fun a ↦ ⟨q a.val, mem_range_self _⟩
  have hP : Continuous P := (hq.comp continuous_subtypeVal).subtype_mk _
  have hs : range d ⊆ range P := by
    rintro _ ⟨n, rfl⟩
    exact ⟨⟨v n, H.le_topologicalClosure (Subgroup.subset_closure (mem_range_self n))⟩,
      Subtype.ext (hv n)⟩
  obtain ⟨a, ha⟩ := closure_minimal hs (isCompact_range hP).isClosed
    (denseRange_denseSeq (range q) ⟨q y, mem_range_self y⟩)
  exact ⟨a, congrArg Subtype.val ha⟩

omit [CompactSpace Y] [IsTopologicalGroup Y] in
/-- Continuity descends from any such compact subgroup. -/
theorem descend {q : Y → Z} (hq : Continuous q) {L : Subgroup Y} (hL : CompactSpace L)
    (he : ∀ y, ∃ a : L, q a.val = q y) {f : Y → Circle}
    (hf : ∀ a b, q a = q b → f a = f b)
    (hc : Continuous fun a : L ↦ f a.val) : Continuous f := by
  refine continuous_iff_isClosed.mpr fun s hs ↦ ?_
  let t := (fun a : L ↦ f a.val) ⁻¹' s
  have hm : IsCompact ((q ∘ Subtype.val) '' t) :=
    (hs.preimage hc).isCompact.image (hq.comp continuous_subtypeVal)
  have h : f ⁻¹' s = q ⁻¹' ((q ∘ Subtype.val) '' t) := by
    ext y
    constructor
    · intro hy
      obtain ⟨a, ha⟩ := he y
      exact ⟨a, show f a.val ∈ s from (hf a.val y ha).symm ▸ (show f y ∈ s from hy), ha⟩
    · rintro ⟨a, ha, e⟩
      change f y ∈ s
      exact (hf a.val y e) ▸ (show f a.val ∈ s from ha)
  rw [h]
  exact hm.isClosed.preimage hq

end TopologyByExample.OpenProblems.Resolved.CompactHulls
