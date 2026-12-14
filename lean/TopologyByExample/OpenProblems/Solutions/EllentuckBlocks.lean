/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Constructions
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Matching infinitely many finite blocks in Baire space

Every finite prescription on a sufficiently late block is compatible with the
coordinates fixed by a given basic open set. Intersect over all lower bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.EllentuckBlocks

/-- Along any fixed infinite set of indices, a residual set of functions matches
infinitely many prescribed blocks. The blocks may overlap. -/
theorem «matches» (T : ℕ → Finset ℕ) (low : ∀ i j, j ∈ T i → i ≤ j)
    (b : ℕ → ℕ → ℕ) (s : Set ℕ) (hs : s.Infinite) :
    ∀ᶠ f : ℕ → ℕ in residual (ℕ → ℕ), {i | i ∈ s ∧ ∀ j ∈ T i, f j = b i j}.Infinite := by
  simp only [Set.infinite_iff_exists_gt, mem_ofPred_eq, eventually_countable_forall]
  intro n
  apply residual_of_dense_open
  · rw [isOpen_pi_iff]
    rintro f ⟨i, ⟨hi, hf⟩, hn⟩
    refine ⟨T i, fun j ↦ {b i j}, fun j hj ↦ ⟨isOpen_discrete _, hf j hj⟩, ?_⟩
    exact fun g hg ↦ ⟨i, ⟨hi, fun j hj ↦ hg j hj⟩, hn⟩
  · rw [dense_iff_inter_open]
    rintro U hU ⟨f, hf⟩
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hU f hf
    obtain ⟨i, hi, hlarge⟩ := hs.exists_gt (max n (I.sup id))
    refine ⟨fun j ↦ if i ≤ j then b i j else f j, hsub ?_,
      i, ⟨hi, fun j hj ↦ ite_eq_left (low i j hj)⟩, (le_max_left _ _).trans_lt hlarge⟩
    intro j hj
    have hj' : j < i := (Finset.le_sup (f := id) hj).trans_lt
      ((le_max_right _ _).trans_lt hlarge)
    simpa only [ite_eq_right hj'.not_ge] using (hu j hj).2

end TopologyByExample.OpenProblems.Solutions.EllentuckBlocks
