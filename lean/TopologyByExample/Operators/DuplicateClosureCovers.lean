/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlmostLindelof
public import TopologyByExample.Theorems.QuasiRegular
public import TopologyByExample.Theorems.DuplicateCovering
import Mathlib.Tactic.TypeStar

/-!
# Weak forms of compactness on Alexandroff duplicates

The isolated outer points turn dense subunions of pulled-back covers
into genuine subcovers of the base, without any separation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

/-- Quasi-H-closed duplicates are precisely the duplicates of compact spaces. -/
theorem quasiHClosed_iff :
    QuasiHClosedSpace (AlexandroffDuplicate X) ↔ CompactSpace X := by
  constructor
  · intro h
    refine ⟨isCompact_of_finite_subcover fun U ho hc ↦ ?_⟩
    obtain ⟨s, hs, hcov⟩ := ClosureCover.elim (b := .finite) h (fun i ↦ fst ⁻¹' U i)
      (fun i ↦ isOpen_fst_preimage (ho i)) (fun z ↦ by
        obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ (fst z)))
        exact ⟨i, hi⟩)
    have hf : s.Finite := hs
    refine ⟨hf.toFinset, fun x _ ↦ ?_⟩
    obtain ⟨i, hi, hx⟩ := hcov (outer x)
    obtain ⟨_, rfl, hy⟩ := mem_closure_iff.mp hx _ (isOpen_singleton_outer x) rfl
    exact mem_iUnion₂.mpr ⟨i, hf.mem_toFinset.mpr hi, hy⟩
  · intro h
    have := compactSpace_iff.mpr h
    exact QuasiHClosedSpace.of_compact

/-- The duplicate is weakly Lindelöf exactly when its base is Lindelöf. -/
theorem weaklyLindelof_iff :
    WeaklyLindelofSpace (AlexandroffDuplicate X) ↔ LindelofSpace X := by
  constructor
  · intro h
    refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
    obtain ⟨s, hs, hd⟩ := WeaklyLindelofSpace.elim (fun i ↦ fst ⁻¹' U i)
      (fun i ↦ isOpen_fst_preimage (ho i)) (fun z ↦ by
        obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ (fst z)))
        exact ⟨i, hi⟩)
    refine ⟨s, hs, fun x _ ↦ ?_⟩
    obtain ⟨_, rfl, hy⟩ := hd.inter_open_nonempty _ (isOpen_singleton_outer x)
      (singleton_nonempty _)
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp hy
    exact mem_iUnion₂.mpr ⟨i, hi, hx⟩
  · intro h
    have := lindelofSpace_iff.mpr h
    exact WeaklyLindelofSpace.of_lindelof

/-- Almost Lindelöfness of the duplicate also tests Lindelöfness of the base. -/
theorem almostLindelof_iff :
    AlmostLindelofSpace (AlexandroffDuplicate X) ↔ LindelofSpace X := by
  refine ⟨fun h ↦ weaklyLindelof_iff.mp h.weaklyLindelof, fun h ↦ ?_⟩
  have := lindelofSpace_iff.mpr h
  exact AlmostLindelofSpace.of_lindelof

/-- Feeble compactness of the duplicate tests countable compactness of the base. -/
theorem feeblyCompact_iff :
    FeeblyCompactSpace (AlexandroffDuplicate X) ↔ CountablyCompactSpace X := by
  refine ⟨fun h ↦ pseudocompactSpace_iff.mp h.pseudocompact, fun h ↦ ?_⟩
  have := countablyCompactSpace_iff.mpr h
  exact FeeblyCompactSpace.of_countablyCompact

/-- Quasi-regularity passes to the duplicate. -/
theorem quasiRegular (h : QuasiRegularSpace X) :
    QuasiRegularSpace (AlexandroffDuplicate X) := by
  intro U hu hn
  by_cases he : ∃ x, outer x ∈ U
  · obtain ⟨x, hx⟩ := he
    exact ⟨_, isOpen_singleton_outer x, singleton_nonempty _,
      (isClopen_singleton_outer x).isClosed.closure_eq.subset.trans (singleton_subset_iff.mpr hx)⟩
  have hi (z : AlexandroffDuplicate X) (hz : z ∈ U) : inner (fst z) = z := by
    induction z using induction with
    | inner x => rfl
    | outer x => exact (he ⟨x, hz⟩).elim
  obtain ⟨z, hz⟩ := hn
  obtain ⟨V, hv, ⟨x, hx⟩, hs⟩ := h _ (hu.preimage continuous_inner) ⟨fst z, hi z hz ▸ hz⟩
  refine ⟨_, hu.inter (isOpen_fst_preimage hv), ⟨inner x, hs (subset_closure hx), hx⟩,
    (closure_minimal ?_ (closedInnerEmbedding.isClosedMap (closure V) isClosed_closure)).trans
      (image_subset_iff.mpr hs)⟩
  exact fun p hp ↦ ⟨fst p, subset_closure hp.2, hi p hp.1⟩

end TopologyByExample.AlexandroffDuplicate
