/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.GDelta.Basic
import Mathlib.Order.Zorn
import Mathlib.Data.Set.Pairwise.Lattice
import Mathlib.Topology.Closure

/-!
# Local criteria for meagreness

A maximal family of disjoint open sets reduces the local criterion to countably many
nowhere dense sets, even in spaces without a countable base.

This file was written by Claude (Anthropic's AI model) and extracted by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- A set that is meagre in each member of a disjoint family of open sets is meagre in their
union. -/
theorem isMeagre_sUnion_inter {X : Type*} [TopologicalSpace X] {𝒰 : Set (Set X)}
    (ho : ∀ U ∈ 𝒰, IsOpen U) (hd : 𝒰.PairwiseDisjoint id) {S : Set X}
    (hS : ∀ U ∈ 𝒰, IsMeagre (U ∩ S)) : IsMeagre (⋃₀ 𝒰 ∩ S) := by
  have h : ∀ U : Set X, ∃ N : ℕ → Set X, U ∈ 𝒰 → (∀ n, IsNowhereDense (N n)) ∧
      U ∩ S ⊆ ⋃ n, N n := fun U ↦ by
    by_cases hU : U ∈ 𝒰
    · obtain ⟨T, hT, hTc, hcov⟩ := isMeagre_iff_countable_union_isNowhereDense.1 (hS U hU)
      rcases T.eq_empty_or_nonempty with rfl | hne
      · exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨fun _ ↦ isNowhereDense_empty, by simpa using hcov⟩⟩
      · obtain ⟨N, rfl⟩ := hTc.exists_eq_range hne
        exact ⟨N, fun _ ↦ ⟨fun n ↦ hT _ (mem_range_self n), by simpa using hcov⟩⟩
    · exact ⟨fun _ ↦ ∅, fun h ↦ absurd h hU⟩
  choose N hN using h
  refine (isMeagre_iUnion (f := fun n ↦ ⋃ U ∈ 𝒰, U ∩ N U n) fun n ↦
    IsNowhereDense.isMeagre ?_).mono ?_
  · refine subset_empty_iff.1 fun x hx ↦ ?_
    obtain ⟨y, hy, hyN⟩ := mem_closure_iff.1 (interior_subset hx) _ isOpen_interior hx
    obtain ⟨U, hU, hyU, -⟩ := mem_iUnion₂.1 hyN
    have : interior (closure (⋃ U ∈ 𝒰, U ∩ N U n)) ∩ U ⊆ closure (N U n) := by
      rintro z ⟨hz, hzU⟩
      refine mem_closure_iff.2 fun O hO hzO ↦ ?_
      obtain ⟨w, hw, hwN⟩ := mem_closure_iff.1 (interior_subset hz) (O ∩ U) (hO.inter (ho U hU))
        ⟨hzO, hzU⟩
      obtain ⟨V, hV, hwV, hwN⟩ := mem_iUnion₂.1 hwN
      obtain rfl : U = V := hd.elim_set hU hV w hw.2 hwV
      exact ⟨w, hw.1, hwN⟩
    have h1 := interior_maximal this (isOpen_interior.inter (ho U hU)) ⟨hy, hyU⟩
    rwa [show interior (closure (N U n)) = ∅ from (hN U hU).1 n] at h1
  · rintro x ⟨⟨U, hU, hxU⟩, hxS⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 ((hN U hU).2 ⟨hxU, hxS⟩)
    exact mem_iUnion.2 ⟨n, mem_iUnion₂.2 ⟨U, hU, hxU, hn⟩⟩

/-- A set that is meagre in some nonempty open subset of every nonempty open set is meagre. -/
theorem isMeagre_of_locally {X : Type*} [TopologicalSpace X] {S : Set X}
    (h : ∀ O : Set X, IsOpen O → O.Nonempty →
      ∃ U ⊆ O, IsOpen U ∧ U.Nonempty ∧ IsMeagre (U ∩ S)) : IsMeagre S := by
  obtain ⟨𝒰, h𝒰⟩ := zorn_subset {𝒰 : Set (Set X) | (∀ U ∈ 𝒰, IsOpen U ∧ IsMeagre (U ∩ S)) ∧
      𝒰.PairwiseDisjoint id} fun c hc hch ↦ ⟨⋃₀ c, ⟨fun U ⟨𝒱, h𝒱, hU⟩ ↦ (hc h𝒱).1 U hU,
        (pairwiseDisjoint_sUnion hch.directedOn).2 fun 𝒱 h𝒱 ↦ (hc h𝒱).2⟩,
        fun _ ↦ subset_sUnion_of_mem⟩
  have ho : IsOpen (⋃₀ 𝒰) := isOpen_sUnion fun U hU ↦ (h𝒰.prop.1 U hU).1
  have hd : IsNowhereDense (⋃₀ 𝒰)ᶜ := by
    rw [ho.isClosed_compl.isNowhereDense_iff]
    refine not_nonempty_iff_eq_empty.1 fun hne ↦ ?_
    obtain ⟨U, hUO, hU, hUne, hUm⟩ := h _ isOpen_interior hne
    have hdis : ∀ V ∈ 𝒰, Disjoint U V := fun V hV ↦ disjoint_left.2 fun x hx hxV ↦
      interior_subset (hUO hx) ⟨V, hV, hxV⟩
    have hmem : insert U 𝒰 ⊆ 𝒰 := h𝒰.le_of_ge
      ⟨forall_mem_insert.2 ⟨⟨hU, hUm⟩, h𝒰.prop.1⟩, h𝒰.prop.2.insert fun V hV _ ↦ hdis V hV⟩
      (subset_insert _ _)
    obtain ⟨x, hx⟩ := hUne
    exact interior_subset (hUO hx) ⟨U, hmem (mem_insert _ _), hx⟩
  refine (hd.isMeagre.union (isMeagre_sUnion_inter (fun U hU ↦ (h𝒰.prop.1 U hU).1) h𝒰.prop.2
    fun U hU ↦ (h𝒰.prop.1 U hU).2)).mono fun x hx ↦ ?_
  by_cases hh : x ∈ ⋃₀ 𝒰
  · exact .inr ⟨hh, hx⟩
  · exact .inl hh

end TopologyByExample
