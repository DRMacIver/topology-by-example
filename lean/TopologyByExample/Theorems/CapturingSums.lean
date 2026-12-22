/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Sums with a space whose compact sets are captured

Assign countably many open neighbourhoods to every compact set. The compact
sets are captured if countably many of them suffice, in the sense that every
compact set lies in all the neighbourhoods assigned to one of them. Adding a
space with this property to a k-Menger space gives a k-Menger space, and
adding it to a k-Lindelöf space gives a k-Lindelöf space.

This file was written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- For every assignment of countably many open neighbourhoods to the compact
sets, there are countably many compact sets such that every compact set lies
in all the neighbourhoods of one of them. -/
@[expose] def Capturing (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ Φ : ℕ → Set X → Set X, (∀ n K, IsCompact K → IsOpen (Φ n K) ∧ K ⊆ Φ n K) →
    ∃ C : ℕ → Set X, (∀ l, IsCompact (C l)) ∧ ∀ K, IsCompact K → ∃ l, ∀ n, K ⊆ Φ n (C l)

/-- Finite selections from those members of the covers of a sum that contain a
fixed compact subset of the first summand. -/
private theorem select_right (h : Wins .compact .fin .sequence Y) (U : ℕ → Set (Set (X ⊕ Y)))
    (hU : ∀ n, Legal .compact (U n)) {K : Set X} (hK : IsCompact K) :
    ∃ S : ℕ → Set (Set (X ⊕ Y)), (∀ n, S n ⊆ U n ∧ (S n).Finite ∧ ∀ u ∈ S n, Sum.inl '' K ⊆ u) ∧
      ∀ L : Set Y, IsCompact L → ∃ n, ∃ u ∈ S n, Sum.inr '' L ⊆ u := by
  classical
  by_cases hw : ∃ n, ∃ u ∈ U n, Sum.inl '' K ⊆ u ∧ range Sum.inr ⊆ u
  · obtain ⟨n, u, hu, hk, hr⟩ := hw
    refine ⟨fun m ↦ {v | m = n ∧ v = u}, fun m ↦ ⟨?_, (finite_singleton u).subset fun v hv ↦ hv.2,
      ?_⟩, fun L _ ↦ ⟨n, u, ⟨rfl, rfl⟩, (image_subset_range _ _).trans hr⟩⟩
    · rintro _ ⟨rfl, rfl⟩
      exact hu
    · rintro _ ⟨-, rfl⟩
      exact hk
  obtain ⟨F, -, hF⟩ := h.out
  let V (n : ℕ) : Set (Set Y) := {v | ∃ u ∈ U n, Sum.inl '' K ⊆ u ∧ Sum.inr ⁻¹' u = v}
  have hc (n : ℕ) : Covers .compact (V n) := by
    intro L hL
    obtain ⟨u, hu, hs⟩ := (hU n).2.2.2 (Sum.inl '' K ∪ Sum.inr '' L)
      ((hK.image continuous_inl).union (IsCompact.image hL continuous_inr))
    exact ⟨_, ⟨u, hu, subset_union_left.trans hs, rfl⟩,
      image_subset_iff.mp (subset_union_right.trans hs)⟩
  have hV (n : ℕ) : Legal .compact (V n) := by
    refine ⟨?_, ?_, fun _ ↦ ?_, hc n⟩
    · obtain ⟨v, hv, -⟩ := hc n ∅ isCompact_empty
      exact ⟨v, hv⟩
    · rintro _ ⟨u, hu, -, rfl⟩
      exact ((hU n).2.1 u hu).preimage continuous_inr
    · rintro ⟨u, hu, hk, he⟩
      exact hw ⟨n, u, hu, hk, range_subset_iff.mpr fun y ↦ he.symm.subset (mem_univ y)⟩
  obtain ⟨hs, hcov⟩ := hF V hV
  choose! g hg hk he using fun n v (hv : v ∈ V n) ↦ hv
  refine ⟨fun n ↦ g n '' F V n, fun n ↦ ⟨?_, Set.Finite.image _ (hs n).2, ?_⟩, fun L hL ↦ ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact hg n v ((hs n).1 hv)
  · rintro _ ⟨v, hv, rfl⟩
    exact hk n v ((hs n).1 hv)
  · obtain ⟨v, hv, hL⟩ := hcov L hL
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    refine ⟨n, _, mem_image_of_mem _ hn, image_subset_iff.mpr ?_⟩
    rwa [he n v ((hs n).1 hn)]

/-- The sum of a space with captured compact sets and a k-Menger space is k-Menger. -/
theorem Capturing.sum_kMenger (hX : Capturing X) (hY : Wins .compact .fin .sequence Y) :
    Wins .compact .fin .sequence (X ⊕ Y) := by
  classical
  have main (U : ℕ → Set (Set (X ⊕ Y))) (hU : ∀ n, Legal .compact (U n)) :
      ∃ V : ℕ → Set (Set (X ⊕ Y)), (∀ n, V n ⊆ U n ∧ (V n).Finite) ∧
        Covers .compact (⋃ n, V n) := by
    have hex (l : ℕ) (K : Set X) : ∃ S : ℕ → Set (Set (X ⊕ Y)), IsCompact K →
        (∀ n, S n ⊆ U (Nat.pair l n) ∧ (S n).Finite ∧ ∀ u ∈ S n, Sum.inl '' K ⊆ u) ∧
          ∀ L : Set Y, IsCompact L → ∃ n, ∃ u ∈ S n, Sum.inr '' L ⊆ u := by
      by_cases hK : IsCompact K
      · obtain ⟨S, hS⟩ := select_right hY (fun n ↦ U (Nat.pair l n)) (fun n ↦ hU _) hK
        exact ⟨S, fun _ ↦ hS⟩
      · exact ⟨fun _ ↦ ∅, fun h ↦ (hK h).elim⟩
    choose S hS using hex
    obtain ⟨C, hC, hcap⟩ := hX
      (fun n K ↦ ⋂ u ∈ S n.unpair.1 K n.unpair.2, Sum.inl ⁻¹' u) fun n K hK ↦ by
        have h := (hS n.unpair.1 K hK).1 n.unpair.2
        exact ⟨h.2.1.isOpen_biInter fun u hu ↦ ((hU _).2.1 u (h.1 hu)).preimage continuous_inl,
          subset_iInter₂ fun u hu ↦ image_subset_iff.mp (h.2.2 u hu)⟩
    refine ⟨fun n ↦ S n.unpair.1 (C n.unpair.1) n.unpair.2, fun n ↦ ?_, fun K hK ↦ ?_⟩
    · have h := (hS n.unpair.1 _ (hC n.unpair.1)).1 n.unpair.2
      rw [Nat.pair_unpair] at h
      exact ⟨h.1, h.2.1⟩
    · obtain ⟨l, hl⟩ := hcap _ (Topology.IsClosedEmbedding.inl.isCompact_preimage hK)
      obtain ⟨n, u, hu, hL⟩ := (hS l _ (hC l)).2 _
        (Topology.IsClosedEmbedding.inr.isCompact_preimage hK)
      have h := hl (Nat.pair l n)
      rw [Nat.unpair_pair] at h
      refine ⟨u, mem_iUnion.mpr ⟨Nat.pair l n, by rwa [Nat.unpair_pair]⟩, ?_⟩
      rintro (x | y) hx
      · exact mem_iInter₂.mp (h hx) u hu
      · exact hL (mem_image_of_mem _ hx)
  choose! V hV hc using main
  refine ⟨V, fun U W n h ↦ ?_, fun U hU ↦ ⟨hV U hU, hc U hU⟩⟩
  rw [show U = W from funext fun i ↦ h i trivial]

/-- The sum of a space with captured compact sets and a k-Lindelöf space is k-Lindelöf. -/
theorem Capturing.sum_kLindelof (hX : Capturing X) (hY : CountableSubcover .compact Y) :
    CountableSubcover .compact (X ⊕ Y) := by
  classical
  refine ⟨fun U hU ↦ ?_⟩
  have hex (K : Set X) : ∃ u : ℕ → Set (X ⊕ Y), IsCompact K →
      (∀ n, u n ∈ U ∧ Sum.inl '' K ⊆ u n) ∧
        ∀ L : Set Y, IsCompact L → ∃ n, Sum.inr '' L ⊆ u n := by
    by_cases hK : IsCompact K
    swap
    · exact ⟨fun _ ↦ ∅, fun h ↦ (hK h).elim⟩
    by_cases hw : ∃ u ∈ U, Sum.inl '' K ⊆ u ∧ range Sum.inr ⊆ u
    · obtain ⟨u, hu, hk, hr⟩ := hw
      exact ⟨fun _ ↦ u, fun _ ↦ ⟨fun _ ↦ ⟨hu, hk⟩, fun L _ ↦
        ⟨0, (image_subset_range _ _).trans hr⟩⟩⟩
    let V : Set (Set Y) := {v | ∃ u ∈ U, Sum.inl '' K ⊆ u ∧ Sum.inr ⁻¹' u = v}
    have hc : Covers .compact V := by
      intro L hL
      obtain ⟨u, hu, hs⟩ := hU.2.2.2 (Sum.inl '' K ∪ Sum.inr '' L)
        ((hK.image continuous_inl).union (IsCompact.image hL continuous_inr))
      exact ⟨_, ⟨u, hu, subset_union_left.trans hs, rfl⟩,
        image_subset_iff.mp (subset_union_right.trans hs)⟩
    have hV : Legal .compact V := by
      refine ⟨?_, ?_, fun _ ↦ ?_, hc⟩
      · obtain ⟨v, hv, -⟩ := hc ∅ isCompact_empty
        exact ⟨v, hv⟩
      · rintro _ ⟨u, hu, -, rfl⟩
        exact (hU.2.1 u hu).preimage continuous_inr
      · rintro ⟨u, hu, hk, he⟩
        exact hw ⟨u, hu, hk, range_subset_iff.mpr fun y ↦ he.symm.subset (mem_univ y)⟩
    obtain ⟨W, hW, hcount, hcov⟩ := hY.out V hV
    obtain ⟨w, hw', -⟩ := hcov ∅ isCompact_empty
    obtain ⟨e, he⟩ := hcount.exists_eq_range ⟨w, hw'⟩
    choose u hu hk hp using fun n ↦ hW (he.symm.subset (mem_range_self n))
    refine ⟨u, fun _ ↦ ⟨fun n ↦ ⟨hu n, hk n⟩, fun L hL ↦ ?_⟩⟩
    obtain ⟨v, hv, hs⟩ := hcov L hL
    obtain ⟨n, rfl⟩ := he.subset hv
    exact ⟨n, image_subset_iff.mpr (by rwa [hp n])⟩
  choose u hu using hex
  obtain ⟨C, hC, hcap⟩ := hX (fun n K ↦ Sum.inl ⁻¹' u K n) fun n K hK ↦
    ⟨(hU.2.1 _ ((hu K hK).1 n).1).preimage continuous_inl, image_subset_iff.mp ((hu K hK).1 n).2⟩
  refine ⟨range fun p : ℕ × ℕ ↦ u (C p.1) p.2, ?_, countable_range _, fun K hK ↦ ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact ((hu _ (hC p.1)).1 p.2).1
  obtain ⟨l, hl⟩ := hcap _ (Topology.IsClosedEmbedding.inl.isCompact_preimage hK)
  obtain ⟨n, hn⟩ := (hu _ (hC l)).2 _ (Topology.IsClosedEmbedding.inr.isCompact_preimage hK)
  refine ⟨_, ⟨(l, n), rfl⟩, ?_⟩
  rintro (x | y) hx
  · exact hl n hx
  · exact hn (mem_image_of_mem _ hx)

end TopologyByExample.CoverGames
