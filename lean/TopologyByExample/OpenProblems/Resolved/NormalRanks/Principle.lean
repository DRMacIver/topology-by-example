/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular

/-!
# A small-set guessing principle at the successor of ℵω

Each ordinal below the successor has a cofinal set whose proper
initial segments are captured by sets of cardinality below ℵω.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set
open Cardinal hiding univ

namespace TopologyByExample.Forcing.Narrow

/-- Small sets at the successor of ℵω and the singular cardinal arithmetic used with them. -/
def Principle : Prop :=
  let μ := Cardinal.aleph (Ordinal.omega0 : Ordinal.{0})
  let lam := Order.succ μ
  let I := lam.ord.ToType
  (2 : Cardinal.{0}) ^ μ = lam ∧ ∃ F : I → Set I,
    (∀ β, #(F β) < μ) ∧ ∀ δ : I, ∃ A : Set I,
      A ⊆ Set.Iio δ ∧ (∀ γ < δ, ∃ β ∈ A, γ ≤ β) ∧ (∀ β ∈ A, ∀ γ ∈ A, γ < β → γ ∈ F β)

end TopologyByExample.Forcing.Narrow
