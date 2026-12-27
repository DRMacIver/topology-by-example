/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CompactNumbers
public import TopologyByExample.Cardinals.MapMonotonicity
public import TopologyByExample.Cardinals.StandardCompact
public import TopologyByExample.Cardinals.StandardOnePoint
public import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.Tactic.TypeStar

/-!
# Cardinal functions at infinity

A family of neighbourhoods of infinity is a local base if its complementary
compact sets are cofinal. It isolates infinity if these compact sets cover
the original space. Both descriptions work when compact sets are closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable (X : Type u) [TopologicalSpace X]

/-- A singleton added to a network suffices at infinity. -/
theorem networkWeight_onePoint :
    networkWeight (OnePoint X) = networkWeight X :=
  le_antisymm (Standard.networkWeight_onePoint_le X)
    (networkWeight_le_of_isInducing OnePoint.isOpenEmbedding_coe.isInducing)

variable [KCSpace X]

/-- The compact cofinality is a lower bound for character at infinity. -/
theorem compactCofinality_le_character_onePoint :
    compactCofinality X ≤ character (OnePoint X) := by
  have h := aleph0_le_character (OnePoint X)
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff h).mp le_rfl OnePoint.infty
  let K (U : Set (OnePoint X)) := (OnePoint.some ⁻¹' U)ᶜ
  refine (compactCofinality_le_iff h).mpr ⟨K '' B, ?_, ?_, mk_image_le.trans hb⟩
  · rintro _ ⟨U, hu, rfl⟩
    exact ((OnePoint.isOpen_iff_of_mem (ho U hu).2).mp (ho U hu).1).2
  intro A ha
  obtain ⟨U, hu, hs⟩ := hr _ (OnePoint.isOpen_compl_image_coe.mpr
    ⟨KCSpace.isClosed_of_isCompact _ ha, ha⟩) OnePoint.infty_notMem_image_coe
  exact ⟨_, mem_image_of_mem _ hu, fun _ hx hxu ↦ hs hxu (mem_image_of_mem _ hx)⟩

/-- Compact cofinality and the original character determine character
after adjoining the point at infinity to a KC space. -/
theorem character_onePoint_eq :
    character (OnePoint X) = max (character X) (compactCofinality X) := by
  let κ := max (character X) (compactCofinality X)
  have hκ : ℵ₀ ≤ κ := (aleph0_le_character X).trans (le_max_left _ _)
  refine le_antisymm ((character_le_iff hκ).mpr ?_) (max_le
    (Standard.character_le_onePoint _) (compactCofinality_le_character_onePoint _))
  rintro (_ | x)
  · obtain ⟨F, hc, hf, hm⟩ := (compactCofinality_le_iff hκ).mp (le_max_right _ _)
    let V (K : Set X) := (OnePoint.some '' K)ᶜ
    refine ⟨V '' F, ?_, ?_, mk_image_le.trans hm⟩
    · rintro _ ⟨K, hk, rfl⟩
      exact ⟨OnePoint.isOpen_compl_image_coe.mpr
        ⟨KCSpace.isClosed_of_isCompact _ (hc _ hk), hc _ hk⟩, OnePoint.infty_notMem_image_coe⟩
    intro U hu hx
    obtain ⟨K, hk, hs⟩ := hf _ ((OnePoint.isOpen_iff_of_mem hx).mp hu).2
    refine ⟨_, mem_image_of_mem _ hk, ?_⟩
    rintro (_ | y) hy
    · exact hx
    exact by_contra fun hn ↦ hy (mem_image_of_mem _ (hs hn))
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hκ).mp (le_max_left _ _) x
  refine ⟨Set.image OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
  · rintro _ ⟨U, hu, rfl⟩
    exact ⟨OnePoint.isOpen_image_coe.mpr (ho U hu).1, mem_image_of_mem _ (ho U hu).2⟩
  intro U hu hx
  obtain ⟨b, hbB, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
  exact ⟨_, mem_image_of_mem _ hbB, image_subset_iff.mpr hs⟩

/-- Adding a local base at infinity to a base of the original space suffices. -/
theorem weight_onePoint_eq :
    weight (OnePoint X) = max (weight X) (compactCofinality X) := by
  let κ := max (weight X) (compactCofinality X)
  have hκ : ℵ₀ ≤ κ := (aleph0_le_weight X).trans (le_max_left _ _)
  refine le_antisymm ((weight_le_iff hκ).mpr ?_) (max_le
    (Standard.weight_le_of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding)
    ((compactCofinality_le_character_onePoint _).trans (character_le_weight _)))
  have h : character (OnePoint X) ≤ κ := (character_onePoint_eq X).trans_le
    (max_le_max (character_le_weight X) le_rfl)
  obtain ⟨B, hB, hm⟩ := (weight_le_iff hκ).mp (le_max_left _ _)
  obtain ⟨C, ho, hr, hc⟩ := (character_le_iff hκ).mp h OnePoint.infty
  refine ⟨Set.image OnePoint.some '' B ∪ C, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,
    (mk_union_le _ _).trans ((add_le_add (mk_image_le.trans hm) hc).trans_eq (add_eq_self hκ))⟩
  · rintro _ (⟨U, hu, rfl⟩ | hu)
    · exact OnePoint.isOpen_image_coe.mpr (hB.isOpen hu)
    exact (ho _ hu).1
  rintro (_ | x) U hx hu
  · obtain ⟨V, hv, hs⟩ := hr _ hu hx
    exact ⟨_, Or.inr hv, (ho _ hv).2, hs⟩
  obtain ⟨V, hv, hV, hs⟩ := hB.exists_subset_of_mem_open hx (hu.preimage OnePoint.continuous_coe)
  exact ⟨_, Or.inl (mem_image_of_mem _ hv), mem_image_of_mem _ hV, image_subset_iff.mpr hs⟩

/-- Pseudocharacter records how many compact sets are needed to cover X. -/
theorem pseudocharacter_onePoint_eq :
    pseudocharacter (OnePoint X) =
      max (pseudocharacter X) (compactCoveringNumber X) := by
  let : T1Space X := ⟨fun _ ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  let κ := max (pseudocharacter X) (compactCoveringNumber X)
  have hκ : ℵ₀ ≤ κ := (aleph0_le_pseudocharacter X).trans (le_max_left _ _)
  refine le_antisymm ((pseudocharacter_le_iff hκ).mpr ?_)
    (max_le (pseudocharacter_le_of_isEmbedding OnePoint.isOpenEmbedding_coe.isEmbedding) ?_)
  · rintro (_ | x)
    · obtain ⟨C, hc, hcov, hm⟩ := (compactCoveringNumber_le_iff hκ).mp (le_max_right _ _)
      let V (K : Set X) := (OnePoint.some '' K)ᶜ
      refine ⟨V '' C, ?_, subset_antisymm ?_ ?_, mk_image_le.trans hm⟩
      · rintro _ ⟨K, hk, rfl⟩
        exact OnePoint.isOpen_compl_image_coe.mpr
          ⟨KCSpace.isClosed_of_isCompact _ (hc _ hk), hc _ hk⟩
      · rintro (_ | y) hy
        · exact rfl
        obtain ⟨K, hk, hyK⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ y : y ∈ ⋃₀ C)
        exact (hy (V K) (mem_image_of_mem _ hk) (mem_image_of_mem _ hyK)).elim
      rintro _ rfl _ ⟨K, _, rfl⟩
      exact OnePoint.infty_notMem_image_coe
    obtain ⟨B, ho, hi, hb⟩ := (pseudocharacter_le_iff hκ).mp (le_max_left _ _) x
    let C := Set.image OnePoint.some '' B
    refine ⟨insert (OnePoint.some '' (univ : Set X)) C, ?_, subset_antisymm ?_ ?_, ?_⟩
    · rintro _ (rfl | ⟨U, hu, rfl⟩)
      · exact OnePoint.isOpen_image_coe.mpr isOpen_univ
      exact OnePoint.isOpen_image_coe.mpr (ho U hu)
    · intro y hy
      obtain ⟨z, _, rfl⟩ := hy _ (mem_insert _ _)
      have hz : z ∈ ⋂₀ B := fun U hu ↦ OnePoint.coe_injective.mem_set_image.mp
        (hy _ (mem_insert_of_mem _ (mem_image_of_mem _ hu)))
      exact congrArg OnePoint.some (show z = x by simpa [hi] using hz)
    · rintro _ rfl _ (rfl | ⟨U, hu, rfl⟩)
      · exact mem_image_of_mem _ (mem_univ _)
      exact mem_image_of_mem _ (mem_sInter.mp (hi.symm ▸ mem_singleton x : x ∈ ⋂₀ B) U hu)
    rw [insert_eq]
    exact (mk_union_le _ _).trans ((add_le_add
      ((le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hκ)
      (mk_image_le.trans hb)).trans_eq (add_eq_self hκ))
  have h := aleph0_le_pseudocharacter (OnePoint X)
  obtain ⟨B, ho, hi, hm⟩ := (pseudocharacter_le_iff h).mp le_rfl OnePoint.infty
  let K (U : Set (OnePoint X)) := (OnePoint.some ⁻¹' U)ᶜ
  refine (compactCoveringNumber_le_iff h).mpr ⟨K '' B, ?_, eq_univ_of_forall fun y ↦ ?_,
    mk_image_le.trans hm⟩
  · rintro _ ⟨U, hu, rfl⟩
    have hU : OnePoint.infty ∈ U := mem_sInter.mp (hi.symm ▸ mem_singleton _) U hu
    exact ((OnePoint.isOpen_iff_of_mem hU).mp (ho U hu)).2
  by_contra hn
  have hy : OnePoint.some y ∈ ⋂₀ B := fun U hu ↦ by_contra fun hU ↦
    hn (mem_sUnion.mpr ⟨K U, mem_image_of_mem _ hu, hU⟩)
  simp [hi] at hy

end TopologyByExample.Cardinals
