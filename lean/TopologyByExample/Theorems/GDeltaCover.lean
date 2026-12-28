/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Data.Set.Countable
import Mathlib.Tactic.TypeStar

/-!
# Compact sets and countable covers by Gδ sets

For a compact set covered by countably many Gδ sets there is
a Gδ superset inside their union. We also record the σ-ideal
of sets covered by countably many members of a fixed family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.GDeltaCover

variable {X : Type*} {G : Set (Set X)} {A B : Set X}

/-- The set is covered by countably many members of the given family. -/
@[expose] def CountablyCovered (G : Set (Set X)) (A : Set X) : Prop :=
  ∃ D ⊆ G, D.Countable ∧ A ⊆ ⋃₀ D

namespace CountablyCovered

/-- A subset needs no more cover members. -/
theorem mono (h : CountablyCovered G A) (hs : B ⊆ A) : CountablyCovered G B := by
  obtain ⟨D, hd, hc, he⟩ := h
  exact ⟨D, hd, hc, hs.trans he⟩

/-- A single member suffices for itself. -/
theorem of_mem (h : A ∈ G) : CountablyCovered G A :=
  ⟨{A}, singleton_subset_iff.mpr h, countable_singleton _, subset_sUnion_of_mem rfl⟩

/-- Countably many countable subfamilies suffice for the union. -/
theorem sUnion {D : Set (Set X)} (hd : D.Countable)
    (h : ∀ A ∈ D, CountablyCovered G A) : CountablyCovered G (⋃₀ D) := by
  choose U hu hc hs using h
  refine ⟨⋃ A, ⋃ ha : A ∈ D, U A ha, iUnion₂_subset hu,
    hd.biUnion hc, sUnion_subset fun A ha ↦ ?_⟩
  exact (hs A ha).trans (sUnion_mono (subset_iUnion₂ A ha))

/-- A sequence of countably covered sets has countably covered union. -/
theorem iUnion {ι : Type*} [Countable ι] {S : ι → Set X}
    (h : ∀ i, CountablyCovered G (S i)) : CountablyCovered G (⋃ i, S i) :=
  sUnion (countable_range _) (forall_mem_range.mpr h)

/-- Countably many cover members still suffice after adjoining one more. -/
theorem union (h : CountablyCovered G A) (h' : CountablyCovered G B) :
    CountablyCovered G (A ∪ B) := by
  obtain ⟨D, hd, hc, he⟩ := h
  obtain ⟨U, hu, hu', hs⟩ := h'
  exact ⟨D ∪ U, union_subset hd hu, hc.union hu',
    sUnion_union D U ▸ union_subset_union he hs⟩

end CountablyCovered

variable [TopologicalSpace X]

/-- A compact subset of a countable union of Gδ sets sits inside
a single Gδ set contained in that union. -/
theorem exists_intermediate {K : Set X} (hk : IsCompact K)
    (hc : G.Countable) (ho : ∀ A ∈ G, IsGδ A) (hs : K ⊆ ⋃₀ G) :
    ∃ H : Set X, IsGδ H ∧ K ⊆ H ∧ H ⊆ ⋃₀ G := by
  choose V hv he using fun A : G ↦ (ho _ A.property).eq_iInter_nat
  have : Countable G := hc.to_subtype
  let B := ⋃ A : G, range (V A)
  have hb : B.Countable := countable_iUnion fun _ ↦ countable_range _
  have hop : ∀ U ∈ B, IsOpen U := forall_mem_iUnion.mpr fun _ ↦ forall_mem_range.mpr (hv _)
  let C := {D : Set (Set X) | D.Finite ∧ D ⊆ B ∧ K ⊆ ⋃₀ D}
  have hc' : C.Countable := by
    apply (countable_ofPred_finite_subset hb).mono
    exact fun _ h ↦ ⟨h.1, h.2.1⟩
  refine ⟨⋂₀ (sUnion '' C), ⟨sUnion '' C, forall_mem_image.mpr fun D hd ↦
    isOpen_sUnion fun U hu ↦ hop _ (hd.2.1 hu), hc'.image _, rfl⟩,
    subset_sInter fun _ h ↦ ?_, ?_⟩
  · obtain ⟨D, hd, rfl⟩ := h
    exact hd.2.2
  intro x hx
  by_contra hn
  let T := {U ∈ B | x ∉ U}
  have ht : K ⊆ ⋃ U ∈ T, U := by
    intro y hy
    obtain ⟨A, ha, hA⟩ := mem_sUnion.mp (hs hy)
    let a : G := ⟨A, ha⟩
    have hxa : x ∉ a.val := fun h ↦ hn (mem_sUnion.mpr ⟨_, ha, h⟩)
    rw [he, mem_iInter] at hxa
    obtain ⟨i, hi⟩ := not_forall.mp hxa
    exact mem_iUnion₂.mpr ⟨V a i, ⟨mem_iUnion.mpr ⟨a, mem_range_self i⟩, hi⟩,
      mem_iInter.mp (show y ∈ ⋂ n, V a n by rw [← he]; exact hA) i⟩
  obtain ⟨D, hd, hf, hK⟩ := hk.elim_finite_subcover_image (b := T)
    (fun U h ↦ hop U h.1) ht
  have hD : D ∈ C := ⟨hf, fun _ h ↦ (hd h).1, by rwa [sUnion_eq_biUnion]⟩
  obtain ⟨U, hu, hux⟩ := mem_sUnion.mp (mem_sInter.mp hx _ (mem_image_of_mem _ hD))
  exact (hd hu).2 hux

/-- The intermediate Gδ set inherits the countable covering. -/
theorem CountablyCovered.enlarge (h : CountablyCovered G A) (hk : IsCompact A)
    (ho : ∀ U ∈ G, IsGδ U) :
    ∃ H : Set X, IsGδ H ∧ A ⊆ H ∧ CountablyCovered G H := by
  obtain ⟨D, hd, hc, hs⟩ := h
  obtain ⟨H, ho, hk, he⟩ := exists_intermediate hk hc (fun _ hu ↦ ho _ (hd hu)) hs
  exact ⟨H, ho, hk, D, hd, hc, he⟩

end TopologyByExample.GDeltaCover
