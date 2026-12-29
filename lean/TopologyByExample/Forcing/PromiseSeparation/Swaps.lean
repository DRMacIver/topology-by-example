/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Promise
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Unpredictability in the iteration of forcing with promises

The involution exchanging the two halves of each tree applies at every stage, so no additional
forcing is needed to obtain the unpredictability principle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration CoherentNormality PartitionPromise Unpredictable

/-- Model-determined iterands are invariant from any stage on. -/
theorem Unpredictable.IsDetermined.invariant {M : CTM.{u}} {κ : ZFSet.{u}}
    {A : CSIterSpec M κ} (hA : IsDetermined A) (x : ZFSet.{u}) : Invariant A x := by
  obtain ⟨a, b, hA⟩ := hA
  intro c hc _ K K' hK hK' h
  have hN : (M.extend _ hK).carrier = (M.extend _ hK').carrier := h
  obtain ⟨h1, h2⟩ := hA.stage c hc K hK
  obtain ⟨h3, h4⟩ := hA.stage c hc K' hK'
  exact ⟨h1.trans ((congrArg a hN).trans h3.symm), h2.trans ((congrArg b hN).trans h4.symm)⟩

/-- Unpredictability in the pure iteration of forcing with promises. -/
theorem FanIteration.unpredictabilityPrincipleIn_promise {M : CTM.{u}} {G : Set ZFSet.{u}}
    (hc : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M (promiseSpec M aleph2In_mem isOrdinal_aleph2In)
      (ZFSet.mem_insert _ _)) G) : UnpredictabilityPrincipleIn (M.extend _ hG).carrier := by
  obtain ⟨W, c, e, hW, hce, hi⟩ := exists_hasSwap_promise.{u}
  obtain ⟨hcM, heM⟩ := hce _ M.model
  have hp := supplies_promise M aleph2In_mem isOrdinal_aleph2In
  obtain ⟨T, hT⟩ := exists_swapSystem_of_hasSwap
    (S := promiseSpec M aleph2In_mem isOrdinal_aleph2In) hW hcM heM isLimitOrdinal_aleph2In.2.2
    fun d hd _ _ K hK ↦ by
      rw [hp.stage d hd K hK]
      exact hi _
  exact unpredictabilityPrinciple (supplies_promise_isPicIn M _ _).stage hc
    ((isDetermined_of_eq promisePoset hp).invariant ∅) hT hG

assert_standard_axioms FanIteration.unpredictabilityPrincipleIn_promise

end TopologyByExample.Forcing
