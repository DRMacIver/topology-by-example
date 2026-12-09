/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Bases

/-!
# Shared definitions for the condensation counterexample

The set of eventually-false binary sequences, and nowhere separability of a space. These are
shared by the files that build a locally compact space condensing onto a separable space but not
onto a separable compact space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1059

/-- The binary sequences that are eventually `false`. -/
def evZero : Set (ℕ → Bool) := {s | ∃ N, ∀ i, N ≤ i → s i = false}

/-- A space is nowhere separable if no nonempty open subset of it is separable. -/
def NowhereSeparable (K : Type*) [TopologicalSpace K] : Prop :=
  ∀ V : Set K, IsOpen V → V.Nonempty → ¬ IsSeparable V

end TopologyByExample.OpenProblems.Solutions.TbeOp1059
