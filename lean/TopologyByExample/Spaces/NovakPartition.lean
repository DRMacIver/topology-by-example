/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NovakSquare
public import Mathlib.SetTheory.Cardinal.SchroederBernstein

/-!
# Completing the Novák selection to a partition

The first selection avoids its involutive image. A matching argument gives a
second selection with range exactly the unused nonprincipal ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section
open Set Filter

namespace TopologyByExample.NovakSpace
open NovakAccumulation NovakInvolution

private theorem inj : Function.Injective chosen :=
  NovakRecursion.points_injective κ aleph0_lt_kappa.le extension
    (fun a ↦ eligible (enumeration a)) (fun a ↦ (cardinal_eligible (enumeration a)).ge)

private def reflect (S : Family) : Family :=
  ⟨extension '' S.val, S.property.1.image _,
    S.property.2.image extension_involutive.injective.injOn⟩

private def first (S : Family) := chosen (enumeration.symm S)

private theorem eligible_first (S : Family) : first S ∈ eligible S := by
  simpa only [first, Equiv.apply_symm_apply] using chosen_mem (enumeration.symm S)

private def forward (S : Family) : ↥(underlyingᶜ) :=
  ⟨extension (first (reflect S)), by
    rintro (h | h)
    · exact (eligible_first (reflect S)).2 (Or.inr ((extension_mem_principals_iff _).mp h))
    · exact disjoint_left.mp selected_disjoint_image h ⟨_, mem_range_self _, rfl⟩⟩

private def backward (p : ↥(underlyingᶜ)) : Family :=
  adjoin ⟨extension p.val, fun h ↦ p.property (Or.inl ((extension_mem_principals_iff _).mp h))⟩

/-- The unused ultrafilters can be assigned bijectively to the countably infinite
subsets so that each is a new closure point of its assigned subset. -/
theorem complement_selection :
    ∃ y : Family ≃ ↥(underlyingᶜ), ∀ S, (y S).val ∈ eligible S := by
  have hf : Function.Injective forward := by
    intro S T he
    have h := extension_involutive.injective (congrArg Subtype.val he)
    have h' := enumeration.symm.injective (inj h)
    exact Subtype.ext (Set.image_injective.mpr extension_involutive.injective
      (congrArg Subtype.val h'))
  have hg : Function.Injective backward := by
    intro p q h
    exact Subtype.ext (extension_involutive.injective (congrArg Subtype.val (adjoin_injective h)))
  have hp : ∀ S, (forward S).val ∈ eligible S := by
    intro S
    have h := eligible_first (reflect S)
    refine ⟨?_, ?_⟩
    · have hc := image_closure_subset_closure_image continuous_extension
        (Set.mem_image_of_mem extension h.1)
      apply closure_mono _ hc
      rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
      rwa [extension_involutive]
    · rintro (hs | hs)
      · apply h.2
        exact Or.inl ⟨_, hs, extension_involutive _⟩
      · exact (forward S).property (Or.inl hs)
  have hq : ∀ p : ↥(underlyingᶜ), p.val ∈ eligible (backward p) := by
    intro p
    refine ⟨closure_mono (subset_insert _ principals) (denseRange_pure p.val), ?_⟩
    rintro ((he | h) | h)
    · exact extension_ne p.val he.symm
    · exact p.property (Or.inl h)
    · exact p.property (Or.inl h)
  obtain ⟨f, hbij, h⟩ := Function.Embedding.schroeder_bernstein_of_rel hf hg
    (fun S p ↦ p.val ∈ eligible S) hp hq
  exact ⟨Equiv.ofBijective f hbij, h⟩

/-- Novák's selected part and its complement in the remainder are both indexed by
the countably infinite subsets of the ambient space, with each indexed point
in the closure of its index but outside the index itself. -/
theorem partition_selection :
    ∃ x : Family ≃ ↥selected, ∃ y : Family ≃ ↥(underlyingᶜ),
      ∀ S, (x S).val ∈ eligible S ∧ (y S).val ∈ eligible S := by
  obtain ⟨y, hy⟩ := complement_selection
  let x := enumeration.symm.trans (Equiv.ofInjective chosen inj)
  exact ⟨x, y, fun S ↦ ⟨eligible_first S, hy S⟩⟩

end TopologyByExample.NovakSpace
