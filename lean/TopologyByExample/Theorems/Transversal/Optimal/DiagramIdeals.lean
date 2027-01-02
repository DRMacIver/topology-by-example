/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.MeasurableSpace.CountablyGenerated
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.MeasureTheory.MeasurableSpace.Card

/-!
# Additivity and cofinality of ideals

For a proper σ-ideal containing the singletons, the covering and
uniformity numbers lie between additivity and cofinality. A cofinal
family of measurable members gives the upper bound by the continuum
whenever the σ-algebra is countably generated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set
open Cardinal hiding univ

namespace TopologyByExample.Forcing.RowBounds

variable {X : Type}

/-- The least size of a family of small sets whose union is not small. -/
def idealAdditivity (I : Set X → Prop) : Cardinal.{0} :=
  sInf {κ | ∃ F : Set (Set X), (∀ A ∈ F, I A) ∧ ¬ I (⋃₀ F) ∧ #F = κ}

/-- The least size of a family of small sets cofinal under inclusion. -/
def idealCofinality (I : Set X → Prop) : Cardinal.{0} :=
  sInf {κ | ∃ F : Set (Set X), (∀ A ∈ F, I A) ∧ (∀ A, I A → ∃ B ∈ F, A ⊆ B) ∧ #F = κ}

variable {I : Set X → Prop}

private theorem singleton_family (hs : ∀ x, I {x}) (A : Set X) :
    ∃ F : Set (Set X), (∀ B ∈ F, I B) ∧ ⋃₀ F = A ∧ #F ≤ #A := by
  refine ⟨(fun x ↦ ({x} : Set X)) '' A, ?_, ?_, mk_image_le⟩
  · rintro _ ⟨x, -, rfl⟩
    exact hs x
  rw [sUnion_image, biUnion_of_singleton]

/-- A proper σ-ideal containing singletons has uncountable additivity. -/
theorem aleph_one_le_idealAdditivity (hp : ¬ I univ) (hs : ∀ x, I {x})
    (hu : ∀ F : Set (Set X), F.Countable → (∀ A ∈ F, I A) → I (⋃₀ F)) :
    ℵ₁ ≤ idealAdditivity I := by
  obtain ⟨F, hf, he, -⟩ := singleton_family hs univ
  have hn : {κ | ∃ F : Set (Set X), (∀ A ∈ F, I A) ∧ ¬ I (⋃₀ F) ∧ #F = κ}.Nonempty :=
    ⟨_, F, hf, he.symm ▸ hp, rfl⟩
  obtain ⟨G, hg, hG, hc⟩ := csInf_mem hn
  rw [idealAdditivity, ← hc, aleph_one_le_iff]
  exact lt_of_not_ge fun h ↦ hG (hu G (le_aleph0_iff_set_countable.mp h) hg)

/-- A covering family witnesses the failure of closure under unions. -/
theorem idealAdditivity_le_covering (hp : ¬ I univ) (hs : ∀ x, I {x}) :
    idealAdditivity I ≤
      sInf {κ | ∃ F : Set (Set X), (∀ A ∈ F, I A) ∧ ⋃₀ F = univ ∧ #F = κ} := by
  obtain ⟨F, hf, he, -⟩ := singleton_family hs univ
  have hn : {κ | ∃ F : Set (Set X), (∀ A ∈ F, I A) ∧ ⋃₀ F = univ ∧ #F = κ}.Nonempty :=
    ⟨_, F, hf, he, rfl⟩
  obtain ⟨G, hg, hG, hc⟩ := csInf_mem hn
  exact csInf_le' ⟨G, hg, hG.symm ▸ hp, hc⟩

/-- Taking the singletons of a non-small set bounds additivity by uniformity. -/
theorem idealAdditivity_le_uniformity (hp : ¬ I univ) (hs : ∀ x, I {x}) :
    idealAdditivity I ≤ sInf {κ | ∃ A : Set X, ¬ I A ∧ #A = κ} := by
  have hn : {κ | ∃ A : Set X, ¬ I A ∧ #A = κ}.Nonempty := ⟨_, univ, hp, rfl⟩
  obtain ⟨A, ha, hc⟩ := csInf_mem hn
  obtain ⟨F, hf, he, hF⟩ := singleton_family hs A
  exact (show idealAdditivity I ≤ #F from csInf_le' ⟨F, hf, he.symm ▸ ha, rfl⟩).trans
    (hF.trans_eq hc)

/-- The minimum defining cofinality is attained. -/
theorem exists_idealCofinality (I : Set X → Prop) :
    ∃ F : Set (Set X), (∀ A ∈ F, I A) ∧ (∀ A, I A → ∃ B ∈ F, A ⊆ B) ∧
      #F = idealCofinality I := by
  have hn : {κ | ∃ F : Set (Set X), (∀ A ∈ F, I A) ∧
      (∀ A, I A → ∃ B ∈ F, A ⊆ B) ∧ #F = κ}.Nonempty :=
    ⟨_, {A | I A}, fun _ h ↦ h, fun A h ↦ ⟨A, h, Subset.rfl⟩, rfl⟩
  exact csInf_mem hn

/-- A cofinal family covers the space since every singleton is small. -/
theorem covering_le_idealCofinality (hs : ∀ x, I {x}) :
    sInf {κ | ∃ F : Set (Set X), (∀ A ∈ F, I A) ∧ ⋃₀ F = univ ∧ #F = κ} ≤
      idealCofinality I := by
  obtain ⟨F, hf, he, hc⟩ := exists_idealCofinality I
  refine csInf_le' ⟨F, hf, eq_univ_of_forall fun x ↦ ?_, hc⟩
  obtain ⟨A, ha, hx⟩ := he _ (hs x)
  exact ⟨A, ha, hx rfl⟩

/-- Choosing one point outside each member of a cofinal family yields a non-small set. -/
theorem uniformity_le_idealCofinality (hp : ¬ I univ) :
    sInf {κ | ∃ A : Set X, ¬ I A ∧ #A = κ} ≤ idealCofinality I := by
  obtain ⟨F, hf, he, hc⟩ := exists_idealCofinality I
  have ho (B : F) : ∃ x, x ∉ B.val :=
    (ne_univ_iff_exists_notMem _).mp fun h ↦ hp (h ▸ hf _ B.property)
  choose x hx using ho
  have hm : ¬ I (range x) := by
    intro h
    obtain ⟨B, hb, hB⟩ := he _ h
    exact hx ⟨B, hb⟩ (hB (mem_range_self _))
  exact le_trans (b := #(range x)) (csInf_le' ⟨_, hm, rfl⟩) (mk_range_le.trans_eq hc)

/-- A measurable base in a countably generated σ-algebra bounds cofinality by 𝔠. -/
theorem idealCofinality_le_continuum [m : MeasurableSpace X] [MeasurableSpace.CountablyGenerated X]
    (h : ∀ A, I A → ∃ B, A ⊆ B ∧ MeasurableSet B ∧ I B) : idealCofinality I ≤ 𝔠 := by
  let F := {A : Set X | MeasurableSet A ∧ I A}
  have hF : idealCofinality I ≤ #F := by
    refine csInf_le' ⟨F, fun _ h ↦ h.2, fun A ha ↦ ?_, rfl⟩
    obtain ⟨B, hB, hm, hi⟩ := h A ha
    exact ⟨B, ⟨hm, hi⟩, hB⟩
  have hs : F ⊆ {A : Set X | MeasurableSet A} := fun _ h ↦ h.1
  apply (hF.trans (mk_le_mk_of_subset hs)).trans
  obtain ⟨g, hg, he⟩ := MeasurableSpace.CountablyGenerated.isCountablyGenerated (α := X)
  rw [he]
  exact MeasurableSpace.cardinal_measurableSet_le_continuum (hg.le_aleph0.trans aleph0_le_continuum)

end TopologyByExample.Forcing.RowBounds
