/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Embeds
public import TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Decision tables with common thin relations

Every table deciding edges on the countable ordinals appears at all sufficiently late levels.
At any stage of the finite support iteration, the thin relations read from the current level
admit embeddings into one thin relation in the stage extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel

/-- The preparation needed to schedule free sets despite a large power set of `ω₁`. -/
@[expose] def Prepared (M : CTM.{u}) : Prop :=
  ∃ D ∈ M.carrier,
    (∀ α ∈ aleph2In M.carrier, ∀ x ∈ M.carrier,
      x ⊆ ZFSet.prod (fsDomain M.carrier α)
        (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) →
      ∃ δ ∈ aleph2In M.carrier, ∀ β ∈ aleph2In M.carrier, δ ∈ β → x ∈ apply D β) ∧
    (∀ α ∈ aleph2In M.carrier, ∀ P : ForcingPoset M.carrier, P.P = fsDomain M.carrier α →
      HasCCC M.carrier P → ∀ G, ∀ hg : IsGeneric P G,
      ∃ U, FreePoset.Thin (M.extend P hg).carrier U ∧
      ∀ x ∈ apply D α, ∀ S,
        (∀ a ∈ aleph1In M.carrier, ∀ b ∈ aleph1In M.carrier,
          ZFSet.pair a b ∈ S ↔ ∃ p ∈ G, ZFSet.pair p (ZFSet.pair a b) ∈ x) →
        FreePoset.Thin (M.extend P hg).carrier S →
          ∃ e ∈ (M.extend P hg).carrier, FreeBranches.Embeds (M.extend P hg).carrier S e U)

end TopologyByExample.Forcing.FreeBook
