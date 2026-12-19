/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle050
import TopologyByExample.Theorems.BiconnectedFiniteRemoval
import Mathlib.Tactic.TypeStar

/-!
# Finite deletion in widely connected spaces

Preconnected subspaces inherit wide connectedness. Iterating the puncture
theorem therefore gives finite deletion in every widely connected T₁ space,
in particular in the planar set of the Cantor tree construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.WidelyConnectedSpace

variable {X : Type*} [TopologicalSpace X] [WidelyConnectedSpace X]

/-- A preconnected subspace of a widely connected space is widely connected. -/
theorem of_isPreconnected {A : Set X} (hA : IsPreconnected A) : WidelyConnectedSpace A where
  isPreconnected_univ := (isPreconnected_iff_preconnectedSpace.mp hA).isPreconnected_univ
  dense_of_preconnected S hS hn := by
    have h : ¬(Subtype.val '' S : Set X).Subsingleton := fun hs ↦
      hn fun _ hx _ hy ↦ Subtype.ext (hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
    have hd := dense_of_preconnected _ (hS.image Subtype.val continuous_subtypeVal.continuousOn) h
    exact IsInducing.subtypeVal.dense_iff.mpr fun x ↦ hd x.val

variable [T1Space X]

/-- Deleting finitely many points from a widely connected T₁ space preserves
wide connectedness. -/
theorem compl_finite {F : Set X} (hF : F.Finite) : WidelyConnectedSpace (Fᶜ : Set X) := by
  apply of_isPreconnected
  refine Set.Finite.induction_on F hF ?_ ?_
  · simpa using (isPreconnected_univ : IsPreconnected (univ : Set X))
  · intro x S hx _ ih
    let : WidelyConnectedSpace (Sᶜ : Set X) := of_isPreconnected ih
    let y : (Sᶜ : Set X) := ⟨x, hx⟩
    have he : Subtype.val '' ({y}ᶜ : Set (Sᶜ : Set X)) = (insert x S)ᶜ := by
      ext z
      constructor
      · rintro ⟨w, hw, rfl⟩
        exact fun h ↦ (mem_insert_iff.mp h).elim (fun e ↦ hw (Subtype.ext e)) w.property
      · intro hz
        have h : z ∉ S := fun h ↦ hz (Or.inr h)
        exact ⟨⟨z, h⟩, fun e ↦ hz (Or.inl (congrArg Subtype.val e)), rfl⟩
    rw [← he]
    exact (isPreconnected_puncture y).image Subtype.val continuous_subtypeVal.continuousOn

/-- In the nontrivial case the remaining subspace is nonempty as well. -/
theorem isConnected_compl_finite [Nontrivial X] {F : Set X} (hF : F.Finite) :
    IsConnected Fᶜ := by
  have : Infinite X := infinite_of_t1_nontrivial_preconnected
  exact ⟨hF.infinite_compl.nonempty, isPreconnected_iff_preconnectedSpace.mpr
    (compl_finite hF).toPreconnectedSpace⟩

end TopologyByExample.WidelyConnectedSpace
