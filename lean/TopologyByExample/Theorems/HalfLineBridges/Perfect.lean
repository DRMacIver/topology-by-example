/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.RegularDense
public import TopologyByExample.Theorems.HalfLineBridges.High

/-!
# Passing the closed Gδ property to the two circles

Away from the centres all but countably many points have closed
neighbourhood bases. Lindelöfness on this part gives a countable
family of closed sets inside any given open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

theorem closed_extension [GDeltaSpace X] {f : X → Y} (hf : IsClosedEmbedding f)
    {F : Set Y} (hF : IsClosed F) : IsGδ (F ∪ (range f)ᶜ) := by
  obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp
    (GDeltaSpace.out (hF.preimage hf.continuous))
  refine isGδ_iff_eq_iInter_nat.mpr
    ⟨fun n ↦ (f '' (U n)ᶜ)ᶜ, fun n ↦ (hf.isClosedMap _ (ho n).isClosed_compl).isOpen_compl, ?_⟩
  ext y
  constructor
  · intro hy
    refine mem_iInter.mpr fun n ↦ ?_
    rintro ⟨x, hx, rfl⟩
    have hx' : x ∈ f ⁻¹' F := hy.resolve_right (fun h ↦ h (mem_range_self _))
    rw [he] at hx'
    exact hx (mem_iInter.mp hx' n)
  intro hy
  by_cases h : y ∈ range f
  · obtain ⟨x, rfl⟩ := h
    left
    change x ∈ f ⁻¹' F
    rw [he]
    exact mem_iInter.mpr fun n ↦ by
      by_contra hn
      exact mem_iInter.mp hy n ⟨x, hn, rfl⟩
  exact Or.inr h

theorem regular_part {S F : Set Y} (hs : IsLindelof S) (hF : IsClosed F)
    (hr : ∀ y ∈ S, RegularPoint y ∧ y ∉ F) :
    ∃ V, IsGδ V ∧ F ⊆ V ∧ Disjoint S V := by
  choose U hu hc hs' using fun y (hy : y ∈ S) ↦
    (hr y hy).1 Fᶜ (hF.isOpen_compl.mem_nhds (hr y hy).2)
  obtain ⟨J, hj, hsub⟩ := hs.elim_nhds_subcover' U hu
  refine ⟨⋂ j ∈ J, (U j.val j.property)ᶜ, IsGδ.biInter_of_isOpen hj
    (fun j _ ↦ (hc _ j.property).isOpen_compl), ?_, ?_⟩
  · exact subset_iInter₂ fun j _ y hy hy' ↦ hs' j.val j.property hy' hy
  rw [disjoint_left]
  intro y hy hy'
  obtain ⟨j, hj', hu⟩ := mem_iUnion₂.mp (hsub hy)
  exact mem_iInter₂.mp hy' j hj' hu

theorem circle_small {k : Loop → Y} (hk : Continuous k)
    {S : Set Y} (hs : S ⊆ range k) : IsLindelof S := by
  have := second_countable
  have hl : IsLindelof (k ⁻¹' S) := IsLindelof.of_coe
  simpa only [image_preimage_eq_inter_range, inter_eq_self_of_subset_left hs] using hl.image hk

omit [TopologicalSpace X] in
theorem remainder_small (T : Layout X) [Countable T.leaf] {S : Set (Space T)}
    (hs : S ⊆ (range (embed T))ᶜ) : IsLindelof S := by
  have ha : IsLindelof (S ∩ range (blocks T)) :=
    circle_small (open_blocks T).continuous inter_subset_right
  have hb : IsLindelof (S ∩ range (bridges T)) :=
    circle_small (open_bridges T).continuous inter_subset_right
  rw [complement] at hs
  simpa only [← inter_union_distrib_left, inter_eq_self_of_subset_left hs] using ha.union hb

theorem gdelta_transfer [T1Space X] [GDeltaSpace X] (T : Layout X) [Countable T.leaf]
    (h : Realizes T) : GDeltaSpace (Space T) := by
  have := t1 T
  constructor
  intro F hF
  let S := (range (embed T))ᶜ ∩ (exceptions T)ᶜ ∩ Fᶜ
  have hr : ∀ y ∈ S, RegularPoint y ∧ y ∉ F :=
    fun _ hy ↦ ⟨outside T h hy.1.1 hy.1.2, hy.2⟩
  obtain ⟨V, hv, hv', hd⟩ := regular_part (remainder_small T
    (show S ⊆ _ from fun _ hy ↦ hy.1.1)) hF hr
  have he : F = (F ∪ (range (embed T))ᶜ) ∩ V ∩ ((exceptions T) \ F)ᶜ := by
    ext y
    constructor
    · exact fun hy ↦ ⟨⟨.inl hy, hv' hy⟩, fun hh ↦ hh.2 hy⟩
    rintro ⟨⟨hy, hy'⟩, hy''⟩
    by_contra hn
    exact disjoint_left.mp hd ⟨⟨hy.resolve_left hn, fun hh ↦ hy'' ⟨hh, hn⟩⟩, hn⟩ hy'
  exact he.symm ▸ ((closed_extension (embedding T h) hF).inter hv).inter
    ((exceptions_countable T).mono sdiff_subset).isGδ_compl

end Bands

end TopologyByExample.HalfLineBridges
