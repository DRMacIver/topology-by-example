/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianCrown
public import TopologyByExample.Theorems.ArtinianAttachmentCuts
public import TopologyByExample.Theorems.ArtinianMinMarks
import TopologyByExample.Theorems.ArtinianInflationSeparation
public import Mathlib.SetTheory.Cardinal.Basic
import Mathlib.Topology.Compactness.NhdsKer
import Mathlib.Tactic.TypeStar

/-!
# Compactness without coherence from paired isolated and closed points

The two least open neighbourhoods of different closed points
intersect in the entire original space. Even after deleting one
point, a tip and an old point remain to connect the two parts.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.TipPair

open MinChains (Marks)

variable {X : Type*} [TopologicalSpace X]

/-- The principal open of a tip is the indicated cone. -/
theorem ker_tip (i : Marks X) : nhdsKer {tip i} = cone i := by
  apply Set.Subset.antisymm
  · exact nhdsKer_minimal (by simp [cone]) (open_cone _)
  rintro _ (⟨x, rfl⟩ | he)
  · exact mem_nhdsKer_singleton.mpr (across _ _)
  rcases he with h | h
  · exact (show _ = link i from h) ▸ mem_nhdsKer_singleton.mpr (to_tip i)
  exact subset_nhdsKer h

variable [Nontrivial (Marks X)]

/-- Compactness follows from the finitely many tips. -/
theorem compact [ArtinianSpace X] : CompactSpace (TipPair X) := by
  have : Finite (Marks X) := MinChains.finite_marks
  have he : nhdsKer (range (tip : Marks X → TipPair X)) = univ := by
    apply eq_univ_of_forall
    rintro (x | i | i)
    · exact mem_nhdsKer_iff_specializes.mpr
        ⟨_, mem_range_self (Classical.arbitrary (Marks X)), across x _⟩
    · exact mem_nhdsKer_iff_specializes.mpr ⟨_, mem_range_self i, to_tip i⟩
    exact subset_nhdsKer (mem_range_self _)
  rw [← isCompact_univ_iff, ← he]
  exact (finite_range _).isCompact.nhdsKer

/-- Coherence would force compactness of the original space. -/
theorem not_coherent (hn : ¬CompactSpace X) : ¬CoherentSpace (TipPair X) := by
  intro h
  obtain ⟨i, j, hij⟩ := exists_pair_ne (Marks X)
  have hc : IsCompact (cone i ∩ cone j) := by
    apply h.isCompact_inter _ _ _ (IsOpen.isSaturated (open_cone _)) _
      (IsOpen.isSaturated (open_cone _))
    all_goals rw [← ker_tip]; exact isCompact_singleton.nhdsKer
  have he : cone i ∩ cone j = range old := by
    ext z
    cases z with
    | old x => simp [cone]
    | link l =>
      simpa [cone] using (fun he : l = i ↦ he.symm ▸ hij : l = i → l ≠ j)
    | tip l =>
      simpa [cone] using (fun he : l = i ↦ he.symm ▸ hij : l = i → l ≠ j)
  apply hn
  rwa [← isCompact_univ_iff, (old_open (X := X)).isEmbedding.isCompact_iff, image_univ, ← he]

/-- There is no cut point when at least two old points and two tips are present. -/
theorem no_cut [Nontrivial X] : ¬HasCutPoint (TipPair X) := by
  rintro ⟨p, hp⟩
  have h₁ : ∃ x, old x ≠ p := by
    cases p with
    | old x =>
      obtain ⟨y, hy⟩ := exists_ne x
      exact ⟨y, fun h ↦ hy (old.inj h)⟩
    | _ => exact ⟨Classical.arbitrary _, by simp⟩
  have h₂ : ∃ i, tip i ≠ p := by
    cases p with
    | tip i =>
      obtain ⟨j, hj⟩ := exists_ne i
      exact ⟨j, fun h ↦ hj (tip.inj h)⟩
    | _ => exact ⟨Classical.arbitrary _, by simp⟩
  obtain ⟨x, hx⟩ := h₁
  obtain ⟨i, hi⟩ := h₂
  let D := ({p}ᶜ : Set (TipPair X)) ∩ (range old ∪ range tip)
  have hd : IsPreconnected D := by
    have ht : tip i ∈ D := ⟨hi, Or.inr (mem_range_self _)⟩
    refine ChainAttachment.preconnected_of_links (singleton_subset_iff.mpr ht)
      isPreconnected_singleton ?_
    rintro _ ⟨hz, ⟨y, rfl⟩ | ⟨l, rfl⟩⟩
    · exact ⟨old y, ⟨hz, Or.inl (mem_range_self _)⟩, _, mem_singleton _,
        specializes_rfl, across _ _⟩
    exact ⟨old x, ⟨hx, Or.inl (mem_range_self _)⟩, _, mem_singleton _, across _ _, across _ _⟩
  refine hp (ChainAttachment.preconnected_of_links inter_subset_left hd ?_)
  rintro (y | j | l) hz
  · exact ⟨_, hz, _, ⟨hz, Or.inl (mem_range_self _)⟩, specializes_rfl, specializes_rfl⟩
  · by_cases h : tip j = p
    · have ho : old j.val ≠ p := by rw [← h]; simp
      exact ⟨_, ho, _, ⟨ho, Or.inl (mem_range_self _)⟩, to_link j, specializes_rfl⟩
    exact ⟨_, hz, _, ⟨h, Or.inr (mem_range_self _)⟩, specializes_rfl, to_tip j⟩
  exact ⟨_, hz, _, ⟨hz, Or.inr (mem_range_self _)⟩, specializes_rfl, specializes_rfl⟩


/-- Having two tips above each old point prevents collectionwise Hausdorffness. -/
theorem not_collectionwise [ArtinianSpace X] : ¬CollectionwiseHausdorffSpace (TipPair X) := by
  intro h
  obtain ⟨i, j, hij⟩ := exists_pair_ne (Marks X)
  have hi : IndiscreteFibres (fun _ ↦ 1) (id : TipPair X → TipPair X) :=
    ⟨IsInducing.id, Function.surjective_id, fun x ↦ mk_singleton x⟩
  have he := hi.collectionwiseHausdorff_iff.mp h _ _ _ (across i.val i) (across i.val j)
    (closed_tip i) rfl (closed_tip j) rfl
  exact hij (tip.inj he)

/-- Distinct isolated points still have intersecting closures. -/
theorem not_extremal : ¬ExtremallyDisconnected (TipPair X) := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne (Marks X)
  have ho (l : Marks X) : IsOpen ({old l.val} : Set (TipPair X)) := by
    simpa using old_open.isOpenMap _ l.property
  exact MultiMarks.not_extremal (fun h ↦ hij (Subtype.ext (old.inj h))) (ho i) (ho j)
    (across _ i) (across _ i)

omit [Nontrivial (Marks X)] in
/-- Only finitely many new points have been added. -/
theorem cardinality [ArtinianSpace X] [Infinite X] : #(TipPair X) = #X := by
  have : Finite (Marks X) := MinChains.finite_marks
  rw [mk_congr equivSum, mk_sum, lift_id, lift_id]
  exact Cardinal.add_eq_left (aleph0_le_mk X)
    ((mk_lt_aleph0_iff.mpr inferInstance).le.trans (aleph0_le_mk X))

end TopologyByExample.TipPair
