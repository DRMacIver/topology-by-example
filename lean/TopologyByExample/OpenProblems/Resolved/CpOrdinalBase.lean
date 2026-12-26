/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.SigmaMetacompact

/-!
# Patterns for continuous functions on the closed ordinal interval

Each finite list of rational thresholds gives a binary pattern at each
ordinal. Cutting off the pattern replaces a final segment with its value
at the endpoint.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section

noncomputable section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CpOrdinalCover

/-- The closed ordinal interval. -/
abbrev K := WithTop OmegaOne

/-- The pointwise function space in the question. -/
abbrev Z := CpSpace (OnePoint OmegaOne)

/-- Coordinates in the order presentation of the domain. -/
def e : K ≃ₜ OnePoint OmegaOne := OmegaOnePlusOne.homeomorphWithTop.symm

/-- Threshold pattern on the closed ordinal interval. -/
def code (Γ : Finset ℚ) (f : Z) (x : K) (r : Γ) : Bool :=
  decide ((r.val : ℝ) < f.val (e x))

/-- Use the endpoint value from p onwards. -/
def cut {α : Type} (q : K → α) (p x : K) : α := if x < p then q x else q ⊤

/-- A closed condition keeping the function away from every threshold. -/
def Safe (Γ : Finset ℚ) (n : ℕ) (f : Z) : Prop :=
  ∀ x, ∀ r ∈ Γ, 1 / (n + 1 : ℝ) ≤ |f.val x - r|

end TopologyByExample.OpenProblems.Resolved.CpOrdinalCover
