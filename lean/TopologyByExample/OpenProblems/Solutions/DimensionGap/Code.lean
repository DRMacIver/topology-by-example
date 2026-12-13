/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.UnitInterval

/-!
# Coding subspaces by sequences of discrete symbols

A cube has a finite cover by spaces that embed into countable powers of discrete spaces.
A metrizable extension that preserves such covers therefore retains a finite upper
bound on its large inductive dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

/-- A topological embedding into a sequence space on a discrete alphabet. -/
def HasCode (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (D : Type) (_ : TopologicalSpace D) (_ : DiscreteTopology D) (f : X → ℕ → D), IsEmbedding f

/-- A cover by `m` pieces admitting discrete codes. -/
def CodedCover (X : Type) [TopologicalSpace X] (m : ℕ) : Prop :=
  ∃ S : Fin m → Set X, (∀ x, ∃ i, x ∈ S i) ∧ ∀ i, HasCode ↥(S i)

end TopologyByExample.OpenProblems.DimensionGap
