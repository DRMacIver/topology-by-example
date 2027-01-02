/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable

/-!
# Countable separation of two families

A separator almost contains the first set and has finite intersection
with the second. Passing to complements exchanges the two families.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X Y : Type*} {I J : Set (Set X)}

/-- The orthogonal with respect to finite intersection. -/
def orth (I : Set (Set X)) : Set (Set X) :=
  {B | ∀ A ∈ I, (B ∩ A).Finite}

/-- A family equal to its double orthogonal. -/
def Bipolar (I : Set (Set X)) : Prop :=
  orth (orth I) = I

/-- For each pair one of countably many sets separates it modulo finite sets. -/
def CountablySeparated (I J : Set (Set X)) : Prop :=
  ∃ L : Set (Set X), L.Countable ∧ ∀ A ∈ I, ∀ B ∈ J,
    ∃ W ∈ L, (A \ W).Finite ∧ (B ∩ W).Finite

/-- Every family is contained in its double orthogonal. -/
theorem subset_bipolar (I : Set (Set X)) : I ⊆ orth (orth I) := by
  intro A ha B hb
  rw [inter_comm]
  exact hb A ha

/-- Taking three orthogonals has the same effect as taking one. -/
theorem bipolar_orth (I : Set (Set X)) : Bipolar (orth I) :=
  Subset.antisymm (fun _ hb A ha ↦ hb A (subset_bipolar I ha)) (subset_bipolar _)

/-- Bipolar families contain the finite sets. -/
theorem Bipolar.finite_mem (h : Bipolar I) {A : Set X} (ha : A.Finite) : A ∈ I := by
  rw [← show orth (orth I) = I from h]
  exact fun _ _ ↦ ha.inter_of_left _

/-- Complementation exchanges the roles of the two families. -/
theorem CountablySeparated.symm (h : CountablySeparated I J) : CountablySeparated J I := by
  obtain ⟨L, hl, hw⟩ := h
  refine ⟨compl '' L, hl.image _, fun B hb A ha ↦ ?_⟩
  obtain ⟨W, hm, hf, hg⟩ := hw A ha B hb
  exact ⟨Wᶜ, mem_image_of_mem _ hm,
    hg.subset fun _ hz ↦ ⟨hz.1, by_contra hz.2⟩, hf⟩

/-- A smaller second family can use the same separators. -/
theorem CountablySeparated.mono_right (h : CountablySeparated I J)
    {K : Set (Set X)} (hk : K ⊆ J) : CountablySeparated I K := by
  obtain ⟨L, hl, hw⟩ := h
  exact ⟨L, hl, fun A ha B hb ↦ hw A ha B (hk hb)⟩

/-- The finite-set ideal is bipolar. -/
theorem bipolar_fin (X : Type*) : Bipolar {A : Set X | A.Finite} := by
  refine Subset.antisymm (fun A ha ↦ ?_) (subset_bipolar _)
  exact (ha A (fun _ hb ↦ Set.Finite.inter_of_right hb _)).subset
    (subset_inter Subset.rfl Subset.rfl)

/-- The empty set separates the finite-set ideal from any family. -/
theorem separated_fin (J : Set (Set X)) :
    CountablySeparated {A : Set X | A.Finite} J :=
  ⟨{∅}, countable_singleton _, fun _ ha _ _ ↦
    ⟨∅, rfl, Set.Finite.sdiff ha, finite_empty.inter_of_right _⟩⟩

/-- Reindex a family by a bijection from the new ground set to the old one. -/
def transport (e : Y ≃ X) (I : Set (Set X)) : Set (Set Y) :=
  {A | e '' A ∈ I}

/-- Orthogonality commutes with reindexing. -/
theorem orth_transport (e : Y ≃ X) (I : Set (Set X)) :
    orth (transport e I) = transport e (orth I) := by
  ext B
  constructor
  · intro hb A ha
    have ht : e ⁻¹' A ∈ transport e I := by
      change e '' (e ⁻¹' A) ∈ I
      rwa [image_preimage_eq _ e.surjective]
    have hf := (hb _ ht).image e
    rwa [image_inter_preimage] at hf
  intro hb A ha
  apply (finite_image_iff e.injective.injOn).mp
  rw [image_inter e.injective]
  exact hb _ ha

/-- Pull separators back along a bijection of ground sets. -/
theorem CountablySeparated.transport (h : CountablySeparated I J) (e : Y ≃ X) :
    CountablySeparated (transport e I) (transport e J) := by
  obtain ⟨L, hl, hw⟩ := h
  refine ⟨Set.preimage e '' L, hl.image _, fun A ha B hb ↦ ?_⟩
  obtain ⟨W, hm, hf, hg⟩ := hw _ ha _ hb
  refine ⟨_, mem_image_of_mem _ hm, (finite_image_iff e.injective.injOn).mp ?_,
    (finite_image_iff e.injective.injOn).mp ?_⟩
  · rwa [image_sdiff_preimage]
  rwa [image_inter_preimage]

end TopologyByExample.Alpha.Transversal.Separation
