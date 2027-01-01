/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Optimal
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Testing rules on every displayed triple

The three kinds of selection considered here can be read off from
the triples at a point. This includes arbitrary timing rules on
cofinite and infinite intersections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Triple

open Choice Timing

variable {X : Type*} [TopologicalSpace X] {x : X}
  {P : Set ℕ → Prop} {B H T : Set (Set ℕ)}

/-- Tail timing is equivalent to requiring the tail test on every triple. -/
theorem tails_iff :
    StaticTails x P ↔ ∀ B H T, Displays x B H T → TailTest B H P := by
  refine ⟨fun h _ _ _ hd ↦ hd.tails h, fun h ↦ ?_⟩
  by_cases he : ∃ E, P E ∧ E.Finite
  · obtain ⟨E, hp, hf⟩ := he
    exact tails_finite hp hf
  refine staticTails_iff_subunions.mpr fun s hs hd ↦ ?_
  exact ((h _ _ _ ⟨s, hs, hd, rfl, rfl, rfl⟩).resolve_left he).2

/-- Testing the empty requests and the identity labelling suffices
once we can use every triple at the point. -/
theorem infinite_iff :
    InfiniteHits x P ↔ ∀ B H T, Displays x B H T → Mixed H T P := by
  refine ⟨fun h _ _ _ hd ↦ hd.mixed h, fun h s hs ↦ ?_⟩
  obtain ⟨t, ht, hd, he⟩ := hs.split
  obtain ⟨M, ⟨A, ha, hm⟩, L, -, E, hp, hw⟩ :=
    h _ _ _ ⟨t, ht, hd, rfl, rfl, rfl⟩ id (fun _ ↦ ∅) fun _ ↦ rowIdeal.finite ht finite_empty
  refine ⟨E, ⟨A, ha, fun i hi ↦ ?_⟩, hp⟩
  have hi' : i ∈ M := ((hw i hi).resolve_right fun hn ↦ hn (finite_empty.inter_of_left _)).2
  exact (show (t i ∩ A).Infinite from hm i hi').mono (inter_subset_inter (he i) Subset.rfl)

/-- The compatibility requirements on all triples characterize a local
α-property. -/
theorem selects_iff (k : Kind) :
    Selects k x ↔ ∀ B H T, Displays x B H T → Supports B H T k := by
  refine ⟨fun h _ _ _ hd ↦ hd.supports h, fun h ↦ ?_⟩
  cases k with
  | one => exact one_iff_full.mpr fun s hs hd ↦ h _ _ _ ⟨s, hs, hd, rfl, rfl, rfl⟩
  | half =>
    exact staticTails_infinite.mp (tails_iff.mpr fun _ _ _ hd ↦ .inr (h _ _ _ hd))
  | two => exact two_iff_full.mpr fun s hs hd ↦ h _ _ _ ⟨s, hs, hd, rfl, rfl, rfl⟩
  | three =>
    exact three_iff_tall.mpr fun s hs hd ↦ (h _ _ _ ⟨s, hs, hd, rfl, rfl, rfl⟩).1
  | four => exact four_iff_tall.mpr fun s hs hd ↦ h _ _ _ ⟨s, hs, hd, rfl, rfl, rfl⟩

/-- Selections on which the three ideal tests are exact. -/
inductive Rule
  /-- Any of the five α-properties. -/
  | alpha (k : Kind)
  /-- A cofinite-capture timing rule. -/
  | tails (P : Set ℕ → Prop)
  /-- An infinite-intersection timing rule. -/
  | infinite (P : Set ℕ → Prop)

/-- The local property expressed by a rule. -/
def Rule.Holds (r : Rule) (x : X) : Prop :=
  match r with
  | .alpha k => Selects k x
  | .tails P => StaticTails x P
  | .infinite P => InfiniteHits x P

/-- The corresponding purely combinatorial requirement. -/
def Rule.Test (r : Rule) (B H T : Set (Set ℕ)) : Prop :=
  match r with
  | .alpha k => Supports B H T k
  | .tails P => TailTest B H P
  | .infinite P => Mixed H T P

/-- A point satisfies a rule precisely when every triple at it passes the test. -/
theorem Rule.holds_iff (r : Rule) :
    r.Holds x ↔ ∀ B H T, Displays x B H T → r.Test B H T := by
  cases r with
  | alpha k => exact Triple.selects_iff k
  | tails _ => exact Triple.tails_iff
  | infinite _ => exact Triple.infinite_iff

/-- One triple suffices in an optimal realization. -/
theorem Optimal.holds_iff (h : Optimal x B H T) (r : Rule) :
    r.Holds x ↔ r.Test B H T := by
  cases r with
  | alpha k => exact h.selects_iff k
  | tails _ => exact h.tails_iff
  | infinite _ => exact h.infinite_iff

end TopologyByExample.Alpha.Triple
