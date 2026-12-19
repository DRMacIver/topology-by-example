/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Consolidated.GeneralLayer013
import Mathlib.Tactic.TypeStar

/-!
# Countable spread and closure under countable subsets

A set containing the closures of all its countable subsets cuts out
compact subsets of compact sets if the space has countable spread.
This gives a compact test argument for countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.CompactRadialLayers

variable {X : Type*} [TopologicalSpace X]

/-- Closedness under taking the closure of countable subsets. -/
@[expose] def OmegaClosed (A : Set X) : Prop :=
  ∀ B ⊆ A, B.Countable → closure B ⊆ A

/-- To prove countable tightness, it suffices to check closedness of
sets containing the closures of all their countable subsets. -/
theorem tight_of_closed (h : ∀ A : Set X, OmegaClosed A → IsClosed A) :
    CountablyTightSpace X := by
  constructor
  intro S x hx
  let A := {y | ∃ C ⊆ S, C.Countable ∧ y ∈ closure C}
  have hs : S ⊆ A := fun y hy ↦ ⟨_, singleton_subset_iff.mpr hy, countable_singleton y,
    subset_closure rfl⟩
  suffices OmegaClosed A from closure_minimal hs (h A this) hx
  intro B hb hc y hy
  have : Countable B := hc.to_subtype
  choose C hsub hct hmem using fun b : B ↦
    (show ∃ C ⊆ S, C.Countable ∧ b.val ∈ closure C from hb b.property)
  refine ⟨⋃ b, C b, iUnion_subset hsub, countable_iUnion hct, ?_⟩
  exact closure_minimal (fun z hz ↦ closure_mono (subset_iUnion C ⟨z, hz⟩)
    (hmem ⟨z, hz⟩)) isClosed_closure hy

/-- Ordinary sequence limits belong to the closure of the countable range. -/
theorem OmegaClosed.isSeqClosed {A : Set X} (ha : OmegaClosed A) : IsSeqClosed A :=
  fun u _ hu h ↦ ha _ (range_subset_iff.mpr hu) (countable_range u) (mem_closure_of_tendsto h
    (Eventually.of_forall mem_range_self))

open CardinalFunctions.CountableSpread in
/-- With countable spread, a compact set meets an ω-closed set in a compact set. -/
theorem OmegaClosed.compact_inter [CountableSpread X] {A C : Set X}
    (ha : OmegaClosed A) (hc : IsCompact C) : IsCompact (A ∩ C) := by
  classical
  have hcc : IsCountablyCompact (A ∩ C) := by
    refine IsCountablyCompact.of_seq_clusterPt fun u hu ↦ ?_
    obtain ⟨x, hx, hxu⟩ := hc.isCountablyCompact.seq_clusterPt u (hu.mono fun _ h ↦ h.2)
    refine ⟨x, ⟨ha (range u ∩ A) inter_subset_right
      ((countable_range u).mono inter_subset_left) ?_, hx⟩, hxu⟩
    exact isClosed_closure.mem_of_mapClusterPt hxu (hu.mono fun i hi ↦ subset_closure
      ⟨mem_range_self i, hi.1⟩)
  refine IsLindelof.isCompact hcc ?_
  apply isLindelof_of_countable_subcover
  intro ι U ho hcov
  rcases isEmpty_or_nonempty ι with hi | hi
  · exact ⟨∅, countable_empty, fun x hx ↦ by
      obtain ⟨i, _⟩ := mem_iUnion.mp (hcov hx)
      exact isEmptyElim i⟩
  choose! k hk using fun x (hx : x ∈ A ∩ C) ↦ mem_iUnion.mp (hcov hx)
  obtain ⟨B, hb, hbc, hm⟩ := exists_countable_cover CountableSpread.out (A ∩ C)
    (fun x ↦ U (k x)) fun x hx ↦ ⟨ho _, hk x hx⟩
  obtain ⟨s, hs⟩ := (hc.inter_left isClosed_closure).elim_finite_subcover U ho
    (show closure B ∩ C ⊆ ⋃ i, U i from (inter_subset_inter
      (ha B (hb.trans inter_subset_left) hbc) subset_rfl).trans hcov)
  refine ⟨↑s ∪ k '' B, s.countable_toSet.union (hbc.image k), fun x hx ↦ ?_⟩
  rcases hm hx with h | h
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs ⟨h, hx.2⟩)
    exact mem_iUnion₂.mpr ⟨i, Or.inl hi, hxi⟩
  obtain ⟨y, hy, hyx⟩ := mem_iUnion₂.mp h
  exact mem_iUnion₂.mpr ⟨k y, Or.inr (mem_image_of_mem _ hy), hyx⟩

end TopologyByExample.CompactRadialLayers
