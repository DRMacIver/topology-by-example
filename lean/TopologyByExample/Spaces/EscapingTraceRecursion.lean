/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceInitial
public import Mathlib.Order.WellFounded

/-!
# Simultaneous recursion on the coordinates

Assigning each trace first leaves all the old requirements intact
when a further subset of the integers is met.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Function

variable {X I : Type} [Nonempty X] [LinearOrder I] (B : I → Set X) (S : I → Set ℕ)

/-- A filler for unused indices of the recursion. -/
def blank : Entry X :=
  ⟨∅, ∅, pure (Classical.arbitrary X)⟩

/-- Choose an entry extending the current assignment when possible. -/
def nextEntry (i : I) (u : I → Entry X) : Entry X := by
  classical
  exact if h : ∃ a : Entry X, Full B S (update u i a) (insert i (Iio i)) then
    h.choose else blank

/-- The previous assignment, given arbitrary values from i onward. -/
def prior (i : I) (f : ∀ j : I, j < i → Entry X) (j : I) : Entry X :=
  if h : j < i then f j h else blank

variable [WellFoundedLT I]

/-- The traces, almost disjoint sets and their associated ultrafilters. -/
def assigned : I → Entry X :=
  wellFounded_lt.fix fun i f ↦ nextEntry B S i (prior i f)

theorem assigned_full (hc : ∀ i : I, (Iio i).Countable) : Full B S (assigned B S) univ := by
  refine full_initial (fun _ _ ↦ subset_univ _) fun i hi ↦ ?_
  clear hi
  have hw : WellFounded ((· < ·) : I → I → Prop) := wellFounded_lt
  induction i using hw.induction with
  | h i ih =>
    let u := prior i (fun j _ ↦ assigned B S j)
    have he : EqOn (assigned B S) u (Iio i) := by
      intro j hj
      simp only [u, prior, dite_eq_left (mem_Iio.mp hj)]
    have hp : Full B S u (Iio i) :=
      (full_initial (fun _ hj ↦ Iic_subset_Iio.mpr (mem_Iio.mp hj))
        (fun j hj ↦ ih j (mem_Iio.mp hj))).congr he
    have hs := hp.add (hc i) (show i ∉ Iio i from lt_irrefl _)
    have hn : assigned B S i = nextEntry B S i u := by
      unfold assigned
      rw [WellFounded.fix_eq]
      rfl
    unfold nextEntry at hn
    rw [dite_eq_left hs] at hn
    rw [← insert_Iio]
    apply hs.choose_spec.congr
    intro j hj
    rcases hj with rfl | hj
    · rw [update_self]
      exact hn.symm
    rw [update_of_ne (ne_of_lt (mem_Iio.mp hj))]
    exact (he hj).symm

end TopologyByExample.EscapingTraces
