/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Menger strategies via countable remainders

If countable sets in X are closed, they admit open covers of X whose
members meet those sets only finitely. This transfers finite-choice
Menger strategies to spaces of at most the same size where finite
selections leave only countably many points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open CoverGames

/-- Every open cover admits a finite part leaving a countable remainder. -/
def CountableRemainder (Y : Type) [TopologicalSpace Y] : Prop :=
  ∀ U : Set (Set Y), Legal .point U → ∃ A ⊆ U, A.Finite ∧ (⋃₀ A)ᶜ.Countable

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

omit [TopologicalSpace Y] in
private theorem legal_test [CountableSetsClosed X] {e : Y → X}
    (he : Injective e) {C : Set Y} (hc : C.Countable) :
    Legal .point {W | IsOpen W ∧ (C ∩ e ⁻¹' W).Finite} := by
  refine ⟨⟨∅, isOpen_empty, by simp⟩, fun _ hw ↦ hw.1, fun h ↦ (h rfl).elim, ?_⟩
  rintro _ ⟨x, rfl⟩
  refine ⟨(e '' C \ {x})ᶜ, ⟨(CountableSetsClosed.out _
    ((hc.image e).mono sdiff_subset)).isOpen_compl, ?_⟩, singleton_subset_iff.mpr (by simp)⟩
  apply ((finite_singleton x).preimage he.injOn).subset
  intro y hy
  exact by_contra fun h ↦ hy.2 ⟨mem_image_of_mem _ hy.1, h⟩

/-- Transfer a finite-choice Menger strategy without spending more memory. -/
theorem transfer [CountableSetsClosed X] (e : Y → X) (he : Injective e)
    (hy : CountableRemainder Y) {m : Memory} (h : Wins .point .fin m X) :
    Wins .point .fin m Y := by
  classical
  obtain ⟨G, hg, hw⟩ := h.out
  choose! A ha hf hc using hy
  choose! f hmem hpt using fun U (hu : Legal .point U) (y : Y) ↦
    hu.2.2.2 {y} ⟨y, rfl⟩
  let C (U) := (⋃₀ A U)ᶜ
  let test (U : ℕ → Set (Set Y)) (n : ℕ) := {W | IsOpen W ∧ (C (U n) ∩ e ⁻¹' W).Finite}
  let added (U : Set (Set Y)) (B : Set (Set X)) :=
    ⋃ W ∈ B, C U ∩ e ⁻¹' W
  refine ⟨fun U n ↦ A (U n) ∪ f (U n) '' added (U n) (G (test U) n), ?_, ?_⟩
  · intro U V n h
    have hh : G (test U) n = G (test V) n := hg _ _ n fun i hi ↦ by
      unfold test
      rw [h i hi]
    dsimp only
    rw [hh, h n (by cases m <;> simp [Memory.sees])]
  intro U hu
  obtain ⟨hr, hs⟩ := hw (test U) fun n ↦ legal_test he (hc _ (hu n))
  refine ⟨fun n ↦ ⟨union_subset (ha _ (hu n))
    (image_subset_iff.mpr fun y _ ↦ hmem _ (hu n) y), ?_⟩, ?_⟩
  · have hfin : (G (test U) n).Finite := (hr n).2
    exact (hf _ (hu n)).union ((hfin.biUnion fun W hW ↦ ((hr n).1 hW).2).image _)
  rintro _ ⟨y, rfl⟩
  obtain ⟨W, hm, ht⟩ := hs {e y} ⟨e y, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  by_cases hy' : y ∈ ⋃₀ A (U n)
  · obtain ⟨a, ha', hay⟩ := mem_sUnion.mp hy'
    exact ⟨a, mem_iUnion.mpr ⟨n, Or.inl ha'⟩, singleton_subset_iff.mpr hay⟩
  have hm' : y ∈ added (U n) (G (test U) n) :=
    mem_iUnion₂.mpr ⟨W, hn, hy', ht rfl⟩
  exact ⟨f (U n) y, mem_iUnion.mpr ⟨n, Or.inr (mem_image_of_mem _ hm')⟩,
    hpt _ (hu n) y⟩

end TopologyByExample.CountableDeletion
