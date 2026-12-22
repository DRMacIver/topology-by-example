/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.MillerComponents
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# The ordinal sum reduction for Miller's question

The ordinal sum criterion and the component construction are in the main library.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
This file was refactored by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.Miller

open TopologyByExample.Miller

/-- A counterexample on any carrier refutes the finite stabilization assertion. -/
public theorem of_counterexample {X : Type} {D : Set (Set X)} (h : Counterexample D) :
    ¬ PorterWoodsMonkSetTheory.AbstractBorelRingUnionStabilizesAtFiniteLevel := by
  intro stable
  obtain ⟨n, hn⟩ := stable X D h.union h.inter h.closed
  exact h.unbounded n hn

/-- Unbounded finite additive orders suffice to refute the stabilization assertion. -/
public theorem miller_sum {X : Type} (h : ∀ n : ℕ,
    ∃ R : Set (Set X), TopologyByExample.Miller.Algebra R ∧
    ∃ m, TopologyByExample.Miller.Algebra (Lev R m) ∧
      (∀ f : ℕ → Set X, (∀ i, f i ∈ Lev R m) → (⋃ i, f i) ∈ Lev R m) ∧
      ∃ A ∈ Lev R m, A ∉ Lev R n) :
    ¬ PorterWoodsMonkSetTheory.AbstractBorelRingUnionStabilizesAtFiniteLevel := by
  obtain ⟨_, hF⟩ := exists_of_unbounded (Y := fun _ ↦ X) h
  exact of_counterexample hF

end TopologyByExample.OpenProblems.Resolved.Miller
