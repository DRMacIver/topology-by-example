/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Closure

/-!
# Closure of lists under countable-valued maps

The density argument uses less than cofinal repetition of exact
lists. A single closed list for each countable-valued map suffices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

/-- Some row is closed under the countable sections, includes the
natural numbers, and omits its own index. -/
def Robust (V : Set ZFSet.{u}) [TransitiveModel V] (e : ZFSet.{u}) :=
  ∀ R : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V R →
    (∀ t ∈ ZFSet.prod ZFSet.omega (finSubsetsIn V (aleph2In V)),
      IsCountableIn V (ZFSet.sep (R t) (aleph2In V))) →
    ∃ i ∈ aleph2In V, ∃ M ∈ V, M ⊆ aleph2In V ∧ ZFSet.omega ⊆ M ∧ i ∉ M ∧
      (∀ s, s ∈ M ↔ ∃ j ∈ ZFSet.omega, apply e (ZFSet.pair i j) = s) ∧
      ∀ n ∈ ZFSet.omega, ∀ A ∈ finSubsetsIn V M, ∀ s ∈ aleph2In V,
        R (ZFSet.pair n A) s → s ∈ M

theorem ExactIn.robust {V : Set ZFSet.{u}} [TransitiveModel V] {e : ZFSet.{u}}
    (h : ExactIn V (aleph2In V) e) : Robust V e :=
  closed_index h

end TopologyByExample.Forcing.RowBounds

end
