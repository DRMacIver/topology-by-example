/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Spaces.TinyBundle002

/-!
# Two dense subsets of the Kannan–Rajagopalan–Hart space

Every nonempty open set meets a node and one of its immediate children.
The parity of depth gives two disjoint dense sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.Kannan

open Space

private theorem child {U : Set Space} (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ (i : ℤ) (x : Node) (d : D), pt i x ∈ U ∧ pt i (d :: x) ∈ U := by
  have he : ∃ (i : ℤ) (x : Node), pt i x ∈ U := by
    obtain ⟨y, hy⟩ := hn
    cases y with
    | bot =>
      obtain ⟨i, hi⟩ := (hu.lower hy).exists
      exact ⟨i, [], hi []⟩
    | top =>
      obtain ⟨i, hi⟩ := (hu.upper hy).exists
      exact ⟨i, [], hi []⟩
    | pt i x => exact ⟨i, x, hy⟩
  obtain ⟨i, x, hx⟩ := he
  obtain ⟨d, hd⟩ := (hu.tree i x hx).exists
  exact ⟨i, x, d, hx, hd⟩

/-- Even and odd depths witness resolvability. -/
theorem resolvable : ResolvableSpace Space := by
  let A (k : ℕ) := {y | ∃ (i : ℤ) (x : Node), y = pt i x ∧ x.length % 2 = k}
  have hd (k : ℕ) (hk : k < 2) : Dense (A k) := by
    refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
    obtain ⟨i, x, d, hx, hd⟩ := child hu hn
    by_cases he : x.length % 2 = k
    · exact ⟨_, hx, i, x, rfl, he⟩
    exact ⟨_, hd, i, d :: x, rfl, by rw [List.length_cons]; omega⟩
  refine ⟨_, _, hd 0 (by decide), hd 1 (by decide), disjoint_left.mpr ?_⟩
  rintro _ ⟨i, x, rfl, hx⟩ ⟨j, y, he, hy⟩
  obtain rfl := (pt.inj he).2
  omega

end TopologyByExample.Kannan
