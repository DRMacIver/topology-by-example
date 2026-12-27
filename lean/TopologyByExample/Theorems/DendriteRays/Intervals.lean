/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteRays.Arms
public import TopologyByExample.Theorems.DendriteCombs.Windows

/-!
# Placing a family of coded intervals along a spine

A family of disjoint open intervals, each containing two branch
points, accommodates a row of arbitrarily prescribed bits. Use the
rational spine in each interval, ordered lexicographically.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteCombs

namespace TopologyByExample.DendriteRays

variable {X : Type} [TopologicalSpace X] [DendriteC2.Tree X]
  {r z p q a b x y : X}

/-- Two distinct branching sites strictly inside a rooted interval. -/
def TwoSites (r a b : X) : Prop :=
  ∃ p q, Strict r a p ∧ Strict r p q ∧ Strict r q b ∧
    p ∈ branches X ∧ q ∈ branches X

/-- A family of separated intervals in a fixed open segment, each
having two successive sites available for the code. -/
structure Intervals (W : Type) [LinearOrder W] (r a b : X) where
  /-- Left endpoints. -/
  left : W → X
  /-- Right endpoints. -/
  right : W → X
  /-- Lower bound of the family. -/
  lo : ∀ i, Under r a (left i)
  /-- Upper bound of the family. -/
  hi : ∀ i, Under r (right i) b
  /-- The interiors are ordered and mutually disjoint. -/
  ordered : ∀ i j, i < j → Under r (right i) (left j)
  /-- There are sufficient branch points. -/
  sites : ∀ i, TwoSites r (left i) (right i)

namespace Intervals

variable {W : Type} [LinearOrder W]

/-- Any prescribed row of bits can be placed in the given intervals. -/
theorem layout (A : Intervals W r a b) (hz : Under r b z) (c : W → Prop) :
    ∃ P : Layout r z (code c), P.Inside a b := by
  have h (i : W) : ∃ Q : Layout r z (center (arms (c i))), Q.Inside (A.left i) (A.right i) := by
    obtain ⟨p, q, hp, h, hq, hb, hb'⟩ := A.sites i
    exact bit_layout _ hp h hq ((A.hi i).trans hz) hb hb'
  choose Q hQ using h
  have hbefore {i j : W} (he : i < j) (x y : ℚ) :
      Layout.Before (Q i) (Q j) x y := by
    have hm := (A.ordered i j he).trans_lt (hQ j y).1
    exact ⟨(hQ i x).2.1.trans hm, fun t ht ↦ (hQ i x).2.2 t (hm.le.trans ht)⟩
  let s (i : W ×ₗ ℚ) := (Q (ofLex i).1).site (ofLex i).2
  let p (i : W ×ₗ ℚ) := (Q (ofLex i).1).point (ofLex i).2
  have he (i j : W ×ₗ ℚ) (hij : i < j) :
      Strict r (s i) (s j) ∧ ∀ t, ¬ Under r (s j) (p i t) := by
    obtain ⟨⟨k, x⟩, rfl⟩ := toLex.surjective i
    obtain ⟨⟨m, y⟩, rfl⟩ := toLex.surjective j
    change toLex (k, x) < toLex (m, y) at hij
    rcases Prod.Lex.toLex_lt_toLex.mp hij with hh | ⟨hh, hl⟩
    · exact hbefore (i := k) (j := m) hh x y
    change k = m at hh
    subst m
    exact (Q k).before hl
  let P : Layout r z (code c) :=
    ⟨s, fun i j h ↦ (he i j h).1, fun i ↦ (Q (ofLex i).1).path _, p,
      fun i ↦ (Q (ofLex i).1).placed _, fun i ↦ (Q (ofLex i).1).outside _,
      fun i ↦ (Q (ofLex i).1).lower _, fun i j h ↦ (he i j h).2⟩
  refine ⟨P, fun i ↦ ?_⟩
  have hm := hQ (ofLex i).1 (ofLex i).2
  exact ⟨(A.lo _).trans_lt hm.1, hm.2.1.trans_le (A.hi _),
    fun t ht ↦ hm.2.2 t ((A.hi _).trans ht)⟩

end Intervals

end TopologyByExample.DendriteRays
