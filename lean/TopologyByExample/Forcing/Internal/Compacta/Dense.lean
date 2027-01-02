/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Basic

/-!
# Hereditary separability implies countable tightness in the model

The dense subset witnessing separability of the given subset works for every
point of its closure at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X τ A B x : ZFSet.{u}}

/-- Adherence to a set implies adherence to any family dense there. -/
theorem Adherent.trans (ha : Adherent τ A x) (hb : ∀ y ∈ A, Adherent τ B y) :
    Adherent τ B x := by
  intro U hu hx
  obtain ⟨y, hy, hyu⟩ := ha U hu hx
  exact hb y hy U hu hyu

/-- A common countable witness for all points adhering to each internal subset. -/
theorem HereditarilySeparable.countablyTight (h : HereditarilySeparable M X τ) :
    CountablyTight M X τ := by
  intro S hs x _ hx
  obtain ⟨D, hd, hc, ha⟩ := h S hs
  exact ⟨D, hd, hc, hx.trans ha⟩

end TopologyByExample.Forcing.Internal
