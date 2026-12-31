/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
import Mathlib.Tactic.Lemma

/-!
# Small intersections of residual sets under Martin's axiom

For each dense open set, a condition can promise to put all subsequent basic open
sets inside it. The generic family consists of countably many dense open sets.
For each promise all but finitely many of these sets fulfil it. This argument
also works on the closed subspaces of Cantor space used for relative continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.SetTheory

open Set Filter Topology TopologicalSpace Cardinal Order

variable {X : Type}

private structure Patch (B D : Set (Set X)) where
  patches : Finset (ℕ × B)
  promises : Finset D

private instance (B D : Set (Set X)) : Nonempty (Patch B D) := ⟨⟨∅, ∅⟩⟩

private instance (B D : Set (Set X)) : Preorder (Patch B D) where
  le p q := p.patches ⊆ q.patches ∧ p.promises ⊆ q.promises ∧
    ∀ a ∈ q.patches, a ∉ p.patches → ∀ d ∈ p.promises, a.2.val ⊆ d.val
  le_refl _ := ⟨subset_rfl, subset_rfl, fun _ h hn ↦ absurd h hn⟩
  le_trans _ q _ h k := by
    refine ⟨h.1.trans k.1, h.2.1.trans k.2.1, fun a ha hn d hd ↦ ?_⟩
    by_cases hq : a ∈ q.patches
    · exact h.2.2 a hq hn d hd
    · exact k.2.2 a ha hq d (h.2.1 hd)

private lemma patch_ccc (B D : Set (Set X)) [Countable B] : CCC (Patch B D) := by
  classical
  intro A hA
  have hi : Set.InjOn Patch.patches A := by
    intro p hp q hq he
    by_contra hn
    apply hA p hp q hq hn
    refine ⟨⟨p.patches, p.promises ∪ q.promises⟩, ⟨subset_rfl, Finset.subset_union_left, ?_⟩,
      ⟨he.ge, Finset.subset_union_right, ?_⟩⟩
    · exact fun _ h h' ↦ absurd h h'
    · exact fun _ h h' ↦ absurd (he ▸ h) h'
  exact (mapsTo_image _ _).countable_of_injOn hi (Set.to_countable _)

variable [TopologicalSpace X] [SecondCountableTopology X] [BaireSpace X]

private lemma sInter_mem_of_dense_open (hMA : MartinsAxiomKappa ℵ₁)
    (D : Set (Set X)) (hd : #D ≤ ℵ₁) (ho : ∀ d ∈ D, IsOpen d) (he : ∀ d ∈ D, Dense d) :
    ⋂₀ D ∈ residual X := by
  classical
  let B := {U ∈ countableBasis X | U.Nonempty}
  have hb : B.Countable := (countable_countableBasis X).mono fun _ h ↦ h.1
  have : Countable B := hb.to_subtype
  let hits (a : ℕ × B) : Set (Patch B D) :=
    {p | ∃ V : B, (a.1, V) ∈ p.patches ∧ V.val ⊆ a.2.val}
  let keeps (d : D) : Set (Patch B D) := {p | d ∈ p.promises}
  have hco : ∀ s ∈ range hits ∪ range keeps, IsCofinal s := by
    rintro s (⟨⟨n, U⟩, rfl⟩ | ⟨d, rfl⟩) p
    · let V := ⋂ d ∈ p.promises, d.val
      have hV : Dense V := dense_biInter_of_isOpen (S := (p.promises : Set D))
        (fun d _ ↦ ho d d.property) p.promises.finite_toSet.countable (fun d _ ↦ he d d.property)
      have hv : IsOpen V := isOpen_biInter_finset fun d _ ↦ ho d d.property
      have hu := isOpen_of_mem_countableBasis U.property.1
      obtain ⟨x, hx, hx'⟩ := hV.inter_open_nonempty U hu U.property.2
      obtain ⟨W, hw, hxw, hw'⟩ := (isBasis_countableBasis X).mem_nhds_iff.mp
        ((hu.inter hv).mem_nhds ⟨hx, hx'⟩)
      let w : B := ⟨W, hw, x, hxw⟩
      refine ⟨⟨insert (n, w) p.patches, p.promises⟩,
        ⟨w, Finset.mem_insert_self .., hw'.trans inter_subset_left⟩,
        Finset.subset_insert .., subset_rfl, ?_⟩
      intro a ha hn d hd'
      obtain rfl := (Finset.mem_insert.mp ha).resolve_right hn
      exact fun y hy ↦ mem_iInter₂.mp (hw' hy).2 d hd'
    · refine ⟨⟨p.patches, insert d p.promises⟩, Finset.mem_insert_self ..,
        subset_rfl, Finset.subset_insert .., fun _ h hn ↦ absurd h hn⟩
  have hc : #↥(range hits ∪ range keeps) ≤ ℵ₁ :=
    (mk_union_le _ _).trans (Cardinal.add_le_of_le (aleph0_le_aleph 1)
      ((mk_le_aleph0_iff.mpr (countable_range hits)).trans (aleph0_le_aleph 1))
      (mk_range_le.trans hd))
  obtain ⟨G, hG, hmeet⟩ := (martinsAxiomKappa_iff_cofinal _).mp hMA _
    (patch_ccc B D) _ hco hc
  let O (n : ℕ) : Set X := ⋃ p ∈ G, ⋃ U : B, ⋃ _ : (n, U) ∈ p.patches, U.val
  have hO (n : ℕ) : O n ∈ residual X := by
    refine residual_of_dense_open (isOpen_iUnion fun p ↦ isOpen_iUnion fun _ ↦
      isOpen_iUnion fun U ↦ isOpen_iUnion fun _ ↦ isOpen_of_mem_countableBasis U.property.1) ?_
    rw [(isBasis_countableBasis X).dense_iff]
    intro U hU hu
    obtain ⟨p, hp, V, hv, hsub⟩ := hmeet _ (Or.inl (mem_range_self (f := hits) (n, ⟨U, hU, hu⟩)))
    obtain ⟨x, hx⟩ := V.property.2
    exact ⟨x, hsub hx, mem_iUnion₂.mpr ⟨p, hp, mem_iUnion₂.mpr ⟨V, hv, hx⟩⟩⟩
  refine mem_of_superset (countable_iInter_mem.mpr hO) fun x hx d hd' ↦ ?_
  obtain ⟨p, hp, hpd⟩ := hmeet _ (Or.inr (mem_range_self (f := keeps) ⟨d, hd'⟩))
  obtain ⟨n, hn⟩ := (p.patches.finite_toSet.image Prod.fst).bddAbove
  obtain ⟨q, hq, hxq⟩ := mem_iUnion₂.mp (mem_iInter.mp hx (n+1))
  obtain ⟨U, hu, hxu⟩ := mem_iUnion₂.mp hxq
  obtain ⟨r, -, hpr, hqr⟩ := hG.2.1 _ hp _ hq
  exact hpr.2.2 _ (hqr.1 hu) (fun h ↦ (Nat.not_succ_le_self n)
    (hn (mem_image_of_mem Prod.fst h))) ⟨d, hd'⟩ hpd hxu

/-- In a second countable Baire space, an intersection of at most ℵ₁ residual
sets is residual under MA(ℵ₁). -/
theorem MartinsAxiomKappa.iInter_mem_residual {ι : Type} (hMA : MartinsAxiomKappa ℵ₁)
    (hi : #ι ≤ ℵ₁) {A : ι → Set X} (h : ∀ i, A i ∈ residual X) :
    (⋂ i, A i) ∈ residual X := by
  choose S ho he hc hs using fun i ↦ mem_residual_iff.mp (h i)
  have hD : #(⋃ i, S i) ≤ ℵ₁ := by
    calc #(⋃ i, S i) ≤ Cardinal.sum (fun i ↦ #(S i)) := mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : ι ↦ (ℵ₀ : Cardinal)) :=
        Cardinal.sum_le_sum _ _ fun i ↦ mk_le_aleph0_iff.mpr (hc i)
      _ = #ι * ℵ₀ := by simp
      _ ≤ ℵ₁ := Cardinal.mul_le_of_le (aleph0_le_aleph 1) hi (aleph0_le_aleph 1)
  refine mem_of_superset (sInter_mem_of_dense_open hMA _ hD ?_ ?_) ?_
  · intro d hd
    obtain ⟨i, hdi⟩ := mem_iUnion.mp hd
    exact ho i d hdi
  · intro d hd
    obtain ⟨i, hdi⟩ := mem_iUnion.mp hd
    exact he i d hdi
  · exact fun x hx ↦ mem_iInter.mpr fun i ↦ hs i fun d hd ↦ hx d (mem_iUnion.mpr ⟨i, hd⟩)

/-- In a second countable Baire space, a union of at most ℵ₁ meagre sets is
meagre under MA(ℵ₁). -/
theorem MartinsAxiomKappa.isMeagre_iUnion {ι : Type} (hMA : MartinsAxiomKappa ℵ₁)
    (hi : #ι ≤ ℵ₁) {A : ι → Set X} (h : ∀ i, IsMeagre (A i)) : IsMeagre (⋃ i, A i) := by
  rw [IsMeagre, compl_iUnion]
  exact hMA.iInter_mem_residual hi h

end TopologyByExample.SetTheory
