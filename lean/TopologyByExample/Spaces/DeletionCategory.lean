/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionBasics
public import TopologyByExample.Spaces.DeletionTails
public import TopologyByExample.Spaces.DeletionSubpara
import Mathlib.Topology.GDelta.Basic

/-!
# Baire spaces with countable deletions

If a hereditarily Lindelöf Baire space has no isolated points,
countable deletions preserve its Baire property. A countable dense
set before refinement obstructs two covering properties afterwards.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X] [T1Space X] [BaireSpace X]

/-- Every nonempty open subset of a crowded T₁ Baire space is uncountable. -/
theorem uncountable_open (hn : ¬HasIsolatedPoint X) (V : Set X) (hv : IsOpen V)
    (hne : V.Nonempty) : ¬V.Countable := by
  intro hc
  have := hc.to_subtype
  have hd : Dense (⋂ x : V, ({x.val}ᶜ : Set X)) :=
    dense_iInter_of_isOpen (fun _ ↦ isOpen_compl_singleton)
      fun x ↦ dense_compl_singleton_iff_not_open.mpr fun ho ↦ hn ⟨x.val, ho⟩
  obtain ⟨p, hp, h⟩ := hd.inter_open_nonempty _ hv hne
  exact mem_iInter.mp h ⟨p, hp⟩ rfl

/-- The refinement introduces no isolated points in a crowded T₁ Baire space. -/
theorem no_isolated (hn : ¬HasIsolatedPoint X) : ¬HasIsolatedPoint (CountableDeletion X) := by
  rintro ⟨p, hp⟩
  obtain ⟨V, hv, hx, hc⟩ := near_open hp (mem_singleton p)
  apply uncountable_open hn V hv ⟨_, hx⟩
  apply ((hc.union (countable_singleton p)).image out).mono
  intro y hy
  exact ⟨mk y, or_iff_not_imp_right.mpr fun h ↦ ⟨hy, h⟩, rfl⟩

variable [HereditarilyLindelofSpace X]

/-- Dense open sets are old dense opens up to countably many points.
Their countable intersections remain dense. -/
theorem baire (hn : ¬HasIsolatedPoint X) : BaireSpace (CountableDeletion X) := by
  refine ⟨fun U hu hd ↦ ?_⟩
  choose V hv hs hc using fun n ↦ open_difference (hu n)
  have hdv (n : ℕ) : Dense (V n) := by
    refine dense_iff_inter_open.mpr fun W hw ⟨x, hx⟩ ↦ ?_
    obtain ⟨p, hp, h⟩ :=
      (hd n).inter_open_nonempty _ (hw.preimage continuousOut) ⟨mk x, hx⟩
    exact ⟨out p, hp, hs _ h⟩
  refine dense_iff_inter_open.mpr fun A ha ⟨p, hp⟩ ↦ ?_
  obtain ⟨B, hb, hx, hB⟩ := near_open ha hp
  let C := (out ⁻¹' B \ A) ∪ ⋃ n, out ⁻¹' V n \ U n
  have ht : (out '' C).Countable := (hB.union (countable_iUnion hc)).image out
  have he : Dense (out '' C)ᶜ := by
    refine dense_iff_inter_open.mpr fun W hw hne ↦ ?_
    by_contra h
    exact uncountable_open hn W hw hne (ht.mono fun x hx ↦
      by_contra fun e ↦ h ⟨x, hx, e⟩)
  obtain ⟨y, hy, hyV, hyC⟩ := ((dense_iInter_of_isOpen hv hdv).inter_of_Gδ
    (IsGδ.iInter_of_isOpen hv) ht.isGδ_compl he).inter_open_nonempty _ hb ⟨_, hx⟩
  have hnot : mk y ∉ C := fun h ↦ hyC (mem_image_of_mem out h)
  refine ⟨mk y, by_contra fun e ↦ hnot (.inl ⟨hy, e⟩), mem_iInter.mpr fun n ↦ ?_⟩
  exact by_contra fun e ↦ hnot (.inr (mem_iUnion.mpr ⟨n, mem_iInter.mp hyV n, e⟩))

variable [Nonempty X] [SeparableSpace X]

/-- Both the countably metacompact and subparacompact covering axioms fail. -/
theorem covering_failures (hn : ¬HasIsolatedPoint X) :
    ¬CountablyMetacompactSpace (CountableDeletion X) ∧
    ¬SubparacompactSpace (CountableDeletion X) := by
  obtain ⟨D, hd, ht⟩ := dense_of_cofinite (bijective_out (X := X)) (uncountable_open hn)
    fun _ h _ hx ↦ near_open h hx
  have := baire hn
  have := closed_countable (X := X)
  have : Nonempty (CountableDeletion X) := ‹Nonempty X›
  exact ⟨not_countablyMetacompact_of_cofinite hd ht, not_subparacompact_of_cofinite hd ht⟩

end TopologyByExample.CountableDeletion
