/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsImages

/-!
# Subspaces supported on countably many columns

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DiamondRows

open Tsaban

namespace Construction

variable (C : Construction) {J : Type} [Countable J] (A : Set (J → C.Space))

/-- If every factor takes only countably many values on a subspace, the
subspace uses only countably many columns and has a countable base. -/
theorem second_of_columns
    (h : ∀ j, (range fun a : A ↦ a.val j).Countable) : SecondCountableTopology A := by
  classical
  let D := ⋃ j, ⋃ x ∈ range (fun a : A ↦ a.val j), support x.val
  have hd : D.Countable := countable_iUnion fun j ↦
    (h j).biUnion fun x _ ↦ C.small_row x
  have := hd.to_subtype
  let f : A → J → D → Bool := fun a j i ↦ (a.val j).val i
  let g : (J → D → Bool) → J → Cantor := fun y j i ↦ if hi : i ∈ D then y j ⟨i, hi⟩ else false
  have hf : Continuous f := continuous_pi fun j ↦ continuous_pi fun i ↦
    (continuous_apply i.val).comp (continuous_subtypeVal.comp
      ((continuous_apply j).comp continuous_subtypeVal))
  have hg : Continuous g := by
    refine continuous_pi fun j ↦ continuous_pi fun i ↦ ?_
    by_cases hi : i ∈ D
    · simp only [g, dite_eq_left hi]
      exact (continuous_apply (⟨i, hi⟩ : D)).comp (continuous_apply (A := fun _ : J ↦ D → Bool) j)
    simp only [g, dite_eq_right hi]
    exact continuous_const
  have he : IsEmbedding (g ∘ f) := by
    have hh : g ∘ f = (fun a : A ↦ fun j ↦ (a.val j).val) := by
      funext a j i
      by_cases hi : i ∈ D
      · simp [g, f, hi]
      have hh : (a.val j).val i ≠ true := fun e ↦
        hi (mem_iUnion.mpr ⟨j, mem_biUnion (mem_range_self a) e⟩)
      simp [g, hi, Bool.eq_false_iff.mpr hh]
    rw [hh]
    exact (IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal).comp IsEmbedding.subtypeVal
  exact (IsEmbedding.of_comp hf hg he).secondCountableTopology

/-- Any first countable subspace of a countable power has a countable base. -/
theorem first_second [FirstCountableTopology A] : SecondCountableTopology A := by
  have := C.power J
  exact C.second_of_columns A fun j ↦
    C.small_range ((continuous_apply j).comp continuous_subtypeVal)

/-- Any separable subspace of a countable power has a countable base. -/
theorem separable_second [SeparableSpace A] : SecondCountableTopology A := by
  obtain ⟨D, hd, hh⟩ := exists_countable_dense A
  apply C.second_of_columns A
  intro j
  let f := fun a : A ↦ a.val j
  have hc : Continuous f := (continuous_apply j).comp continuous_subtypeVal
  refine (C.countable_closure (hd.image f)).mono ?_
  rintro _ ⟨a, rfl⟩
  exact image_closure_subset_closure_image hc (mem_image_of_mem f (hh a))

end Construction

end TopologyByExample.DiamondRows
