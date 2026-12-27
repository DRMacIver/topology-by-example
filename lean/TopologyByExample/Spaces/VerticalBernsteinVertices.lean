/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinTests
public import TopologyByExample.Spaces.VerticalBernsteinAccept

/-!
# Keeping the next vertex free

Avoid the finite old table. A backtrack across an immediate reversal additionally requires
a fixed point test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

variable {G : Subgroup Motion}

/-- Freedom of the first step of the given list. -/
def Available (T : Table) (x : V) : Steps G → Prop
  | [] => True
  | (b, _) :: _ => x ∉ used T b

theorem available {g : Motion} (r : Region) (T : Table) (w : Steps G) :
    ∀ᶠ p in r.generic, Available T (g p) w := by
  cases w with
  | nil => exact Eventually.of_forall fun _ ↦ trivial
  | cons l w =>
    obtain ⟨b, _⟩ := l
    have h := (used T b).countable_toSet.preimage g.injective
    exact Region.fresh _ h

open Classical in
theorem next_free {b : Bool} {g : G} {w : Steps G} (hc : Compatible b g w)
    (r : Region) (T : Table) (x : V) :
    ∀ᶠ y in r.generic, (g.val ≠ 1 → g.val y ≠ y) →
      Available (insert (edge b x y) T) (g.val y) w := by
  cases w with
  | nil => exact Eventually.of_forall fun _ _ ↦ trivial
  | cons l w =>
    obtain ⟨c, a⟩ := l
    have h := ((used T c).countable_toSet.insert x).preimage g.val.injective
    apply (Region.fresh r h).mono
    intro y hy he
    have h' := not_or.mp (show ¬ (g.val y = x ∨ g.val y ∈ used T c) from hy)
    intro hm
    rcases used_insert.mp hm with hz | hz
    · by_cases hbc : b = c
      · exact h'.1 (by simpa [hbc] using hz)
      · have hh : g.val ≠ 1 := (show b = c ∨ g.val ≠ 1 from hc).resolve_left hbc
        exact he hh (by simpa [hbc] using hz)
    · exact h'.2 hz

end TopologyByExample.VerticalBernstein
