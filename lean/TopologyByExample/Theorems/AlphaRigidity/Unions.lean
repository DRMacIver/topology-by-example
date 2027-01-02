/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsClosedHalf
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Closed unions for the full α-chain

Complete the closed union results with the case of α₁ and put them
together. This computes every α-property of compacta obtained by joining
two families along their first derivatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.Alpha

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {f : Y → X} {g : Z → X} {k : Kind}

private theorem one_piece {x : X} {s : ℕ → Set X} (hf : IsClosedEmbedding f)
    (h : Space .one Y) (hs : ∀ n, (s n).Countable ∧ Converges x (s n)) :
    ∃ A ⊆ ⋃ n, s n, Converges x A ∧ ∀ n, ((s n ∩ range f) \ A).Finite := by
  classical
  by_cases hi : ∃ n, (f ⁻¹' s n).Infinite
  · obtain ⟨m, hm⟩ := hi
    have hx : x ∈ range f := by
      by_contra hn
      have he := (hs m).2 _ (hf.isClosed_range.isOpen_compl.mem_nhds hn)
      exact hm ((he.preimage hf.injective.injOn).subset fun y hy ↦
        ⟨hy, fun h' ↦ h' (mem_range_self y)⟩)
    obtain ⟨y, rfl⟩ := hx
    let e n := if (f ⁻¹' s n).Infinite then n else m
    have he (n) : (f ⁻¹' s (e n)).Infinite := by
      unfold e
      split
      · assumption
      exact hm
    obtain ⟨B, hb, _, _, ht, hc⟩ := h.out y (fun n ↦ f ⁻¹' s (e n))
      (fun n ↦ ⟨(hs _).1.preimage hf.injective, he n, (hs _).2.trace hf.isEmbedding⟩)
      (by simp)
    refine ⟨f '' B, ?_, ht.map hf.continuous, fun n ↦ ?_⟩
    · rintro _ ⟨z, hz, rfl⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hb hz)
      exact mem_iUnion.mpr ⟨e n, hn⟩
    have hfin : (f ⁻¹' s n \ B).Finite := by
      by_cases hn : (f ⁻¹' s n).Infinite
      · simpa only [e, ite_eq_left hn] using hc n
      exact (not_infinite.mp hn).sdiff
    apply (hfin.image f).subset
    rintro _ ⟨⟨hz, z, rfl⟩, hn⟩
    exact ⟨z, ⟨hz, fun h' ↦ hn (mem_image_of_mem _ h')⟩, rfl⟩
  refine ⟨∅, empty_subset _, fun _ _ ↦ finite_empty.sdiff, fun n ↦ ?_⟩
  apply ((not_infinite.mp (not_exists.mp hi n)).image f).subset
  rintro _ ⟨⟨hz, z, rfl⟩, _⟩
  exact ⟨z, hz, rfl⟩

/-- The union of two closed α₁ subspaces has α₁. -/
theorem one_closed (hf : IsClosedEmbedding f) (hg : IsClosedEmbedding g)
    (hu : range f ∪ range g = univ) (hy : Space .one Y) (hz : Space .one Z) :
    Space .one X := by
  constructor
  intro x s hs _
  have h (n) := And.intro (hs n).1 (hs n).2.2
  obtain ⟨A, ha, ht, hc⟩ := one_piece hf hy h
  obtain ⟨B, hb, ht', hc'⟩ := one_piece hg hz h
  have hcap (n) : (s n \ (A ∪ B)).Finite := by
    refine ((hc n).union (hc' n)).subset fun z hz' ↦ ?_
    exact (hu.symm.subset (mem_univ z)).imp
      (fun h' ↦ ⟨⟨hz'.1, h'⟩, fun ha' ↦ hz'.2 (.inl ha')⟩)
      (fun h' ↦ ⟨⟨hz'.1, h'⟩, fun hb' ↦ hz'.2 (.inr hb')⟩)
  refine ⟨_, union_subset ha hb, (countable_iUnion fun n ↦ (hs n).1).mono
    (union_subset ha hb), fun h' ↦ (hs 0).2.1 (.of_sdiff (hcap 0) h'), ?_, hcap⟩
  intro U hU
  rw [union_sdiff_distrib]
  exact (ht U hU).union (ht' U hU)

/-- Every α-property is determined by its restrictions to the two members
of a closed cover. -/
theorem closed_cover_iff (hf : IsClosedEmbedding f) (hg : IsClosedEmbedding g)
    (hu : range f ∪ range g = univ) :
    Space k X ↔ Space k Y ∧ Space k Z := by
  refine ⟨fun h ↦ ⟨of_embedding hf.isEmbedding, of_embedding hg.isEmbedding⟩, ?_⟩
  rintro ⟨hy, hz⟩
  cases k with
  | one => exact one_closed hf hg hu hy hz
  | half => exact half_closed hf hg hu hy hz
  | two => exact two_closed hf hg hu hy hz
  | three => exact three_four_closed (.inl rfl) hf hg hu hy hz
  | four => exact three_four_closed (.inr rfl) hf hg hu hy hz

/-- Every α-property is preserved by a finite union of closed subspaces. -/
theorem finite_closed {I : Type*} (J : Finset I) {F : I → Set X}
    (hc : ∀ i, IsClosed (F i)) (hs : ∀ i, Space k (F i)) :
    Space k (⋃ i ∈ J, F i) := by
  classical
  induction J using Finset.induction_on with
  | empty =>
    have he : (⋃ i ∈ (∅ : Finset I), F i) = ∅ := by simp
    rw [he]
    exact ⟨fun z ↦ (notMem_empty _ z.property).elim⟩
  | @insert i J _ ih =>
    rw [Finset.set_biUnion_insert]
    let T := ⋃ j ∈ J, F j
    have ht : IsClosed T := J.finite_toSet.isClosed_biUnion (fun j _ ↦ hc j)
    have hf : IsClosedEmbedding (inclusion (show F i ⊆ F i ∪ T from subset_union_left)) :=
      .inclusion _ ((hc i).preimage continuous_subtypeVal)
    have hg : IsClosedEmbedding (inclusion (show T ⊆ F i ∪ T from subset_union_right)) :=
      .inclusion _ (ht.preimage continuous_subtypeVal)
    refine (closed_cover_iff hf hg ?_).mpr ⟨hs i, ih⟩
    exact eq_univ_of_forall fun z ↦ z.property.imp (fun h ↦ ⟨⟨z, h⟩, rfl⟩)
      (fun h ↦ ⟨⟨z, h⟩, rfl⟩)

end TopologyByExample.Alpha
