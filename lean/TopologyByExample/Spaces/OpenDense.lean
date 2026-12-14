/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# The topology of dense open sets

Retain the empty set and all dense open sets of the original space.
Two nonempty open sets always meet in this topology, while every originally
closed set with empty interior stays closed.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Spaces.OpenDense

/-- The original points with the coarser topology of dense open sets. -/
def X (A : Type) := A

variable {A : Type}

/-- The identity on the underlying points, from the original to the coarser topology. -/
def f : A → X A := fun a ↦ a

theorem bijective : Function.Bijective (f (A := A)) :=
  ⟨fun _ _ he ↦ he, fun x ↦ ⟨x, rfl⟩⟩

instance [Nontrivial A] : Nontrivial (X A) := bijective.injective.nontrivial

variable [TopologicalSpace A]

instance : TopologicalSpace (X A) where
  IsOpen U := IsOpen (f ⁻¹' U) ∧ (U.Nonempty → Dense (f ⁻¹' U))
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ dense_univ⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, ?_⟩
    rintro ⟨x, hx, hy⟩
    exact (hu.2 ⟨x, hx⟩).inter_of_isOpen_left (hv.2 ⟨x, hy⟩) hu.1
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    rintro ⟨x, hx⟩
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    exact ((hs U hu).2 ⟨x, hxu⟩).mono (preimage_mono (subset_sUnion_of_mem hu))

/-- Every retained open set was originally open. -/
theorem continuous_f : Continuous (f (A := A)) :=
  continuous_def.mpr fun _ hu ↦ hu.1

/-- A closed set with empty interior stays closed. -/
theorem closed_image (S : Set A) (hc : IsClosed S) (hi : interior S = ∅) :
    IsClosed (f '' S) := by
  rw [← isOpen_compl_iff]
  change IsOpen (f ⁻¹' (f '' S)ᶜ) ∧ ((f '' S)ᶜ.Nonempty → Dense (f ⁻¹' (f '' S)ᶜ))
  rw [preimage_compl, preimage_image_eq S bijective.injective]
  exact ⟨hc.isOpen_compl, fun _ ↦ interior_eq_empty_iff_dense_compl.mp hi⟩

instance : PreirreducibleSpace (X A) := by
  apply PreirreducibleSpace.of_forall_nonempty_inter
  intro U V hu hv hn hm
  obtain ⟨x, hx, hy⟩ := (hv.2 hm).inter_open_nonempty _ hu.1 (hn.preimage bijective.surjective)
  exact ⟨f x, hx, hy⟩

/-- The whole space is irreducible and cannot have a generic point in the T₁ case. -/
theorem notSober [Nontrivial A] [T1Space (X A)] : ¬SoberSpace (X A) := by
  intro h
  have : IrreducibleSpace (X A) := { toNonempty := inferInstance }
  obtain ⟨x, hx⟩ := exists_ne (genericPoint (X A))
  exact hx (specializes_iff_eq.mp (genericPoint_specializes x)).symm

end TopologyByExample.Spaces.OpenDense
