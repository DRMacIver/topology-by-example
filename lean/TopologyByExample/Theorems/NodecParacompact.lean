/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecPart
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.SparseTwin083
import Mathlib.Topology.Compactness.Paracompact

/-!
# Hereditary paracompactness of compact nodec spaces

Use finitely many open sets to cover the points outside the
hyperconnected part and then a maximal disjoint refinement away from
these choices. Only finitely many points on a frontier can be missed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- Every open set in a compact nodec space has finite boundary. -/
theorem finite_boundary [CompactSpace X] (h : NodecSpace X) {U : Set X} (hu : IsOpen U) :
    (frontier U).Finite := by
  have hn : IsNowhereDense (frontier U) := by
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier hu.isClosed_compl)
  exact isClosed_frontier.isCompact.finite (iff_discrete.mp h _ hn)

private theorem local_traces {S W : Set X} (hw : IsOpen W)
    (hs : S ⊆ W ∪ hyperconnectedPart X) {M : Set (Set X)}
    (hd : M.PairwiseDisjoint id) (ho : ∀ A ∈ M, IsOpen A ∧ Disjoint A W) :
    LocallyFinite (fun A : M ↦ (Subtype.val : S → X) ⁻¹' A.val) := by
  intro x
  rcases hs x.property with hx | ⟨P, hp, hx, hi⟩
  · refine ⟨_, (hw.preimage continuous_subtypeVal).mem_nhds hx, ?_⟩
    apply (finite_empty (α := M)).subset
    rintro A ⟨y, hy, hm⟩
    exact (disjoint_left.mp (ho _ A.property).2 hy hm).elim
  refine ⟨_, (hp.preimage continuous_subtypeVal).mem_nhds hx, Set.Subsingleton.finite ?_⟩
  rintro A ⟨y, hy, hm⟩ B ⟨z, hz, hn⟩
  obtain ⟨_, _, ha, hb⟩ := hi _ _ (ho _ A.property).1 (ho _ B.property).1
    ⟨y, hm, hy⟩ ⟨z, hn, hz⟩
  exact Subtype.ext (by_contra fun h ↦ disjoint_left.mp (hd A.property B.property h) ha hb)

/-- Every subspace of a compact nodec space is paracompact. -/
theorem hereditarilyParacompact [CompactSpace X] (h : NodecSpace X) :
    HereditarilyParacompactSpace X := by
  refine ⟨fun S ↦ ⟨fun α U ho hc ↦ ?_⟩⟩
  choose V hv he using fun i ↦ isOpen_induced_iff.mp (ho i)
  choose i hi using iUnion_eq_univ_iff.mp hc
  have hx (x : S) : x.val ∈ V (i x) := by
    change x ∈ Subtype.val ⁻¹' V (i x)
    rw [he]
    exact hi x
  let D := {x : S | x.val ∉ hyperconnectedPart X}
  have hf : D.Finite := ((h.finite_outside_part isCompact_univ).preimage
    (Subtype.val_injective.injOn (s := preimage (Subtype.val : S → X)
      (univ \ hyperconnectedPart X)))).subset fun _ h ↦ ⟨trivial, h⟩
  let W := ⋃ x ∈ D, V (i x)
  have hw : IsOpen W := isOpen_biUnion fun x _ ↦ hv _
  have hs : S ⊆ W ∪ hyperconnectedPart X := fun x hx' ↦
    or_iff_not_imp_right.mpr fun hn ↦ mem_iUnion₂.mpr ⟨⟨x, hx'⟩, hn, hx _⟩
  let F := {A : Set X | (IsOpen A ∧ Disjoint A W) ∧ ∃ j, A ⊆ V j}
  obtain ⟨M, hm, hd, hmax⟩ := exists_maximal_disjoint_subfamily F
  let L := W ∪ ⋃₀ M
  have hl : IsOpen L := hw.union (isOpen_sUnion fun _ h ↦ (hm h).1.1)
  have hcl (x : S) : x.val ∈ closure L := by
    by_contra hn
    let A := V (i x) \ closure L
    have ha : A ∈ F :=
      ⟨⟨(hv _).sdiff isClosed_closure,
        disjoint_left.mpr fun _ hy hw ↦ hy.2 (subset_closure (.inl hw))⟩, _, sdiff_subset⟩
    have ham := hmax A ha fun B hb ↦ disjoint_left.mpr fun _ hy hB ↦
      hy.2 (subset_closure (.inr (mem_sUnion.mpr ⟨B, hb, hB⟩)))
    exact hn (subset_closure (.inr (mem_sUnion.mpr ⟨A, ham, hx x, hn⟩)))
  let E := D ∪ (Subtype.val : S → X) ⁻¹' frontier L
  have : Finite E :=
    (hf.union ((h.finite_boundary hl).preimage Subtype.val_injective.injOn)).to_subtype
  let T (x : E) := U (i x)
  let P (A : M) := (Subtype.val : S → X) ⁻¹' A.val
  refine ⟨E ⊕ M, Sum.elim T P, ?_, ?_, (locallyFinite_of_finite _).sumElim
    (local_traces hw hs hd fun _ ha ↦ (hm ha).1), ?_⟩
  · rintro (x | A)
    · exact ho _
    exact (hm A.property).1.1.preimage continuous_subtypeVal
  · apply iUnion_eq_univ_iff.mpr
    intro x
    by_cases hy : x.val ∈ L
    · rcases hy with h | h
      · obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp h
        refine ⟨.inl ⟨y, .inl hy⟩, ?_⟩
        change x ∈ U (i y)
        rw [← he]
        exact hm
      obtain ⟨A, ha, hx⟩ := mem_sUnion.mp h
      exact ⟨.inr ⟨A, ha⟩, hx⟩
    exact ⟨.inl ⟨x, .inr (show x.val ∈ frontier L by
      rw [hl.frontier_eq]
      exact ⟨hcl x, hy⟩)⟩, hi x⟩
  rintro (x | A)
  · exact ⟨_, Subset.rfl⟩
  obtain ⟨j, hj⟩ := (hm A.property).2
  exact ⟨j, (preimage_mono hj).trans (he j).subset⟩

end TopologyByExample.NodecSpace
