/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IteratedBing

/-!
# Size of the iterated Bing space

Already the second iteration contains more than two to the continuum many points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.IteratedBing

private theorem level_bound (n : ℕ) : 2 ^ #(Level n) ≤ #(Level (n+1)) := by
  let f (A : Set (Level n)) : Finset (Coord n) := {(0, A)}
  have hi : Function.Injective f := by
    intro A B he
    exact congrArg Prod.snd (Finset.singleton_injective he)
  rw [← mk_set]
  exact mk_le_of_injective hi

/-- The cardinality exceeds two to the continuum. -/
theorem not_cardinality_at_most : ¬ #Space ≤ 2 ^ 𝔠 := by
  have h₁ : 2 ^ 𝔠 ≤ #(Level 1) := by
    rw [← mk_real]
    exact level_bound 0
  have hi : Function.Injective (fun x : Level 2 ↦ (⟨2, x⟩ : Space)) := by
    intro x y h
    cases h
    rfl
  exact (h₁.trans_lt ((cantor _).trans_le ((level_bound 1).trans
    (mk_le_of_injective hi)))).not_ge

end TopologyByExample.IteratedBing
