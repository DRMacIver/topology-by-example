/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle006

/-!
# Countable cover selections below the dominating number

Generate a second countable topology with the members of the given
covers as a subbase. The cardinal bounds for open selection principles
then apply, and every selected member retains its original properties.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.SelectionPrinciples

open Set Cardinal TopologicalSpace CardinalCharacteristics

variable {X : Type}

/-- The countable families with cover condition `C` and member condition `P`. -/
@[expose] def countableCoversWith (C : Set (Set X) → Prop) (P : Set X → Prop) :
    Set (Set (Set X)) :=
  {U | C U ∧ U.Countable ∧ ∀ u ∈ U, P u}

private theorem keep_finite {C D : Set (Set X) → Prop} {P : Set X → Prop}
    {U : ℕ → Set (Set X)} (hu : ∀ n, U n ∈ countableCoversWith C P)
    {F : ℕ → Finset (Set X)} (hf : ∀ n, (F n : Set (Set X)) ⊆ U n)
    (hd : D (⋃ n, (F n : Set (Set X)))) :
    (⋃ n, (F n : Set (Set X))) ∈ countableCoversWith D P := by
  refine ⟨hd, countable_iUnion fun n ↦ (F n).countable_toSet, fun u h ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  exact (hu n).2.2 u (hf n hn)

/-- Below 𝔡 one can select finite subfamilies of countable covers that
together cover the space, with any common condition on the members. -/
theorem sFinite_countable_of_cardinal_lt_dominatingNumber
    (hX : #X < dominatingNumber) (P : Set X → Prop) :
    SFinite (countableCoversWith IsCover P) (countableCoversWith IsCover P) := by
  intro U hu
  let _ : TopologicalSpace X := generateFrom (⋃ n, U n)
  have : SecondCountableTopology X := SecondCountableTopology.mk'
    (countable_iUnion fun n ↦ (hu n).2.1)
  obtain ⟨F, hf, hc⟩ := menger_of_cardinal_lt_dominatingNumber hX U
    (fun n ↦ ⟨(hu n).1, fun _ hm ↦ isOpen_generateFrom_of_mem (mem_iUnion.mpr ⟨n, hm⟩)⟩)
  exact ⟨F, hf, keep_finite hu hf hc.toIsCover⟩

/-- Below 𝔡 one can select finite subfamilies of countable ω-covers
that together form an ω-cover. -/
theorem sFinite_countable_omega_of_cardinal_lt_dominatingNumber
    (hX : #X < dominatingNumber) (P : Set X → Prop) :
    SFinite (countableCoversWith IsOmegaCover P) (countableCoversWith IsOmegaCover P) := by
  intro U hu
  let _ : TopologicalSpace X := generateFrom (⋃ n, U n)
  have : SecondCountableTopology X := SecondCountableTopology.mk'
    (countable_iUnion fun n ↦ (hu n).2.1)
  have ho (n : ℕ) : U n ∈ omegaCovers X :=
    ⟨⟨(hu n).1.toIsCover, fun _ hm ↦ isOpen_generateFrom_of_mem (mem_iUnion.mpr ⟨n, hm⟩)⟩,
      (hu n).1⟩
  obtain ⟨F, hf, hc⟩ := sFinite_omega_omega_of_cardinal_lt_dominatingNumber hX U ho
  exact ⟨F, hf, keep_finite hu hf hc.2⟩

/-- Below 𝔡 one can select a single member of each countable γ-cover
so that the selected family is an ω-cover. -/
theorem sOne_countable_gamma_omega_of_cardinal_lt_dominatingNumber
    (hX : #X < dominatingNumber) (P : Set X → Prop) :
    SOne (countableCoversWith IsGammaCover P) (countableCoversWith IsOmegaCover P) := by
  intro U hu
  let _ : TopologicalSpace X := generateFrom (⋃ n, U n)
  have ho (n : ℕ) : U n ∈ gammaCovers X :=
    ⟨⟨(hu n).1.toIsCover, fun _ hm ↦ isOpen_generateFrom_of_mem (mem_iUnion.mpr ⟨n, hm⟩)⟩,
      (hu n).1⟩
  obtain ⟨v, hv, hc⟩ := sOne_gamma_omega_of_cardinal_lt_dominatingNumber hX U ho
  refine ⟨v, hv, hc.2, countable_range _, ?_⟩
  rintro _ ⟨n, rfl⟩
  exact (hu n).2.2 _ (hv n)

end TopologyByExample.SelectionPrinciples
