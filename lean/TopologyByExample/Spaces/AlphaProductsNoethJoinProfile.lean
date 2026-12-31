/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaProductsNoethJoinSpace

/-!
# Properties of the ordinal pair with a space of endpoints

Nonempty opens contain almost all countable ordinals in the sense
that only countably many are missed. Compactness, compact generation,
and a countable network pass from the original spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalJoin

variable {Y : Type} [TopologicalSpace Y] [Nonempty Y]

omit [TopologicalSpace Y] [Nonempty Y] in
/-- An ordinal copy and the endpoint space cover the whole space. -/
theorem cover (y : Y) : range (copy y) ∪ range tip = Set.univ := by
  refine eq_univ_of_forall fun z ↦ ?_
  rcases cases_point z with ⟨a, rfl⟩ | ⟨w, rfl⟩
  · exact .inl ⟨OrdinalPair.base a, rfl⟩
  exact .inr (mem_range_self w)

instance [CompactSpace Y] : CompactSpace (Point Y) := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  constructor
  rw [← cover y]
  exact (isCompact_range (copy_continuous y)).union (isCompact_range tip_continuous)

omit [Nonempty Y] in
/-- The final topology of compactly generated spaces is compactly generated. -/
theorem generated [CompactlyGeneratedSpace Y] : CompactlyGeneratedSpace (Point Y) := by
  have : CompactlyGeneratedSpace OrdinalPair.Space := OrdinalPair.compactlyGenerated
  refine compactlyGeneratedSpace_of_isClosed fun A h ↦ closed_iff.mpr ⟨?_, ?_⟩
  · refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦ ?_
    exact h K (tip ∘ f) (tip_continuous.comp hf)
  intro y
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦ ?_
  exact h K (copy y ∘ f) ((copy_continuous y).comp hf)

/-- A network from the Cantor coordinates and the inserted space. -/
theorem network (hy : CountableNetwork Y) : CountableNetwork (Point Y) := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨N, hn, hN⟩ := network_piece ((copy_continuous y).comp OrdinalPair.coded_continuous)
  obtain ⟨M, hm, hM⟩ := hy.out
  refine ⟨⟨_, hn.union (hm.image (Set.image tip)), fun z U hu hz ↦ ?_⟩⟩
  rcases cases_point z with ⟨a, rfl⟩ | ⟨w, rfl⟩
  · have hr : base a ∈ range (copy y ∘ OrdinalPair.coded) :=
      ⟨OrdinalPair.codes a, congrArg (copy y) (OrdinalPair.coded_codes a)⟩
    obtain ⟨s, hs, hsa, hsub⟩ := hN _ hr U hu hz
    exact ⟨s, .inl hs, hsa, hsub⟩
  obtain ⟨s, hs, hsw, hsub⟩ := hM w _ (hu.preimage tip_continuous) hz
  exact ⟨_, .inr (mem_image_of_mem _ hs), mem_image_of_mem tip hsw, image_subset_iff.mpr hsub⟩

omit [TopologicalSpace Y] in
private theorem hits_copy {U : Set (Point Y)} (hu : U.Nonempty) :
    ∃ y : Y, (copy y ⁻¹' U).Nonempty := by
  obtain ⟨z, hz⟩ := hu
  rcases cases_point z with ⟨a, rfl⟩ | ⟨w, rfl⟩
  · obtain ⟨y⟩ := (inferInstance : Nonempty Y)
    exact ⟨y, OrdinalPair.base a, hz⟩
  exact ⟨w, OrdinalPair.top, hz⟩

/-- Each nonempty open set contains all but countably many old ordinals. -/
theorem large {U : Set (Point Y)} (ho : IsOpen U) (hu : U.Nonempty) :
    (base ⁻¹' U)ᶜ.Countable := by
  obtain ⟨y, z, hz⟩ := hits_copy hu
  have hc := OrdinalPair.small (ho.preimage (copy_continuous y)).isClosed_compl
    (not_not.mpr hz)
  exact hc.preimage OrdinalPair.base_inj

omit [TopologicalSpace Y] [Nonempty Y] in
private theorem meet {U V : Set (Point Y)} (hu : (base ⁻¹' U)ᶜ.Countable)
    (hv : (base ⁻¹' V)ᶜ.Countable) : (U ∩ V).Nonempty := by
  have he : (base ⁻¹' U)ᶜ ∪ (base ⁻¹' V)ᶜ ≠ Set.univ := by
    intro he
    exact not_countable (α := OmegaOne) (countable_univ_iff.mp (he ▸ hu.union hv))
  obtain ⟨a, ha⟩ := nonempty_compl.mpr he
  exact ⟨base a, not_not.mp fun h ↦ ha (.inl h), not_not.mp fun h ↦ ha (.inr h)⟩

instance : PreirreducibleSpace (Point Y) where
  isPreirreducible_univ _ _ hu hv hn hm := by
    obtain ⟨a, ha, hb⟩ := meet (large hu (hn.mono inter_subset_right))
      (large hv (hm.mono inter_subset_right))
    exact ⟨a, trivial, ha, hb⟩

instance : BaireSpace (Point Y) where
  baire_property U ho hd := by
    refine dense_iff_inter_open.mpr fun V hv hn ↦ meet (large hv hn) ?_
    rw [preimage_iInter, compl_iInter]
    exact countable_iUnion fun n ↦ large (ho n) (hd n).nonempty

omit [TopologicalSpace Y] [Nonempty Y] in
/-- A countable set of endpoints gives cardinality ℵ₁. -/
theorem size [Countable Y] : #(Point Y) = ℵ₁ := by
  change #((Ordinal.omega 1).ToType ⊕ Y) = _
  rw [mk_sum, lift_id, lift_id, mk_toType, Ordinal.card_omega]
  exact Cardinal.add_eq_left aleph0_lt_aleph_one.le (mk_le_aleph0.trans aleph0_lt_aleph_one.le)

end TopologyByExample.OrdinalJoin
