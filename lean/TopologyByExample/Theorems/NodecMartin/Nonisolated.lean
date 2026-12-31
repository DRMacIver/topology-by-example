/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecMartin.Small
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.NodecCompactSets
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# The nonisolated points in a space with small nowhere dense sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecMartin

open Cardinal SetTheory

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X]

/-- Any uncountable family of nonisolated points has an uncountable
subset nowhere dense in the ambient space. -/
theorem small_part (hm : MartinsAxiomKappa ℵ₁) {S : Set X}
    (hp : ∀ x ∈ S, ¬ IsOpen ({x} : Set X))
    (ht : ∀ D ⊆ S, IsNowhereDense D → D.Countable) : S.Countable := by
  by_contra hn
  have h : ℵ₁ ≤ #S := by
    rwa [aleph_one_le_iff, ← not_le, le_aleph0_iff_set_countable]
  have he : Nonempty (OmegaOne ↪ S) := by
    apply lift_mk_le'.mp
    simpa [cardinal] using h
  obtain ⟨e⟩ := he
  let f := Subtype.val ∘ e
  have hi : Injective f := Subtype.val_injective.comp e.injective
  let : TopologicalSpace OmegaOne := TopologicalSpace.induced f inferInstance
  have hf : IsEmbedding f := .induced hi
  have := hf.t2Space
  have : TDSpace X := tdSpace_of_t1Space
  have sub (D : Set OmegaOne) : f '' D ⊆ S := by
    rintro _ ⟨x, -, rfl⟩
    exact (e x).property
  have : CountableSpread OmegaOne := by
    constructor
    intro D hd
    apply countable_of_injective_of_countable_image hi.injOn
    refine ht _ (sub _) (TDSpace.nowhereDense_of_discrete (hd.image hf.isInducing) ?_)
    rintro _ ⟨x, -, rfl⟩
    exact hp _ (e x).property
  exact small hm cardinal ccc_of_countableSpread fun _ hd ↦
    countable_of_injective_of_countable_image hi.injOn
      (ht _ (sub _) (hf.isInducing.isNowhereDense_image hd))

/-- Under MA at aleph one, a Hausdorff space in which every nowhere
dense set is countable has only countably many nonisolated points. -/
theorem nonisolated (hm : MartinsAxiomKappa ℵ₁)
    (ht : ∀ D : Set X, IsNowhereDense D → D.Countable) :
    {x : X | ¬ IsOpen ({x} : Set X)}.Countable :=
  small_part hm (fun _ hx ↦ hx) (fun D _ ↦ ht D)

/-- In a Hausdorff space with the countable chain condition every
uncountable set then has an uncountable nowhere dense subset. -/
theorem thin (hm : MartinsAxiomKappa ℵ₁)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) {A : Set X} (hu : ¬ A.Countable) :
    ∃ D ⊆ A, IsNowhereDense D ∧ ¬ D.Countable := by
  by_contra! ht
  have hn : (A ∩ {x : X | ¬ IsOpen ({x} : Set X)}).Countable :=
    small_part hm (fun _ hx ↦ hx.2) (fun D h ↦ ht D (h.trans inter_subset_left))
  let E := {x : X | IsOpen ({x} : Set X)}
  have he : E.Countable := by
    apply countable_of_injective_of_countable_image (f := fun x ↦ ({x} : Set X))
      singleton_injective.injOn
    apply hc
    · rintro _ ⟨x, hx, rfl⟩
      exact ⟨hx, singleton_nonempty x⟩
    rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ h
    exact disjoint_singleton.mpr fun e ↦ h (e ▸ rfl)
  exact hu ((he.union hn).mono fun x hx ↦ or_iff_not_imp_left.mpr fun h ↦ ⟨hx, h⟩)

end TopologyByExample.NodecMartin
