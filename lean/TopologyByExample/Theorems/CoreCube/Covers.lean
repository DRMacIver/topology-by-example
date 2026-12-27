/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Pieces
public import TopologyByExample.Theorems.ZeroDimensionalUnions
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# Countable-dimensional and σ-compact spaces obtained by the row construction

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type}

/-- Combine covers on the three embedded spaces, adding the row points
as singletons. The sets in these covers need not be open. -/
theorem countable_cover (P : Set (Space A S T) → Prop)
    (h : ∀ x, P {x})
    {B : ℕ → Set A.B} (hb : (⋃ n, B n) = univ) (pb : ∀ n, P (base '' B n))
    {L : ℕ → Set S} (hl : (⋃ n, L n) = univ) (pl : ∀ n, P (left '' L n))
    {R : ℕ → Set T} (hr : (⋃ n, R n) = univ) (pr : ∀ n, P (right '' R n)) :
    ∃ C : ℕ → Set (Space A S T), (⋃ n, C n) = univ ∧ ∀ n, P (C n) := by
  let I := ℕ ⊕ ℕ ⊕ ℕ ⊕ A.Index × Option ℕ
  let F : I → Set (Space A S T)
    | .inl n => base '' B n
    | .inr (.inl n) => left '' L n
    | .inr (.inr (.inl n)) => right '' R n
    | .inr (.inr (.inr ri)) => {row ri.1 ri.2}
  obtain ⟨e, he⟩ := (countable_iff_exists_surjective (α := I)).mp inferInstance
  refine ⟨F ∘ e, eq_univ_of_forall ?_, fun n ↦ ?_⟩
  · intro x
    suffices ∃ i, x ∈ F i by
      obtain ⟨i, hi⟩ := this
      obtain ⟨n, rfl⟩ := he i
      exact mem_iUnion.mpr ⟨n, hi⟩
    cases x with
    | base b =>
      obtain ⟨n, hn⟩ := mem_iUnion.mp (show b ∈ ⋃ n, B n by rw [hb]; trivial)
      exact ⟨.inl n, mem_image_of_mem _ hn⟩
    | left s =>
      obtain ⟨n, hn⟩ := mem_iUnion.mp (show s ∈ ⋃ n, L n by rw [hl]; trivial)
      exact ⟨.inr (.inl n), mem_image_of_mem _ hn⟩
    | right t =>
      obtain ⟨n, hn⟩ := mem_iUnion.mp (show t ∈ ⋃ n, R n by rw [hr]; trivial)
      exact ⟨.inr (.inr (.inl n)), mem_image_of_mem _ hn⟩
    | row r i => exact ⟨.inr (.inr (.inr (r, i))), rfl⟩
  · change P (F (e n))
    rcases e n with k | k | k | ri
    · exact pb k
    · exact pl k
    · exact pr k
    · exact h _

variable [TopologicalSpace S] [TopologicalSpace T]

theorem sigma [SigmaCompactSpace A.B] [SigmaCompactSpace S] [SigmaCompactSpace T] :
    SigmaCompactSpace (Space A S T) := by
  obtain ⟨B, hb, hB⟩ := isSigmaCompact_univ (X := A.B)
  obtain ⟨L, hl, hL⟩ := isSigmaCompact_univ (X := S)
  obtain ⟨R, hr, hR⟩ := isSigmaCompact_univ (X := T)
  obtain ⟨C, hc, hC⟩ := countable_cover (A := A) (S := S) (T := T)
    IsCompact (fun _ ↦ isCompact_singleton) hB (fun n ↦ (hb n).image continuous_base)
    hL (fun n ↦ (hl n).image continuous_left) hR (fun n ↦ (hr n).image continuous_right)
  exact ⟨C, hC, hc⟩

open PolishSpaces

theorem dimension [CountableDimensionalSpace A.B] [CountableDimensionalSpace S]
    [CountableDimensionalSpace T] : CountableDimensionalSpace (Space A S T) := by
  obtain ⟨B, hb, hB⟩ := CountableDimensionalSpace.out (X := A.B)
  obtain ⟨L, hl, hL⟩ := CountableDimensionalSpace.out (X := S)
  obtain ⟨R, hr, hR⟩ := CountableDimensionalSpace.out (X := T)
  exact ⟨countable_cover (fun U : Set (Space A S T) ↦ ZeroDimensionalSpace U)
    (fun x ↦ by infer_instance) hb
    (fun n ↦ zeroDimensionalSpace_image embedding_base.isInducing (hB n)) hl
    (fun n ↦ zeroDimensionalSpace_image closed_left.isInducing (hL n)) hr
    (fun n ↦ zeroDimensionalSpace_image closed_right.isInducing (hR n))⟩

end Space

end TopologyByExample.CoreCube
