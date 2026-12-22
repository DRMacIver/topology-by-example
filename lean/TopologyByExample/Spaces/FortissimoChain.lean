/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UpperChain.Order
public import TopologyByExample.Spaces.UpperChain.Local
public import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.LeafBundle032
import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Spaces.SparseTwin033
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# A Scott chain above the Fortissimo space

A countable chain removes all isolated points and supplies a countable
π-base. The closed lower layer still detects failure of compact generation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.FortissimoChain

open FortissimoCardinalities UpperChain

/-- The lower layer, with its point of uncountable character. -/
abbrev Lower := Fortissimo AlephOne

/-- The Fortissimo space with the upper Scott chain. -/
abbrev Point := UpperChain.Point Lower

local notation "ι₀" => UpperChain.Point.lower (K := Lower)
local notation "ι₁" => UpperChain.Point.upper (K := Lower)

/-- The lower trace of every compact set is finite. -/
theorem finite_lower {K : Set Point} (h : IsCompact K) : (ι₀ ⁻¹' K).Finite :=
  AnticompactSpace.finite_of_isCompact _ (lowerEmbedding.isCompact_preimage h)

/-- The isolated ordinals in the lower layer are closed on every compact test
space, but not closed in the whole space. -/
theorem not_generated : ¬CompactlyGeneratedSpace Point := by
  intro h
  let A : Set Lower := {Fortissimo.point}ᶜ
  have hc : IsClosed (ι₀ '' A) := by
    rw [CompactlyCoherentSpace.isClosed_iff]
    intro K hK
    have he : K ∩ ι₀ '' A = ι₀ '' ((ι₀ ⁻¹' K) ∩ A) := by
      ext z
      constructor
      · rintro ⟨hz, x, hx, rfl⟩
        exact ⟨x, ⟨hz, hx⟩, rfl⟩
      · rintro ⟨x, ⟨hx, ha⟩, rfl⟩
        exact ⟨hx, x, ha, rfl⟩
    rw [← Subtype.preimage_coe_inter_self, inter_comm, he]
    exact (lowerEmbedding.isClosedMap _ ((finite_lower hK).inter_of_left A).isClosed).preimage_val
  have hh := hc.preimage lowerEmbedding.continuous
  rw [preimage_image_eq _ lowerEmbedding.injective] at hh
  have := alephOne_uncountable
  exact Fortissimo.not_isOpen_singleton_point (X := AlephOne) (isClosed_compl_iff.mp hh)

/-- The chain adds only countably many points. -/
theorem cardinal : #Point = ℵ₁ := by
  let e : Lower ⊕ NatTopScottSpace ≃ Point :=
    { toFun := Sum.elim ι₀ ι₁
      invFun := fun z ↦ match z with
        | UpperChain.Point.lower x => .inl x
        | UpperChain.Point.upper x => .inr x
      left_inv := by rintro (x | x) <;> rfl
      right_inv := by rintro (x | x) <;> rfl }
  rw [← Cardinal.mk_congr e, Cardinal.mk_sum, alephOne_cardinal, lift_id, lift_id]
  exact Cardinal.add_eq_left (aleph0_le_aleph _)
    (Cardinal.mk_le_aleph0.trans (aleph0_le_aleph _))

/-- Lower local bases extend by adjoining the upper chain. -/
theorem wellBased : RadialMore.WellBased Point := by
  constructor
  intro z
  cases z with
  | upper x =>
    rw [← upperEmbedding.map_nhds_eq]
    exact (RadialMore.based_countable (𝓝 x)).map _
  | lower x =>
    obtain ⟨I, hI, lo, wf, B, hB⟩ := RadialMore.fort.out x
    refine ⟨I, hI, lo, wf, fun i ↦ ι₀ '' B i ∪ range ι₁, ?_, ?_⟩
    · apply hasBasis_iff.mpr
      intro U
      constructor
      · intro hu
        have hu' : ι₀ ⁻¹' U ∈ 𝓝 x :=
          lowerEmbedding.continuous.continuousAt.preimage_mem_nhds hu
        obtain ⟨i, hi⟩ := hB.mem_iff.mp hu'
        refine ⟨i, trivial, union_subset (image_subset_iff.mpr hi) ?_⟩
        rintro _ ⟨y, rfl⟩
        exact specializes_iff_pure.mp (upper_specializes_lower y x) hu
      · rintro ⟨i, _, hi⟩
        have hb : B i ∈ 𝓝 x := hB.mem_iff.mpr ⟨i, Subset.rfl⟩
        obtain ⟨W, hW, ho, hx⟩ := mem_nhds_iff.mp hb
        have hop : IsOpen (ι₀ '' W ∪ range ι₁) := by
          refine ⟨?_, ?_, fun _ _ y ↦ Or.inr (mem_range_self y)⟩
          · have he : ι₀ ⁻¹' (ι₀ '' W ∪ range ι₁) = W := by ext; simp
            rwa [he]
          · have he : ι₁ ⁻¹' (ι₀ '' W ∪ range ι₁) = Set.univ := by ext; simp
            rw [he]
            exact isOpen_univ
        exact mem_nhds_iff.mpr ⟨_, (union_subset_union (image_mono hW) Subset.rfl).trans hi,
          hop, Or.inl (mem_image_of_mem _ hx)⟩
    · exact fun _ _ hij ↦ union_subset_union (image_mono (hB.antitone hij)) Subset.rfl

/-- Closed singletons distinguish the layers, so the invariant cover criterion applies. -/
theorem compactOpen : CompactOpenHomeoGroup Point := by
  have := alephOne_uncountable
  have : AlmostDiscreteSpace Lower := Fortissimo.almostDiscreteSpace
  have : CompactOpenHomeoGroup Lower := HomeoGroups.scattered_anticompact_compactOpenHomeoGroup
  exact UpperChain.compactOpen_of_base

end TopologyByExample.FortissimoChain
