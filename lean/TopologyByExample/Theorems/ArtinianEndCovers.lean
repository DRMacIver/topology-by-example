/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianEnds
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Tactic.TypeStar

/-!
# Covering properties of ordinal sums of spaces

The entire lower space belongs to each neighbourhood of an upper point.
Consequently a nonempty upper summand determines the three covering
properties, while local size bounds restrict the size of the whole lower
summand. The upper summand also detects small nonempty closed subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ArtinianEnds.End

variable {Z T : Type*} [TopologicalSpace Z] [TopologicalSpace T]

/-- Each neighbourhood of an upper point contains the full lower summand. -/
theorem low_subset {t : T} {U : Set (End Z T)} (h : U ∈ 𝓝 (high t)) :
    range low ⊆ U := by
  obtain ⟨V, hv, ho, ht⟩ := mem_nhds_iff.mp h
  rintro _ ⟨z, rfl⟩
  exact hv (ho.2.2 _ ht z)

/-- Neighbourhoods in the upper summand extend by including the lower one. -/
theorem high_nhds {t : T} {U : Set T} (h : U ∈ 𝓝 t) :
    range low ∪ high '' U ∈ 𝓝 (high t : End Z T) := by
  obtain ⟨V, hv, ho, ht⟩ := mem_nhds_iff.mp h
  refine mem_nhds_iff.mpr ⟨range low ∪ high '' V,
    union_subset_union Subset.rfl (image_mono hv), ?_, Or.inr (mem_image_of_mem _ ht)⟩
  refine ⟨?_, ?_, fun _ _ z ↦ Or.inl (mem_range_self z)⟩
  · rw [show low ⁻¹' (range low ∪ high '' V : Set (End Z T)) = univ by ext; simp]
    exact isOpen_univ
  rw [show high ⁻¹' (range low ∪ high '' V : Set (End Z T)) = V by ext; simp]
  exact ho

variable [Nonempty T]

omit [Nonempty T] in
private theorem cover (t : T) : (univ : Set (End Z T)) =
    high '' univ ∪ saturation {high t} := by
  refine Eq.symm (eq_univ_of_forall ?_)
  rintro (z | s)
  · exact Or.inr (mem_saturation_iff.mpr
      ⟨_, rfl, specLE_iff_specializes.mpr (across z t)⟩)
  exact Or.inl (mem_image_of_mem _ (mem_univ s))

/-- Compactness is detected on the upper summand. -/
theorem compact_iff : CompactSpace (End Z T) ↔ CompactSpace T := by
  constructor
  · intro _
    rw [← isCompact_univ_iff, (high_closed (Z := Z)).isEmbedding.isCompact_iff, image_univ]
    exact high_closed.isClosed_range.isCompact
  intro _
  rw [← isCompact_univ_iff, cover (Classical.arbitrary T)]
  exact (isCompact_univ.image high_closed.continuous).union (isCompact_saturation_singleton _)

/-- Countable compactness is detected on the upper summand. -/
theorem countablyCompact_iff : CountablyCompactSpace (End Z T) ↔ CountablyCompactSpace T := by
  constructor
  · intro _
    rw [← isCountablyCompact_univ_iff,
      (high_closed (Z := Z)).isEmbedding.isCountablyCompact_iff, image_univ]
    exact high_closed.isClosed_range.isCountablyCompact
  intro h
  rw [← isCountablyCompact_univ_iff, cover (Classical.arbitrary T)]
  exact ((isCountablyCompact_univ_iff.mpr h).image high_closed.continuous).union
    (isCompact_saturation_singleton _).isCountablyCompact

/-- The Lindelöf property is detected on the upper summand. -/
theorem lindelof_iff : LindelofSpace (End Z T) ↔ LindelofSpace T := by
  constructor
  · intro _
    rw [← isLindelof_univ_iff, (high_closed (Z := Z)).isEmbedding.isLindelof_iff, image_univ]
    exact high_closed.isClosed_range.isLindelof
  intro _
  rw [← isLindelof_univ_iff, cover (Classical.arbitrary T)]
  exact (isLindelof_univ.image high_closed.continuous).union
    (isCompact_saturation_singleton _).isLindelof

/-- Local finiteness requires finiteness of the whole lower summand. -/
theorem locallyFinite_iff : LocallyFiniteSpace (End Z T) ↔ Finite Z ∧ LocallyFiniteSpace T := by
  constructor
  · intro h
    obtain ⟨U, hu, hf⟩ := h.out (high (Classical.arbitrary T))
    have hs := hf.subset (low_subset hu)
    refine ⟨(finite_range_iff low_open.injective).mp hs, ⟨fun t ↦ ?_⟩⟩
    obtain ⟨V, hv, hfv⟩ := h.out (high t)
    exact ⟨_, high_closed.continuous.continuousAt hv,
      hfv.preimage high_closed.injective.injOn⟩
  rintro ⟨hf, h⟩
  have hlow : (range (low : Z → End Z T)).Finite := finite_range _
  refine ⟨?_⟩
  rintro (z | t)
  · exact ⟨_, low_open.isOpen_range.mem_nhds (mem_range_self z), hlow⟩
  obtain ⟨U, hu, hfu⟩ := h.out t
  exact ⟨_, high_nhds hu, hlow.union (hfu.image _)⟩

/-- Local countability requires countability of the whole lower summand. -/
theorem locallyCountable_iff : LocallyCountableSpace (End Z T) ↔
    Countable Z ∧ LocallyCountableSpace T := by
  constructor
  · intro h
    obtain ⟨U, hu, hf⟩ := h.out (high (Classical.arbitrary T))
    have hs := hf.mono (low_subset hu)
    have hct := hs.preimage low_open.injective
    rw [preimage_range, countable_univ_iff] at hct
    refine ⟨hct, ⟨fun t ↦ ?_⟩⟩
    obtain ⟨V, hv, hfv⟩ := h.out (high t)
    exact ⟨_, high_closed.continuous.continuousAt hv, hfv.preimage high_closed.injective⟩
  rintro ⟨hf, h⟩
  have hlow : (range (low : Z → End Z T)).Countable := countable_range _
  refine ⟨?_⟩
  rintro (z | t)
  · exact ⟨_, low_open.isOpen_range.mem_nhds (mem_range_self z), hlow⟩
  obtain ⟨U, hu, hfu⟩ := h.out t
  exact ⟨_, high_nhds hu, hlow.union (hfu.image _)⟩

/-- The upper summand detects whether every nonempty closed set is uncountable. -/
theorem uncountableClosed_iff :
    (∀ S : Set (End Z T), IsClosed S → S.Nonempty → ¬S.Countable) ↔
      ∀ S : Set T, IsClosed S → S.Nonempty → ¬S.Countable := by
  constructor
  · exact fun h S hs hn hc ↦ h _ ((high_closed (Z := Z)).isClosedMap _ hs)
      (hn.image _) (hc.image _)
  rintro h S hs ⟨z, hz⟩ hc
  refine h _ (hs.preimage high_closed.continuous) ?_ (hc.preimage high_closed.injective)
  cases z with
  | low z => exact ⟨Classical.arbitrary T, (across z _).mem_closed hs hz⟩
  | high t => exact ⟨t, hz⟩

end TopologyByExample.ArtinianEnds.End
