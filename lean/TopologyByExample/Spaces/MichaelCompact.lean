/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelRetained
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# Compact subsets of Michael modifications

For a second-countable Hausdorff ambient space the isolated part
of every compact subset is countable. Thus all compact subsets are
countable exactly when this holds on the retained part.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

variable {X : Type} [TopologicalSpace X] {D L : Set X}

/-- Every compact subset of the retained subspace is countable. -/
def SmallCompacts (D : Set X) : Prop :=
  ∀ K : Set D, IsCompact K → K.Countable

/-- A countable subset has this property. -/
theorem small_of_countable (hc : D.Countable) : SmallCompacts D := by
  have : Countable D := hc.to_subtype
  exact fun K _ ↦ to_countable K

/-- Isolated points of a compact subset form a countable set. -/
theorem compact_isolated [T2Space X] [SecondCountableTopology X]
    {K : Set (Space D L)} (hk : IsCompact K) : (K ∩ isolated D L).Countable := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have he := (continuous_out.comp (continuous_subtypeVal (p := (· ∈ K)))).isClosedEmbedding
    (injective_out.comp Subtype.val_injective)
  have : SecondCountableTopology K := he.isInducing.secondCountableTopology
  let S := (Subtype.val : K → _) ⁻¹' isolated D L
  have hd : IsDiscrete S := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun p hp ↦ ?_
    refine ⟨Subtype.val ⁻¹' {p.val}, (open_singleton hp).preimage continuous_subtypeVal, ?_⟩
    exact eq_singleton_iff_unique_mem.mpr ⟨⟨rfl, hp⟩, fun q hq ↦ Subtype.ext hq.1⟩
  have hc := (HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete hd
  have ht : K ∩ isolated D L ⊆ (Subtype.val : K → Space D L) '' S := by
    rintro p ⟨hp, hi⟩
    exact ⟨⟨p, hp⟩, hi, rfl⟩
  exact (hc.image _).mono ht

/-- The retained part accounts for all possible uncountable compact subsets. -/
theorem small_criterion [T2Space X] [SecondCountableTopology X] :
    (∀ K : Set (Space D L), IsCompact K → K.Countable) ↔ SmallCompacts D := by
  constructor
  · intro h K hk
    have he := closedEmbedding_keep (D := D) (L := L)
    exact countable_of_injective_of_countable_image he.injective.injOn
      (h _ (hk.image he.continuous))
  intro h K hk
  have hc := h _ ((closedEmbedding_keep (D := D) (L := L)).isCompact_preimage hk)
  refine ((hc.image (keep L)).union (compact_isolated hk)).mono ?_
  intro p hp
  by_cases hd : out p ∈ D
  · have he : keep L (⟨out p, hd⟩ : D) = p := injective_out rfl
    exact .inl ⟨_, show keep L _ ∈ K from he.symm ▸ hp, he⟩
  exact .inr ⟨hp, hd⟩

/-- An uncountable modification with only countable compact sets is not σ-compact. -/
theorem not_sigmaCompact [T2Space X] [SecondCountableTopology X]
    (hs : SmallCompacts D) (hu : ¬Countable (Space D L)) : ¬SigmaCompactSpace (Space D L) := by
  intro _
  obtain ⟨K, hk, he⟩ := SigmaCompactSpace.exists_compact_covering (X := Space D L)
  have hc := countable_iUnion fun n ↦ small_criterion.mpr hs _ (hk n)
  rw [he] at hc
  exact hu (countable_univ_iff.mp hc)

end TopologyByExample.MichaelModification
