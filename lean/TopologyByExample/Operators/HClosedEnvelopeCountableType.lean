/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.HClosedEnvelopeLevels
public import TopologyByExample.Theorems.PointwiseTypeCriteria
import Mathlib.Tactic.TypeStar

/-!
# Countable type and the refined Stone–Čech product

The closed embedding of a Tychonoff space and a compact open level
control the two universal conditions and the existential condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.HClosedEnvelope

variable {X : Type*} [TopologicalSpace X]

/-- The refined Stone–Čech product reflects countable type over Tychonoff spaces. -/
theorem countableType (ht : CompletelyRegularSpace X ∧ T2Space X)
    (h : CountableTypeSpace (HClosedEnvelope X)) : CountableTypeSpace X := by
  obtain ⟨_, _⟩ := ht
  let : T35Space X := {}
  exact h.preimage closed_base.isProperMap

/-- The refined Stone–Čech product reflects pointwise countable type over Tychonoff spaces. -/
theorem pointwiseCountableType (ht : CompletelyRegularSpace X ∧ T2Space X)
    (h : PointwiseCountableType (HClosedEnvelope X)) : PointwiseCountableType X := by
  obtain ⟨_, _⟩ := ht
  let : T35Space X := {}
  exact h.preimage closed_base.isProperMap

/-- A finite level supplies a nonempty compact set of countable character. -/
theorem hasCompactSetOfCountableCharacter [Nonempty X] :
    HasCompactSetOfCountableCharacter (HClosedEnvelope X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  refine ⟨_, ⟨_, mem_range_self (f := level 0) (stoneCechUnit x)⟩, compact_level 0, ?_⟩
  rw [(open_level 0).nhdsSet_eq]
  infer_instance

end TopologyByExample.HClosedEnvelope
