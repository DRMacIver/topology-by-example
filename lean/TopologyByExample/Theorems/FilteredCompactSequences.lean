/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlephOneSequences
public import TopologyByExample.Theorems.UniqueLimits

/-!
# Minimal closed sets for filtered families

Suppose each compact set is sequentially compact and sequences have
unique limits. A minimal closed set meeting a filtered family of compact
sets cannot be covered by countably many proper closed subsets. Both
countable dimension and countable pseudocharacter force such a set
to be a singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a space of size ℵ₁ every compact subset is sequentially compact. -/
theorem seqCompact_of_alephOne (hs : Cardinal.mk X = Cardinal.aleph 1) (K : Set X)
    (hk : IsCompact K) : IsSeqCompact K := by
  by_cases h : K.Countable
  · exact fun {_} hu ↦ DispersionSetWellFiltered.exists_tendsto_subseq hk h hu
  have hle : Cardinal.mk K ≤ Cardinal.aleph 1 := (Cardinal.mk_set_le K).trans_eq hs
  have hge : Cardinal.aleph 1 ≤ Cardinal.mk K := Cardinal.aleph_one_le_iff.mpr
    (by rwa [← not_le, Cardinal.mk_le_aleph0_iff, countable_coe_iff])
  have := isCompact_iff_compactSpace.mp hk
  exact isSeqCompact_iff_seqCompactSpace.mpr
    (SequenceLimits.seqCompact_of_alephOne (hle.antisymm hge))

variable [UniqueSequentialLimitsSpace X]

/-- A sufficient condition for well-filteredness in terms of subsets in
which any countable family of nonempty relatively open sets intersects. -/
theorem wellFiltered_of_countable_intersections (_h : ∀ K : Set X, IsCompact K → IsSeqCompact K)
    (hs : ∀ F : Set X, F.Nonempty → (∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) →
      (∀ n, (U n ∩ F).Nonempty) → ∃ x ∈ F, ∀ n, x ∈ U n) → F.Subsingleton) :
    WellFilteredSpace X :=
  UniqueLimits.sufficient hs

/-- A US space with Gδ points is well-filtered if every compact set is
sequentially compact. -/
theorem wellFiltered_of_US (hg : ∀ x : X, IsGδ ({x} : Set X))
    (_h : ∀ K : Set X, IsCompact K → IsSeqCompact K) : WellFilteredSpace X :=
  UniqueLimits.wellFiltered_of_gdelta hg

/-- A US space of cardinality ℵ₁ with Gδ points is well-filtered. -/
theorem wellFiltered_of_alephOne_gdelta (hs : Cardinal.mk X = Cardinal.aleph 1)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : WellFilteredSpace X :=
  wellFiltered_of_US hg (seqCompact_of_alephOne hs)

/-- A countable-dimensional US space is well-filtered if every compact
set is sequentially compact. -/
theorem wellFiltered_of_US_dimensional [CountableDimensionalSpace X]
    (_h : ∀ K : Set X, IsCompact K → IsSeqCompact K) : WellFilteredSpace X :=
  UniqueLimits.wellFiltered_of_countableDimensional

/-- A countable-dimensional US space of cardinality ℵ₁ is well-filtered. -/
theorem wellFiltered_of_alephOne_dimensional [CountableDimensionalSpace X]
    (hs : Cardinal.mk X = Cardinal.aleph 1) : WellFilteredSpace X :=
  wellFiltered_of_US_dimensional (seqCompact_of_alephOne hs)

end TopologyByExample
