/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanEnumeration
public import TopologyByExample.Spaces.TransversalFanThinning

/-!
# Meeting each uncountable target

If no earlier choice captures the current target, thin inside
that target against all previous choices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Thinning

open Set Cardinal SetTheory

variable {X : Type} {a : Second} {B : Set X} {P : Iio a → Set X}

/-- The properties to maintain at a stage of the selection. -/
structure Good (B : Set X) (P : Iio a → Set X) (A : Set X) : Prop where
  /-- The set selected now lies in the current target. -/
  subset : A ⊆ B
  /-- All earlier selections are almost disjoint from this one. -/
  apart : ∀ j, (A ∩ P j).Finite
  /-- Finite targets are preserved, in particular every pair. -/
  finite : B.Finite → A = B
  /-- Every uncountable target has been captured by now. -/
  capture : ¬B.Countable → ¬A.Countable ∨ ∃ j, ¬(B ∩ P j).Countable

theorem next_exists (hma : MartinsAxiomKappa ℵ₁) (B : Set X)
    (h : ∀ i j, i ≠ j → (P i ∩ P j).Finite) :
    ∃ A, Good B P A := by
  by_cases hf : B.Finite
  · exact ⟨B, Subset.rfl, fun _ ↦ hf.inter_of_left _, fun _ ↦ rfl,
      fun hn ↦ (hn hf.countable).elim⟩
  by_cases hc : B.Countable
  · exact ⟨∅, empty_subset _, fun _ ↦ finite_empty.inter_of_left _,
      fun h' ↦ (hf h').elim, fun hn ↦ (hn hc).elim⟩
  by_cases hm : ∃ j, ¬(B ∩ P j).Countable
  · exact ⟨∅, empty_subset _, fun _ ↦ finite_empty.inter_of_left _,
      fun h' ↦ (hf h').elim, fun _ ↦ Or.inr hm⟩
  push Not at hm
  let C (j : Iio a) := ((↑) : B → X) ⁻¹' P j
  have hs (j) : (C j).Countable := by
    have hh : (((↑) : B → X) ⁻¹' (B ∩ P j)).Countable := (hm j).preimage Subtype.val_injective
    refine Set.Countable.mono ?_ hh
    exact fun x hx ↦ ⟨x.property, hx⟩
  have hi (i j) (he : i ≠ j) : (C i ∩ C j).Finite :=
    (h i j he).preimage Subtype.val_injective.injOn
  obtain ⟨A, ha, ha'⟩ := thin hma (show ¬Countable B from fun hb ↦ hc hb)
    (initial_size a) hs hi
  refine ⟨Subtype.val '' A, image_subset_iff.mpr (fun x _ ↦ x.property), ?_,
    fun h' ↦ (hf h').elim, fun _ ↦ Or.inl ?_⟩
  · intro j
    refine ((ha' j).image Subtype.val).subset ?_
    rintro _ ⟨⟨x, hx, rfl⟩, hp⟩
    exact ⟨x, ⟨hx, hp⟩, rfl⟩
  exact fun h' ↦ ha (countable_of_injective_of_countable_image Subtype.val_injective.injOn h')

end TopologyByExample.TransversalFans.Thinning
