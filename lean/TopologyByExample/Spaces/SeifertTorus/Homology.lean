/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertTorus.Space
public import TopologyByExample.Theorems.TwistedTorus.FirstHomology
public import TopologyByExample.Theorems.SwappedPair.Detector
public import TopologyByExample.Theorems.TwistedTorus.Witness

/-!
# An aspherical space with trivial first homology and torsion in degree two

The permutation action annihilates all translation classes in degree
one. In degree two, a swapped pair of translations survives because the
sign cocycle distinguishes the two orders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SeifertTorus

open FinitePoset.SmallOrders TwistedTorus

attribute [local instance] pathConnected aspherical

theorem trivialFirst : TrivialFirstHomologySpace Space := by
  have := Seifert.trivialFirst
  have := Seifert.pathConnected
  exact trivial_first_of_deck origin base action (MulEquiv.inv' _).symm fundamental
    (presentation.symm Seifert.a) interchange action_cycle ⟨action_swap.1, action_swap.2.1⟩

/-- A class of order two in the second integral singular homology. -/
theorem second_torsion : ∃ z : SingularHomology ℤ Space 2, z ≠ 0 ∧ 2 • z = 0 :=
  (witness action interchange action_swap).homology_torsion origin fundamental

theorem not_torsionFree : ¬ TorsionFreeHomologySpace Space :=
  (witness action interchange action_swap).not_torsionFreeHomology origin fundamental

end TopologyByExample.SeifertTorus
