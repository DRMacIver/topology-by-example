/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Basic

/-!
# Properties of the actual stages of an iteration

A supplied property is uniform over starting posets. During an iteration an additional
hypothesis, such as a guessing property of each intermediate extension, can become available.
Discharge that hypothesis once, at the actual stages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {Φ Ψ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- A property of the iterands evaluated in the extensions by their initial segments. -/
@[expose] def AtStages (S : CSIterSpec M κ) (Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop) :
    Prop :=
  ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K),
    Φ (M.extend _ hK) ((csIterStageQ M S hγ).eval hK)

/-- Apply a uniform implication at the stages where its hypothesis is available. -/
theorem AtStages.apply (h : AtStages S Φ) (hi : Supplies S fun N Q ↦ Φ N Q → Ψ N Q) :
    AtStages S Ψ := fun γ hγ K hK ↦ hi.stage γ hγ K hK (h γ hγ K hK)

end TopologyByExample.Forcing.ProperIteration
