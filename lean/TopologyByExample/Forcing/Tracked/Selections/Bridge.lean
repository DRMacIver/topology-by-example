/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Selections.Principle
import TopologyByExample.Forcing.Tracked.Selections.Interpret

/-!
# Sequential compactness from the thinning principle

A sequence without a convergent subsequence gives a thinnable splitting
relation. The resulting free sequence contradicts countable tightness of
the closure of the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.Forcing.Tracked.Selections

open UniverseCode FarRelationRows

universe u

variable {Y : Type u} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
  [CompletelyNormalSpace Y]

/-- Under the principle all countably tight completely normal compact Hausdorff
spaces are sequentially compact. -/
theorem Principle.seqCompactSpace (h : Principle (univ : Set ZFSet.{0}))
    [CountablyTightSpace Y] : SeqCompactSpace Y := by
  obtain ⟨B, -, hc, hh⟩ := h
  refine ⟨fun s _ ↦ ?_⟩
  by_contra hn
  have hs := isSplittingFar_closureFar (u := s) fun ⟨x, f, hf, hx⟩ ↦
    hn ⟨x, mem_univ _, f, hf, hx⟩
  let R := (nat.pow.pairs nat.pow).subsetCode {p | closureFar s p.1 p.2}
  have hr : far R = closureFar s := by
    funext A B
    exact propext ((nat.pow.pairs nat.pow).enc_mem (a := (A, B)))
  refine hh R (mem_univ _) ((nat.pow.pairs nat.pow).subsetCode_subset _)
    (isFar_iff.mpr (hr.symm ▸ isFar_closureFar s)) (isSplittingFar_iff.mpr (hr.symm ▸ hs))
    (thinnable_of_closureFar hc hs hr) ?_
  intro A hA C hC hp
  obtain ⟨A, C, h⟩ := exists_isFreeSequence_iff.mp ⟨A, hA, C, hC, hp⟩
  rw [hr] at h
  exact not_isFreeSequenceOfPairs s A C h

/-- Countable tightness on separable completely normal compacta suffices. -/
theorem Principle.sequentiallyCompact (h : Principle (univ : Set ZFSet.{0}))
    (hJ : ∀ (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X]
      [SeparableSpace X] [CompletelyNormalSpace X], CountablyTightSpace X) :
    SeqCompactSpace Y := by
  refine ⟨fun s _ ↦ ?_⟩
  let K : Set Y := closure (range s)
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : SeparableSpace K := by
    refine ⟨range fun n ↦ ⟨s n, subset_closure (mem_range_self n)⟩, countable_range _, fun x ↦ ?_⟩
    rw [closure_subtype, ← range_comp]
    exact x.property
  have := hJ K
  have := h.seqCompactSpace (Y := K)
  obtain ⟨x, -, f, hf, hx⟩ := isSeqCompact_univ (X := K)
    (x := fun n ↦ ⟨s n, subset_closure (mem_range_self n)⟩) (fun _ ↦ mem_univ _)
  exact ⟨x, mem_univ _, f, hf, (continuous_subtypeVal.tendsto x).comp hx⟩

end TopologyByExample.Forcing.Tracked.Selections
