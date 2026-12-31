/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RelativeSpread.Subsequence
public import TopologyByExample.Theorems.CompactCoverBounds
public import TopologyByExample.Theorems.Bisequential.Local
import all TopologyByExample.Theorems.CompactGameBounds
import TopologyByExample.Theorems.CoverPairs
import all TopologyByExample.ForbiddenTriples.Games

/-!
# Compact bounds in finite dimension under PFA

In a k-Menger space, a relatively compact set without a compact bound
would contain an injective sequence meeting each compact set only finitely
often. A convergent subsequence contradicts this conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

universe u

namespace TopologyByExample.RelativeSpread

open CoverGames

variable {X : Type u} [TopologicalSpace X] [FiniteDimensionalSpace X]

/-- Any one of the three point conditions gives compact point closures. -/
theorem compact_closures [LindelofSpace X]
    (h : CountablyMetacompactSpace X ∨ R0Space X ∨ VanDouwenDSpace X) :
    ∀ x : X, IsCompact (closure ({x} : Set X)) := by
  rcases h with h | h | h
  · exact fun x ↦ isClosed_closure.isLindelof.isCompact
      (isCountablyCompact_closure_singleton_of_countablyMetacompact x)
  · exact fun _ ↦ isCompact_closure_singleton
  obtain ⟨d, hdim⟩ := FiniteDimensionalSpace.out (X := X)
  exact TailDimension.compact_singleton_of_closed_specializations hdim
    (ForbiddenTriples.closed_specialization X h)

variable (h : Wins .compact .fin .sequence X) (hp : SetTheory.PFAFor.{u})
  (hsmall : CountableSpread X ∨ CountablyTightSpace X ∧ (𝔠 : Cardinal.{0}) = ℵ_ 2)

include h hp hsmall

/-- Relative compactness gives compact bounds in finite dimension under PFA,
assuming compact point closures and either countable spread or countable tightness
with the continuum bound. -/
theorem compact_bounds (hc : ∀ x : X, IsCompact (closure ({x} : Set X))) : CompactBounds X := by
  have : LindelofSpace X := menger_lindelof h.point_finite
  intro B hb
  refine compact_of_sequence_bounds h.countable fun f hf ↦ ?_
  by_contra hn
  obtain ⟨D, hd, hi, hm⟩ := Bisequential.escape hp h _ (countable_range f) hn
  let g (n) := (hi.natEmbedding D n).val
  have hg (n) : g n ∈ D := (hi.natEmbedding D n).property
  have hs : range g ⊆ B := range_subset_iff.mpr fun n ↦ range_subset_iff.mpr hf (hd (hg n))
  have hgi : Function.Injective g :=
    Subtype.val_injective.comp (hi.natEmbedding D).injective
  obtain ⟨φ, x, hφ, ht⟩ := subsequence hp.base hsmall hc (WayBelowOpen.mono hs hb Subset.rfl)
  apply infinite_range_of_injective (hgi.comp hφ.injective)
  exact (hm _ ht.isCompact_insert_range).subset
    (subset_inter (range_subset_iff.mpr fun n ↦ hg (φ n)) (subset_insert _ _))

variable (hcl : CountablyMetacompactSpace X ∨ R0Space X ∨ VanDouwenDSpace X)

include hcl

/-- Enlarge every member of a countable relatively compact cover. -/
theorem sigma [SigmaRelative X] : SigmaCompactSpace X := by
  have : LindelofSpace X := menger_lindelof h.point_finite
  exact (compact_bounds h hp hsmall (compact_closures hcl)).sigma

/-- Enlarge a relatively compact neighbourhood at each point. -/
theorem local_compact [CoreCompactSpace X] : WeaklyLocallyCompactSpace X := by
  have : LindelofSpace X := menger_lindelof h.point_finite
  exact (compact_bounds h hp hsmall (compact_closures hcl)).localCompact

end TopologyByExample.RelativeSpread
