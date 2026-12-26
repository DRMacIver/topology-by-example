/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionRetraction
public import TopologyByExample.Spaces.OrbitRepetitionTruncations
public import TopologyByExample.Spaces.OrbitRepetitionFan
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.TinyBundle001

/-!
# The countable chain condition on repetitions

The inclusion is dense and the full power is a retract. In the case of
cones on binary cubes the full power is an image of a product of separable
spaces, for arbitrary sizes of the cube.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

/-- The countable chain condition on the full countable power. -/
def PowerCCC (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ S : Set (Set (ℕ → X)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
    S.PairwiseDisjoint id → S.Countable

/-- Density transfers the countable chain condition to the repetition space.
The even-coordinate projection transfers the condition back. -/
theorem ccc_iff {X : Type*} [TopologicalSpace X] [Nonempty (Space X)] :
    (∀ S : Set (Set (Space X)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔ PowerCCC X := by
  obtain ⟨f, g, _, hc, hl⟩ := retract (X := X)
  exact ⟨ccc_of_continuous_denseRange hc hl.surjective.denseRange,
    ccc_of_isDenseInducing ⟨⟨rfl⟩, denseRange⟩⟩

open scoped unitInterval

/-- Repetitions over every binary cube cone have a ccc ambient power. -/
theorem fan_powerCCC (J : Type) : PowerCCC (Fan J) := by
  let Y := (ℕ × J) ⊕ ℕ → Bool × I
  let p (u : Y) (n : ℕ) := CantorFan.join J false
    (fun j ↦ (u (.inl (n, j))).1, (u (.inr n)).2)
  have hc : Continuous p := continuous_pi fun n ↦
    (CantorFan.continuous_join J false).comp
      ((continuous_pi fun j ↦ (continuous_apply _).fst).prodMk (continuous_apply _).snd)
  have hs : Function.Surjective p := by
    intro x
    choose u hu using fun n ↦ CantorFan.surjective J false (x n)
    exact ⟨Sum.elim (fun a ↦ ((u a.1).1 a.2, 0)) (fun n ↦ (false, (u n).2)), funext hu⟩
  exact ccc_of_continuous_denseRange hc hs.denseRange
    (ccc_pi_of_separable (Y := fun _ ↦ Bool × I))

end TopologyByExample.OrbitRepetition
