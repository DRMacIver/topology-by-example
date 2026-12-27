/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsControl
public import Mathlib.Data.Finset.Card
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Consistent binary choices from proper subsets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Binary

/-- At a zero only false is allowed. At one only true is allowed. -/
def Compatible (v : ℝ) (b : Bool) := v ≠ if b then 0 else 1

theorem available (v : ℝ) : ∃ b, Compatible v b := by
  by_cases hv : v = 0
  · exact ⟨false, by simp [Compatible, hv]⟩
  exact ⟨true, hv⟩

variable {D : Type} [DecidableEq D] {n : ℕ} {g : Finset D → Bool}

/-- The earlier choices below y depend only on intersection with x. -/
def Determines (n : ℕ) (g : Finset D → Bool) (x y : Finset D) :=
  x.card ≤ n ∧ x ⊆ y ∧ ∀ z : Finset D, z ⊆ y → z.card ≤ n → g z = g (z ∩ x)

/-- If two subsets determine the earlier choices, they give the same answer. -/
theorem agree {x y z : Finset D} (hx : Determines n g x z) (hy : Determines n g y z) :
    g x = g y := by
  rw [hy.2.2 x hx.2.1 hx.1, hx.2.2 y hy.2.1 hy.1, Finset.inter_comm]

/-- Respect all compatible choices forced by the preceding levels. -/
theorem choose (n : ℕ) (f : Finset D → ℝ) (g : Finset D → Bool) :
    ∃ h : Finset D → Bool, (∀ y, Compatible (f y) (h y)) ∧
      ∀ x y, Determines n g x y → Compatible (f y) (g x) → h y = g x := by
  classical
  have aux (y : Finset D) : ∃ b, Compatible (f y) b ∧
      ∀ x, Determines n g x y → Compatible (f y) (g x) → b = g x := by
    by_cases hp : ∃ x, Determines n g x y ∧ Compatible (f y) (g x)
    · obtain ⟨x, hx, hc⟩ := hp
      exact ⟨g x, hc, fun _ hz _ ↦ agree hx hz⟩
    obtain ⟨b, hb⟩ := available (f y)
    exact ⟨b, hb, fun x hx hc ↦ (hp ⟨x, hx, hc⟩).elim⟩
  choose h hh he using aux
  exact ⟨h, hh, fun x y ↦ he y x⟩

end Binary

end TopologyByExample.FiniteLevels
