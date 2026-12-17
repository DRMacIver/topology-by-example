/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Spaces.SpecialLuzinMenger
import TopologyByExample.Theorems.TinyBundle002

/-!
# `TopologyByExample.Theorems.TinyBundle065`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SpecialLuzinProduct
section _Consolidated_001

/-!
# A Menger set of reals with a non-Menger square under CH

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.ForbiddenTriples

open CoverGames SelectionPrinciples

/-- Transport the special Luzin set along an embedding of the integer sequences into
the real line. Even a Rothberger set can have a non-Menger square under CH. -/
theorem special_luzin_real_counter (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ S : Set ℝ, Wins .point .one .sequence S ∧ ¬ Wins .point .fin .sequence (S × S) := by
  let e : (ℕ → ℤ) ≃ₜ (ℕ → ℕ) :=
    Homeomorph.piCongrRight fun _ ↦ Equiv.intEquivNat.toHomeomorphOfDiscrete
  let f := (isEmbedding_baireReal.comp e.isEmbedding).homeomorphImage specialLuzinSet
  exact ⟨_, (wins_iff f).mp (special_rothberger hCH), fun hs ↦
    special_luzin_square_not_menger hCH ((wins_iff (f.prodCongr f)).mpr hs)⟩

end TopologyByExample.ForbiddenTriples
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClosedCompactTests
section _Consolidated_002

/-!
# Countably compact sets and countable pseudocharacter

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

/-- In regular spaces of countable pseudocharacter countably compact subsets are closed. -/
theorem stronglyKC_of_regular_gdeltaPoints {X : Type*} [TopologicalSpace X] [RegularSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : StronglyKCSpace X := by
  constructor
  intro A hA
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
  obtain ⟨U, ho, he⟩ := (hg x).eq_iInter_nat
  choose V hv hc hs using fun i ↦ exists_mem_nhds_isClosed_subset
    ((ho i).mem_nhds (mem_iInter.mp (he ▸ mem_singleton x) i))
  have hcov : A ⊆ ⋃ i, (V i)ᶜ := by
    intro y hy
    by_contra hn
    have hm : y ∈ ⋂ i, U i := mem_iInter.mpr fun i ↦ hs i
      (Classical.byContradiction fun h ↦ hn (mem_iUnion.mpr ⟨i, h⟩))
    rw [← he, mem_singleton_iff] at hm
    exact hx (hm ▸ hy)
  obtain ⟨t, ht⟩ := hA.elim_finite_subcover (fun i ↦ (hc i).isOpen_compl) hcov
  refine mem_of_superset ((biInter_finset_mem t).mpr fun i _ ↦ hv i) fun y hy ha ↦ ?_
  obtain ⟨i, hi, hn⟩ := mem_iUnion₂.mp (ht ha)
  exact hn (mem_iInter₂.mp hy i hi)

/-- Weak Hausdorffness makes the compact Hausdorff tests themselves closed. -/
theorem kc_of_three_weak {X : Type*} [TopologicalSpace X] [h : CompactTests.KThree X]
    [hw : WeakHausdorffSpace X] : KCSpace X := by
  constructor
  intro A hA
  apply h.out
  intro K hk ht
  have := isCompact_iff_compactSpace.mp hk
  have hcl : IsClosed K := by simpa using hw.out K (Subtype.val : K → X) continuous_subtypeVal
  apply IsCompact.isClosed
  rw [Topology.IsInducing.subtypeVal.isCompact_iff, image_preimage_eq_inter_range,
    Subtype.range_coe_subtype]
  exact hA.inter_right hcl

/-- Restrict a filtered family to a single compact member. A closed irreducible witness
inside that member is compact and hence a singleton in a punctiform space. -/
theorem wellFiltered_of_punctiform {X : Type*} [TopologicalSpace X] [hp : PunctiformSpace X] :
    WellFilteredSpace X := by
  constructor
  intro S hne hd hc U ho hs
  by_contra! hn
  obtain ⟨K, hk⟩ := hne
  let T := {A : Set K | Subtype.val '' A ∈ S}
  have lift (L : Set X) (hl : L ∈ S) (h : L ⊆ K) :
      ∃ A ∈ T, Subtype.val '' A = L := by
    have he : Subtype.val '' ((Subtype.val : K → X) ⁻¹' L) = L :=
      image_preimage_eq_of_subset (by simpa using h)
    exact ⟨_, (show Subtype.val '' ((Subtype.val : K → X) ⁻¹' L) ∈ S by rw [he]; exact hl), he⟩
  have ht : T.Nonempty := by
    obtain ⟨A, ha, -⟩ := lift K hk subset_rfl
    exact ⟨A, ha⟩
  have htd : DirectedOn (· ⊇ ·) T := by
    intro A ha B hb
    obtain ⟨L, hl, hla, hlb⟩ := hd _ ha _ hb
    obtain ⟨C, he, rfl⟩ := lift L hl (hla.trans (image_subset_iff.mpr fun x _ ↦ x.property))
    exact ⟨C, he, (image_subset_image_iff Subtype.val_injective).mp hla,
      (image_subset_image_iff Subtype.val_injective).mp hlb⟩
  have htc (A : Set K) (ha : A ∈ T) : IsCompact A := Subtype.isCompact_iff.mpr (hc _ ha).1
  let F := (Subtype.val : K → X) ⁻¹' Uᶜ
  have hf : IsClosed F := ho.isClosed_compl.preimage continuous_subtypeVal
  have meet (A : Set K) (ha : A ∈ T) : (A ∩ F).Nonempty := by
    obtain ⟨_, ⟨x, hx, rfl⟩, hy⟩ := not_subset.mp (hn _ ha)
    exact ⟨x, hx, hy⟩
  obtain ⟨A, ha, hcl, hirr, hm⟩ :=
    exists_irreducible_closed_inter_nonempty_of_isCompact ht htd htc hf meet
  have := isCompact_iff_compactSpace.mp (hc K hk).1
  have hsub := hp.out _ (hcl.isCompact.image continuous_subtypeVal)
    (hirr.isPreirreducible.isPreconnected.image _ continuous_subtypeVal.continuousOn)
  obtain ⟨x, hx⟩ := hirr.nonempty
  apply ha hx
  apply hs
  intro L hl
  obtain ⟨M, hM, hmk, hml⟩ := hd K hk L hl
  obtain ⟨B, hb, he⟩ := lift M hM hmk
  obtain ⟨y, hy, hya⟩ := hm B hb
  rw [hsub (mem_image_of_mem _ hx) (mem_image_of_mem _ hya)]
  exact hml (he ▸ mem_image_of_mem Subtype.val hy)

end TopologyByExample
end

end _Consolidated_002
