/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Sites
public import Mathlib.Data.ZMod.QuotientGroup

/-!
# Weights of the vertex orbits

Use the common denominator 110 for stabilizer orders one, two,
and fifty-five. Every weight other than that of the last marked
site is divisible by fifty-five.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open MulAction Subgroup

namespace TopologyByExample.TriangleGroups.Marked

open Signature TriangleGroups.Dual

attribute [local instance] act₀

/-- Orbits of vertices under the marked subgroup. -/
abbrev Sites := Orbits H (Vertex first)

theorem first_count : Nat.card (stabilizer H firstSite) = 2 := by
  have eq : stabilizer H firstSite = zpowers firstTurn := SetLike.ext (first_fixed ·)
  rw [eq, Nat.card_zpowers, firstTurn_order]

theorem last_count : Nat.card (stabilizer H lastSite) = 55 := by
  have eq : stabilizer H lastSite = zpowers lastTurn := SetLike.ext (last_fixed ·)
  rw [eq, Nat.card_zpowers, lastTurn_order]

theorem free_count (q : Sites) (h : q ≠ orbitOf H firstSite) (k : q ≠ orbitOf H lastSite) :
    Nat.card (stabilizer H q.out) = 1 := by
  have he : stabilizer H q.out = ⊥ := by
    apply eq_bot_iff.mpr
    intro x hx
    apply mem_bot.mpr
    by_contra hn
    rcases fixed_sites q.out x hn hx with e | e
    · exact h ((Quotient.out_eq _).symm.trans ((orbitOf_eq H _ _).mpr e))
    · exact k ((Quotient.out_eq _).symm.trans ((orbitOf_eq H _ _).mpr e))
  rw [he, Subgroup.card_bot]

theorem site_count (v : Vertex first) :
    Nat.card (stabilizer H (orbitOf H v).out) = Nat.card (stabilizer H v) := by
  obtain ⟨g, hg⟩ := (orbitOf_eq H _ v).mp (Quotient.out_eq _)
  exact (Nat.card_congr (stabilizerEquivStabilizer hg.symm).toEquiv).symm

open Classical in
/-- The multiple of fifty-five in the vertex weight. -/
def multiple (q : Sites) : ℤ :=
  if q = orbitOf H lastSite then 0 else if q = orbitOf H firstSite then 1 else 2

open Classical in
/-- The vertex weight with denominator 110. -/
def vertexWeight (q : Sites) : ℤ := (if q = orbitOf H lastSite then 2 else 0) + 55 * multiple q

theorem weight_count (q : Sites) :
    (Nat.card (stabilizer H q.out) : ℤ) * vertexWeight q = 110 := by
  classical
  by_cases h : q = orbitOf H lastSite
  · subst q
    rw [site_count, last_count]
    simp [vertexWeight, multiple]
  by_cases k : q = orbitOf H firstSite
  · subst q
    rw [site_count, first_count]
    simp [vertexWeight, multiple, h]
  rw [free_count q k h]
  simp [vertexWeight, multiple, h, k]

end TopologyByExample.TriangleGroups.Marked
