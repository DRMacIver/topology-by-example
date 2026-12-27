/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideLindelof
import Mathlib.Data.Fin.Tuple.Basic

/-!
# Lower-dimensional parts of a right-separated family

Assume the preceding power is hereditarily Lindelöf. A right-separated
family in the next power has only countably many terms with a repetition,
and only countably many hitting any fixed countable set of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.PowerRows

open WideLindelof OrdinalCombinatorics

variable {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]

/-- Open neighbourhoods separating each term from all later ones. -/
def Separated (x : I → X) : Prop :=
  ∃ U : I → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, x i ∈ U i) ∧
    ∀ i j, i < j → x j ∉ U i

/-- Only countably many terms of a right-separated family can belong
to a continuous image of a hereditarily Lindelöf space. -/
theorem Separated.countable_image {x : I → X} (h : Separated x)
    [HereditarilyLindelofSpace Z] {f : Z → X} (hf : Continuous f) :
    {i | x i ∈ range f}.Countable := by
  obtain ⟨U, ho, hm, hs⟩ := h
  have hl := HereditarilyLindelofSpace.isLindelof (f ⁻¹' range x)
  obtain ⟨B, hb, hc⟩ := hl.elim_countable_subcover (fun i ↦ f ⁻¹' U i)
    (fun i ↦ (ho i).preimage hf) (by
      rintro z ⟨i, hi⟩
      exact mem_iUnion.mpr ⟨i, show f z ∈ U i from hi ▸ hm i⟩)
  obtain ⟨b, hB⟩ := exists_bound_of_countable hb
  refine (to_countable (Iio b)).mono ?_
  rintro i ⟨z, hz⟩
  obtain ⟨j, hj, hjz⟩ := mem_iUnion₂.mp (hc (show z ∈ f ⁻¹' range x from ⟨i, hz.symm⟩))
  have hji : x i ∈ U j := hz ▸ (show f z ∈ U j from hjz)
  exact lt_of_le_of_lt (le_of_not_gt fun h ↦ hs j i h hji) (hB hj)

variable {n : ℕ} [HereditarilyLindelofSpace (Fin n → X)] {x : I → Fin (n + 1) → X}

private theorem graph (h : Separated x) (k : Fin (n + 1)) {u : (Fin n → X) → X}
    (hu : Continuous u) :
    {i | x i k = u (k.removeNth (x i))}.Countable := by
  let f : (Fin n → X) → Fin (n + 1) → X := fun z ↦ k.insertNth (u z) z
  have hf : Continuous f := continuous_pi fun j ↦ by
    by_cases hj : j = k
    · subst j
      simpa only [f, Fin.insertNth_apply_same] using
        (show Continuous (fun z : Fin n → X ↦ u z) from hu)
    obtain ⟨l, rfl⟩ := Fin.exists_succAbove_eq hj
    simpa only [f, Fin.insertNth_apply_succAbove] using
      (show Continuous (fun z : Fin n → X ↦ z l) from continuous_apply l)
  refine (h.countable_image hf).mono ?_
  exact fun i hi ↦ ⟨k.removeNth (x i), Fin.insertNth_eq_iff.mpr ⟨Eq.symm hi, rfl⟩⟩

theorem Separated.countable_repetitions (h : Separated x) :
    {i | ¬Injective (x i)}.Countable := by
  refine (countable_iUnion fun k : Fin (n + 1) ↦ countable_iUnion fun l : Fin n ↦
    graph h k (continuous_apply l)).mono ?_
  intro i hi
  obtain ⟨k, l, he, hn⟩ := not_injective_iff.mp hi
  obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq hn.symm
  exact mem_iUnion₂.mpr ⟨k, j, he⟩

theorem Separated.countable_hits (h : Separated x) {B : Set X} (hb : B.Countable) :
    {i | ∃ k, x i k ∈ B}.Countable := by
  refine (countable_iUnion fun k : Fin (n + 1) ↦ hb.biUnion fun y _ ↦
    graph h k (continuous_const (y := y))).mono ?_
  rintro i ⟨k, hk⟩
  exact mem_iUnion.mpr ⟨k, mem_iUnion₂.mpr ⟨x i k, hk, rfl⟩⟩

end TopologyByExample.PowerRows
