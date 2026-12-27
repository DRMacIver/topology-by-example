/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphCycleJobs
public import Mathlib.Data.List.Pairwise

/-!
# Routes through the old maps and one new generator

A traversal records an input point of the new map and the
orientation of travel. A route is a finite list of traversals
joined by old maps.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

noncomputable section

/-- Two points are joined by an old map. -/
def Old (G : Set Skew) (x y : Plane) : Prop := ∃ g ∈ G, g x = y

/-- One application of the new generator, forwards or backwards. -/
structure Step where
  /-- True means forward. -/
  sign : Bool
  /-- The argument of the generator, irrespective of orientation. -/
  point : Plane

/-- Entry to a traversal. -/
def Step.start (d : Draft) (a : Step) := entry a.sign a.point (d.skew a.point)

/-- Exit from a traversal. -/
def Step.finish (d : Draft) (a : Step) := exit a.sign a.point (d.skew a.point)

/-- A route with its list of traversals of the new generator. -/
def Route (G : Set Skew) (d : Draft) (x : Plane) : List Step → Plane → Prop
  | [], y => Old G x y
  | a :: l, y => Old G x (a.start d) ∧ Route G d (a.finish d) l y

variable {G : Set Skew} {d : Draft} {x y z : Plane} {l m : List Step} {a : Step}

theorem Old.refl (hc : ClosedGroup G) (x : Plane) : Old G x x :=
  ⟨_, hc.refl, Skew.refl_apply _⟩

theorem Old.trans (h : Old G x y) (h' : Old G y z) (hc : ClosedGroup G) : Old G x z := by
  obtain ⟨g, hg, rfl⟩ := h
  obtain ⟨k, hk, rfl⟩ := h'
  exact ⟨_, hc.trans hg hk, Skew.trans_apply _ _ _⟩

namespace Route

theorem single (hc : ClosedGroup G) (a : Step) : Route G d (a.start d) [a] (a.finish d) := by
  rw [Route, Route]
  exact ⟨Old.refl hc _, Old.refl hc _⟩

theorem before (h : Route G d x l y) (hc : ClosedGroup G) (hz : Old G z x) :
    Route G d z l y := by
  cases l with
  | nil =>
    rw [Route] at h ⊢
    exact hz.trans h hc
  | cons a l =>
    rw [Route] at h ⊢
    exact ⟨hz.trans h.1 hc, h.2⟩

theorem append (h : Route G d x l y) (h' : Route G d y m z) (hc : ClosedGroup G) :
    Route G d x (l ++ m) z := by
  induction l generalizing x with
  | nil =>
    rw [Route] at h
    exact h'.before hc h
  | cons a l ih =>
    rw [Route] at h
    rw [List.cons_append, Route]
    exact ⟨h.1, ih h.2⟩

theorem split (h : Route G d x (l ++ a :: m) y) :
    Route G d x l (a.start d) ∧ Route G d (a.finish d) m y := by
  induction l generalizing x with
  | nil =>
    rw [List.nil_append, Route] at h
    rw [Route]
    exact h
  | cons b l ih =>
    rw [List.cons_append, Route] at h
    rw [Route]
    obtain ⟨h₁, h₂⟩ := ih h.2
    exact ⟨⟨h.1, h₁⟩, h₂⟩

end Route

end

end TopologyByExample.JonesGraph
