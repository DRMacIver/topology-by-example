/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSEscapePrefixes
public import TopologyByExample.Theorems.EventualBounds

/-!
# Actual simultaneous escape from an unbounded family

An unbounded family has an unbounded evaluation coordinate. When one coordinate
of each finite tuple is eventually pointwise below all the others, a sequence
of actual tuples diverges simultaneously at a common coordinate. A free
ultrafilter on that sequence gives the fixed prefixes and arbitrarily large
next values needed in the meeting argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.TodorcevicStrongS

/-- An eventually unbounded family cannot be bounded at every evaluation coordinate. -/
theorem exists_unbounded_evaluation {F : Set (ℕ → ℕ)}
    (hF : CardinalCharacteristics.IsUnbounded F) :
    ∃ n : ℕ, ¬BddAbove ((fun f : ℕ → ℕ ↦ f n) '' F) := by
  classical
  by_contra! h
  choose g hg using h
  apply hF
  refine ⟨g, fun f hf ↦ Eventually.of_forall (fun n ↦ ?_)⟩
  exact hg n (mem_image_of_mem _ hf)

/-- Ordered tuples in an unbounded family admit actual simultaneous prefix escape witnesses. -/
theorem exists_joint_escape {J ι : Type*} [Finite ι]
    (v : J → ι → ℕ → ℕ) (S : Set J) (i₀ : ι) (m₀ : ℕ)
    (hmin : ∀ x ∈ S, ∀ i n, m₀ ≤ n → v x i₀ n ≤ v x i n)
    (hshort : ∀ n < m₀, BddAbove ((fun x ↦ v x i₀ n) '' S))
    (hunbounded : CardinalCharacteristics.IsUnbounded ((fun x ↦ v x i₀) '' S)) :
    ∃ (m : ι → ℕ) (t : ∀ i, Fin (m i) → ℕ), ∀ N : ℕ,
      ∃ x ∈ S, (∀ i, ∀ k : Fin (m i), v x i k = t i k) ∧ ∀ i, N < v x i (m i) := by
  classical
  obtain ⟨n, hn⟩ := exists_unbounded_evaluation hunbounded
  have hn' : ¬BddAbove ((fun x ↦ v x i₀ n) '' S) := by
    simpa only [image_image] using hn
  have hmn : m₀ ≤ n := le_of_not_gt (fun h ↦ hn' (hshort n h))
  have hex : ∀ N : ℕ, ∃ x ∈ S, N < v x i₀ n := by
    intro N
    obtain ⟨z, hz, hNz⟩ := not_bddAbove_iff.mp hn' N
    obtain ⟨x, hx, rfl⟩ := hz
    exact ⟨x, hx, hNz⟩
  choose x hx hlarge using hex
  let U : Ultrafilter ℕ := Ultrafilter.of atTop
  have hfirst : Tendsto (fun N ↦ v (x N) i₀ n) atTop atTop :=
    tendsto_atTop_mono (fun N ↦ (hlarge N).le) tendsto_id
  have hcoord (i : ι) : Tendsto (fun N ↦ v (x N) i n) (U : Filter ℕ) atTop :=
    (tendsto_atTop_mono (fun N ↦ hmin (x N) (hx N) i n hmn) hfirst).mono_left
      (Ultrafilter.of_le atTop)
  obtain ⟨m, t, hw⟩ := exists_simultaneous_escape_witness U
    (fun N i k ↦ v (x N) i k) (fun i ↦ ⟨n, hcoord i⟩)
  refine ⟨m, t, fun N ↦ ?_⟩
  obtain ⟨j, hj, hNj⟩ := hw N
  exact ⟨x j, hx j, hj, hNj⟩

end TopologyByExample.TodorcevicStrongS
