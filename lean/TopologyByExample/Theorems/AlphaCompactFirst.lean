/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompactLimits
public import TopologyByExample.Theorems.AlphaQuotientGame
public import TopologyByExample.Theorems.PointwiseTypeCriteria
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.GDeltaProperties

/-!
# First countability on compact subspaces

The hereditary Lindelöf property on compact sets gives countable
pseudocharacter on each Hausdorff compactum. With pointwise countable
type, a countable outer base also handles the complement. We may
apply the argument to the Kolmogorov quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

open KolmogorovQuotient CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Closed Gδ sets give hereditary Lindelöfness on compacta. -/
theorem compactHL_of_gdelta [GDeltaSpace X] (K : Set X) (hk : IsCompact K)
    (S : Set X) (hs : S ⊆ K) : IsLindelof S := by
  have := isCompact_iff_compactSpace.mp hk
  have : GDeltaSpace K := GDeltaSpace.of_isInducing IsInducing.subtypeVal
  have : HereditarilyLindelofSpace K := GDeltaSpace.hereditarilyLindelof
  exact CapturesLimits.lindelof_of_subset hs

/-- Four sources of hereditary Lindelöfness on the compact subsets. -/
theorem compactHL (h : HereditarilyLindelofSpace X ∨ SigmaLocallyFiniteNetwork X ∨
    GDeltaSpace X ∨ CompactSetsCountable X) (K : Set X) (hk : IsCompact K)
    (S : Set X) (hs : S ⊆ K) : IsLindelof S := by
  rcases h with hl | hn | hg | hc
  · exact hl.isLindelof _
  · exact CapturesLimits.lindelof_of_network K hk S hs
  · exact compactHL_of_gdelta K hk S hs
  exact ((hc K hk).mono hs).isLindelof

/-- In the presence of a countable outer base, isolating the point inside
the compact witness suffices to isolate it in the whole space. -/
theorem gdelta_of_punctured_compact [T2Space X] (ht : PointwiseCountableType X)
    (h : ∀ K : Set X, IsCompact K → ∀ x ∈ K, IsLindelof (K \ {x}))
    (x : X) : IsGδ ({x} : Set X) := by
  obtain ⟨K, hx, hk, hb⟩ := ht x
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  have he : K = ⋂ n, B n := by
    refine Subset.antisymm (subset_iInter fun n ↦ (ho n).2) ?_
    intro y hy
    by_contra hn
    have hm : ({y} : Set X)ᶜ ∈ 𝓝ˢ K :=
      isClosed_singleton.isOpen_compl.mem_nhdsSet.mpr (subset_compl_singleton_iff.mpr hn)
    obtain ⟨n, hs⟩ := hh.mem_iff.mp hm
    exact hs (mem_iInter.mp hy n) rfl
  have hg : IsGδ K := he.symm ▸ IsGδ.iInter_of_isOpen (fun n ↦ (ho n).1)
  let Y := K \ {x}
  choose U V hu hv hxu hyv hd using fun y : Y ↦ t2_separation
    (show x ≠ y.val from Ne.symm y.property.2)
  obtain ⟨s, hs, hcov⟩ := (h K hk x hx).elim_countable_subcover V hv
    (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hyv _⟩)
  have he' : ({x} : Set X) = K ∩ ⋂ i ∈ s, U i := by
    refine Subset.antisymm (singleton_subset_iff.mpr ⟨hx, mem_iInter₂.mpr fun i _ ↦ hxu i⟩) ?_
    rintro y ⟨hy, hym⟩
    by_contra hn
    obtain ⟨i, hi, hiy⟩ := mem_iUnion₂.mp (hcov ⟨hy, hn⟩)
    exact disjoint_left.mp (hd i) (mem_iInter₂.mp hym i hi) hiy
  rw [he']
  exact hg.inter (IsGδ.biInter_of_isOpen hs fun i _ ↦ hu i)

/-- A space of pointwise countable type with R₁ separation is first countable
if each subspace of each compact set is Lindelöf. -/
theorem first_of_type [R1Space X] (ht : PointwiseCountableType X)
    (h : ∀ K : Set X, IsCompact K → ∀ S ⊆ K, IsLindelof S) : FirstCountableTopology X := by
  have := t2Space_iff_r1Space.mpr (inferInstance : R1Space X)
  have ht' := pointwiseCountableType_iff.mpr ht
  refine firstCountableTopology_iff.mp (ht'.firstCountable (gdelta_of_punctured_compact ht' ?_))
  intro K hk x _
  rw [← image_preimage_eq (K \ {x}) SeparationQuotient.surjective_mk]
  exact (h _ (isCompact_preimage_mk_iff.mpr hk) _
    (preimage_mono sdiff_subset)).image SeparationQuotient.continuous_mk

/-- In a k₁-Hausdorff space it suffices to test pseudocharacter on each compactum. -/
theorem first_on_compact [CompactTests.KOneHausdorff X]
    (h : (∀ x : X, IsGδ ({x} : Set X)) ∨
      ∀ K : Set X, IsCompact K → ∀ S ⊆ K, IsLindelof S)
    (K : Set X) (hk : IsCompact K) : FirstCountableTopology K := by
  have := isCompact_iff_compactSpace.mp hk
  have := CompactTests.KOneHausdorff.out K hk
  apply firstCountable_of_countablyCompact_of_gdeltaPoints
  rcases h with hp | hl
  · exact gdeltaPoints_of_injective continuous_subtypeVal Subtype.val_injective hp
  apply CountableClosedPseudocharacter.gdeltaPoints
  apply closedPseudo_of_punctures
  intro x
  rw [IsEmbedding.subtypeVal.isLindelof_iff]
  exact hl K hk _ (image_subset_iff.mpr fun y _ ↦ y.property)

end TopologyByExample.Alpha
