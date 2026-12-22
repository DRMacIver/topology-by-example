/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Basic
public import Mathlib.Basic.Real.Basic

/-!
# The upper chain of natural numbers with continuum many limits

The chain is open. Each added point has a neighbourhood base obtained
by adjoining the point to a final segment of the chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.TailLimits

/-- A chain of natural numbers and its distinct limits. -/
inductive Space
  /-- A point on the chain. -/
  | step (n : ℕ)
  /-- A limit of the chain. -/
  | tip (r : ℝ)

open Space

instance : Nonempty Space := ⟨step 0⟩

/-- A tail of the open chain. -/
def tail (n : ℕ) : Set Space := {x | ∃ m ≥ n, step m = x}

/-- A basic neighbourhood at a limit. -/
def basic (r : ℝ) (n : ℕ) : Set Space := insert (tip r) (tail n)

@[simp] theorem step_mem {m n : ℕ} : step m ∈ tail n ↔ n ≤ m := by simp [tail]

@[simp] theorem tip_notMem {r : ℝ} {n : ℕ} : tip r ∉ tail n := by simp [tail]

theorem tail_anti : Antitone tail := by
  rintro i j h _ ⟨m, hm, rfl⟩
  exact step_mem.mpr (h.trans hm)

instance : TopologicalSpace Space where
  IsOpen U := (∀ n, step n ∈ U → tail n ⊆ U) ∧ (∀ r, tip r ∈ U → ∃ n, tail n ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ subset_univ _, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun n h ↦ subset_inter (hu.1 n h.1) (hv.1 n h.2), fun r h ↦ ?_⟩
    obtain ⟨i, hi⟩ := hu.2 r h.1
    obtain ⟨j, hj⟩ := hv.2 r h.2
    exact ⟨max i j, subset_inter ((tail_anti (le_max_left _ _)).trans hi)
      ((tail_anti (le_max_right _ _)).trans hj)⟩
  isOpen_sUnion _ hs := by
    constructor
    · rintro n ⟨U, hu, h⟩
      exact ((hs U hu).1 n h).trans (subset_sUnion_of_mem hu)
    · rintro r ⟨U, hu, h⟩
      obtain ⟨n, hn⟩ := (hs U hu).2 r h
      exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

theorem tail_open (n : ℕ) : IsOpen (tail n) :=
  ⟨fun _ h ↦ tail_anti (step_mem.mp h), fun _ h ↦ (tip_notMem h).elim⟩

theorem basic_open (r : ℝ) (n : ℕ) : IsOpen (basic r n) := by
  refine ⟨?_, fun _ _ ↦ ⟨n, subset_insert _ _⟩⟩
  rintro i (h | h)
  · cases h
  exact (tail_anti (step_mem.mp h)).trans (subset_insert _ _)

theorem tail_of_nonempty {U : Set Space} (hu : IsOpen U) (h : U.Nonempty) :
    ∃ n, tail n ⊆ U := by
  rcases h with ⟨n | r, h⟩
  · exact ⟨n, hu.1 n h⟩
  · exact hu.2 r h

end TopologyByExample.TailLimits
