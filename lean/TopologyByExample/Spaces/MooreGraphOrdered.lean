/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphCrossings

/-!
# Graphs with a common level at each end

A natural number on each increasing pair gives one edge whose two
endpoint levels agree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs

open Set Cardinal

variable {V : Type} [LinearOrder V] (L : V → V → ℕ)

/-- One edge for each increasing pair, with the same level at both ends. -/
def ordered : Data V where
  pairs x y := {p | x < y ∧ p = (L x y, L x y)}
  finite x y := (finite_singleton _).subset fun _ h ↦ h.2
  no_loops x := by simp

theorem ordered_edge (e : (ordered L).Edge) :
    e.left < e.right ∧ e.l = L e.left e.right ∧ e.r = L e.left e.right :=
  ⟨e.ok.1, Prod.mk.inj e.ok.2⟩

/-- Large values on increasing pairs force crossings at every level. -/
theorem ordered_crossings {κ : Cardinal.{0}}
    (h : ∀ S T : Set V, κ < #S → κ < #T → ∀ n, ∃ x ∈ S, ∃ y ∈ T, x < y ∧ n ≤ L x y) :
    (ordered L).Crossings κ := by
  intro S T hs ht n
  obtain ⟨x, hx, y, hy, he, hn⟩ := h _ _ hs ht n
  exact ⟨⟨x, y, L x y, L x y, he, rfl⟩, hx, hy, hn, hn⟩

end TopologyByExample.MooreGraphs
