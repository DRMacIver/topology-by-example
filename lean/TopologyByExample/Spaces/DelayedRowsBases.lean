/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DelayedRowsCharacter
public import TopologyByExample.Theorems.TargetSpaceClosures

/-!
# Subspaces of countable powers of the delayed example

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DelayedRows

open Tsaban DiamondRows

namespace Construction

variable {C : Construction} {J : Type} [Countable J] {X : Type} [TopologicalSpace X]
  {e : X → J → C.Space}

private theorem second (he : IsEmbedding e)
    (h : ∀ j, (columns (fun x ↦ e x j) univ).Countable) : SecondCountableTopology X := by
  classical
  let D := ⋃ j, columns (fun x ↦ e x j) univ
  have hd : D.Countable := countable_iUnion h
  have := hd.to_subtype
  let r : X → J → D → Bool := fun x j i ↦ (e x j).val i
  let s : (J → D → Bool) → J → Cantor := fun y j i ↦ if hi : i ∈ D then y j ⟨i, hi⟩ else false
  have hr : Continuous r := continuous_pi fun j ↦ continuous_pi fun i ↦
    (continuous_apply i.val).comp (continuous_subtypeVal.comp
      ((continuous_apply j).comp he.continuous))
  have hs : Continuous s := by
    refine continuous_pi fun j ↦ continuous_pi fun i ↦ ?_
    by_cases hi : i ∈ D
    · simp only [s, dite_eq_left hi]
      exact (continuous_apply (⟨i, hi⟩ : D)).comp (continuous_apply (A := fun _ : J ↦ D → Bool) j)
    simp only [s, dite_eq_right hi]
    exact continuous_const
  have hh : IsEmbedding (s ∘ r) := by
    have hh : s ∘ r = (fun x j ↦ (e x j).val) := by
      funext x j i
      by_cases hi : i ∈ D
      · simp [s, r, hi]
      have hn : (e x j).val i ≠ true := fun h ↦
        hi (mem_iUnion.mpr ⟨j, mem_biUnion (mem_univ x) h⟩)
      simp [s, hi, Bool.eq_false_iff.mpr hn]
    rw [hh]
    exact (IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal).comp he
  exact (IsEmbedding.of_comp hr hs hh).secondCountableTopology

theorem second_of_pi (he : IsEmbedding e) [CountablePiCharacter X] :
    SecondCountableTopology X := by
  have := C.power J
  have := he.isInducing.hereditarilyLindelofSpace
  exact second he fun j ↦ pi_columns ((continuous_apply j).comp he.continuous)

theorem second_of_separable (he : IsEmbedding e) [SeparableSpace X] :
    SecondCountableTopology X :=
  second he fun j ↦ separable_columns ((continuous_apply j).comp he.continuous)

/-- Two criteria for having a countable base, valid for every subspace. -/
theorem subspaces (C : Construction) (A : Set (J → C.Space)) :
    (CountablePiCharacter A ↔ SecondCountableTopology A) ∧
    (SeparableSpace A ↔ SecondCountableTopology A) :=
  ⟨⟨fun _ ↦ second_of_pi IsEmbedding.subtypeVal, fun _ ↦ CountablePiCharacter.of_first⟩,
    ⟨fun _ ↦ second_of_separable IsEmbedding.subtypeVal, fun _ ↦ inferInstance⟩⟩

theorem not_second (C : Construction) (J : Type) [Nonempty J] :
    ¬ SecondCountableTopology (J → C.Space) := by
  intro _
  exact C.not_d J TargetSpaceClosures.vanDouwenDSpace_of_secondCountable_t1

theorem not_pi (C : Construction) (J : Type) [Nonempty J] [Countable J] :
    ¬ CountablePiCharacter (J → C.Space) :=
  fun _ ↦ C.not_second J (second_of_pi IsEmbedding.id)

theorem not_separable (C : Construction) (J : Type) [Nonempty J] [Countable J] :
    ¬ SeparableSpace (J → C.Space) :=
  fun _ ↦ C.not_second J (second_of_separable IsEmbedding.id)

end Construction

end TopologyByExample.DelayedRows
