/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsCone

/-!
# Pseudonormality and realcompactness in punctured bands

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type} [Uncountable D] {k n : ℕ}

/-- If there are at least two levels and a nonzero lower bound,
the space lacks three separation and covering properties. -/
theorem obstruction (hp : 0 < k) (h : k < n) :
    ¬PseudonormalSpace (Point D k n) ∧ ¬CountablyParacompactSpace (Point D k n) ∧
      ¬RealcompactSpace (Point D k n) := by
  obtain ⟨s, _, he⟩ := (infinite_univ (α := D)).exists_subset_card_eq (k - 1)
  have := uncountable_outside s
  let E := cone s (k := k) (by rw [he, Nat.sub_add_cancel hp]) h
  exact ⟨E.not_pseudonormal, E.family.not_countablyParacompact, E.family.not_realcompact⟩

theorem not_pseudo (hp : 0 < k) (h : k < n) : ¬PseudonormalSpace (Point D k n) :=
  (obstruction hp h).1

theorem not_normal (hp : 0 < k) (h : k < n) : ¬NormalSpace (Point D k n) :=
  fun _ ↦ not_pseudo (D := D) hp h PseudonormalSpace.of_normal

theorem not_realcompact (hp : 0 < k) (h : k < n) : ¬RealcompactSpace (Point D k n) :=
  (obstruction hp h).2.2

theorem not_countablyParacompact (hp : 0 < k) (h : k < n) :
    ¬CountablyParacompactSpace (Point D k n) := (obstruction hp h).2.1

end Point

end TopologyByExample.FiniteLevels
