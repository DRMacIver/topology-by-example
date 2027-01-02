/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Subunions
public import TopologyByExample.Theorems.AlphaTriple.Mixed
public import TopologyByExample.Theorems.AlphaTiming.Cube
public import TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection

/-!
# The strongest selection properties compatible with a triple

A successful infinite-intersection or tail rule forces a test on the
three ideals of every disjoint array. In particular each of the five
α-properties imposes its own restrictions. These are necessary without
any additional set-theoretic assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal

namespace TopologyByExample.Alpha.Triple

open Choice Timing

variable {X : Type*} [TopologicalSpace X] {x : X} {P : Set ℕ → Prop}
  {B H T : Set (Set ℕ)}

/-- If every successful set is infinite, a tail rule implies α₁.₅
and thus full infinite-intersection ideals. -/
def TailTest (B H : Set (Set ℕ)) (P : Set ℕ → Prop) : Prop :=
  (∃ E, P E ∧ E.Finite) ∨ (H = univ ∧ Subunions B P)

/-- The five restrictions on a prescribed triple. -/
def Supports (B H T : Set (Set ℕ)) : Kind → Prop
  | .one => B = univ
  | .half => H = univ ∧ Subunions B Set.Infinite
  | .two => H = univ
  | .three => Tall H ∧ MeetsInfinitely T
  | .four => Tall T

/-- The ordinary α₃ rule is infinite intersection on an infinite
set of indices. -/
theorem infiniteHits_infinite :
    InfiniteHits x Set.Infinite ↔ Selects .three x :=
  (static_fubini law_fin).symm.trans static_one

/-- Tail selection on the space forces the test on every triple. -/
theorem Displays.tails (hd : Displays x B H T) (h : StaticTails x P) : TailTest B H P := by
  obtain ⟨s, hs, he, rfl, rfl, -⟩ := hd
  by_cases hp : ∃ E, P E ∧ E.Finite
  · exact .inl hp
  have h₁ : Selects .half x := by
    apply staticTails_infinite.mp
    intro a ha
    obtain ⟨E, he, ht⟩ := h a ha
    exact ⟨E, fun hf ↦ hp ⟨E, he, hf⟩, ht⟩
  exact .inr ⟨two_iff_full.mp (h₁.weaken (by decide)) s hs he, subunions h hs he⟩

/-- Infinite-intersection selection on the space forces the mixed
test on every triple. -/
theorem Displays.mixed (hd : Displays x B H T) (h : InfiniteHits x P) : Mixed H T P := by
  obtain ⟨s, hs, he, -, rfl, rfl⟩ := hd
  exact Triple.mixed h hs he

/-- Necessary conditions for displaying the triple in an α-space. -/
theorem Displays.supports (hd : Displays x B H T) {k : Kind} (hk : Selects k x) :
    Supports B H T k := by
  cases k with
  | one =>
    obtain ⟨s, hs, he, rfl, -, -⟩ := hd
    exact one_iff_full.mp hk _ hs he
  | half =>
    rcases hd.tails (staticTails_infinite.mpr hk) with ⟨E, hi, hf⟩ | h
    · exact (hi hf).elim
    exact h
  | two =>
    obtain ⟨s, hs, he, -, rfl, -⟩ := hd
    exact two_iff_full.mp hk _ hs he
  | three =>
    exact (mixed_infinite hd.nested.infinite hd.nested.hit).mp
      (hd.mixed (infiniteHits_infinite.mpr hk))
  | four =>
    obtain ⟨s, hs, he, -, -, rfl⟩ := hd
    exact four_iff_tall.mp hk _ hs he

/-- Simultaneously attain the sharp bounds for α₄ and for all rules on
cofinite or infinite intersections. -/
structure Optimal {Y : Type*} [TopologicalSpace Y] (y : Y) (B H T : Set (Set ℕ)) : Prop where
  /-- The given ideals occur on one disjoint array. -/
  displays : Displays y B H T
  /-- Tallness suffices for α₄. -/
  four : Tall T → Selects .four y
  /-- All the tail rules allowed by the triple hold. -/
  tails : ∀ P, TailTest B H P → StaticTails y P
  /-- All the infinite-intersection rules allowed by the triple hold. -/
  infinite : ∀ P, Mixed H T P → InfiniteHits y P

end TopologyByExample.Alpha.Triple
