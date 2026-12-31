/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRetract.Transport
public import TopologyByExample.OpenProblems.TopologicalGroups

/-!
# A countable Bohr subgroup which is not a retract

The subgroup of doubles in the direct sum of countably many copies of
the cyclic group of order four is countably infinite. The square
obstruction rules out a continuous retraction in the Bohr topologies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRetract

open TopologicalGroups

/-- TBE-OP-0899. A countable subgroup need not be a Bohr retract. -/
theorem op899 : ¬ DikranjanShakhmatovBohrCountableSubgroupRetract := by
  intro h
  let D := ℕ →₀ ZMod 4
  let f : D →+ D := (2 : ℕ) • AddMonoidHom.id D
  let H := f.range
  let e (n : ℕ) := f.rangeRestrict (Finsupp.single n 1)
  have hi : Injective e := by
    intro n m he
    by_contra hne
    have he' := congrArg (fun x : H ↦ x.val n) he
    change (2 : ℕ) • (Finsupp.single n (1 : ZMod 4) n) =
      (2 : ℕ) • (Finsupp.single m (1 : ZMod 4) n) at he'
    rw [Finsupp.single_eq_same, Finsupp.single_eq_of_ne hne] at he'
    exact (by decide : (2 : ℕ) • (1 : ZMod 4) ≠ (2 : ℕ) • (0 : ZMod 4)) he'
  have : Infinite H := Infinite.of_injective e hi
  have hD (x : D) : 4 • x = 0 := by
    ext n
    exact (show 4 • x n = 0 from (by decide : ∀ z : ZMod 4, 4 • z = 0) (x n))
  have hc : Countable (H.toSubgroup : Set (Multiplicative D)) := inferInstanceAs (Countable H)
  obtain ⟨r, hr, he⟩ := h (Multiplicative D) H.toSubgroup hc
  exact conflict hD (H := H) (fun v ↦ v.property) (test_of_retraction hD r hr he)

end TopologyByExample.OpenProblems.Resolved.BohrRetract
