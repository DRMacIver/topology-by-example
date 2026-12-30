/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Cylinders
import Mathlib.Logic.Equiv.List

/-!
# A countable family of marks with uncountable closure

Each node has two children and one mark, with colour
determined by the level. If the closure of the marks were
countable, following an appropriate branch would omit
successively every point on the list.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Colours.Node

variable {C : Colours} (p : C.Node)

/-- The mark reached from a node of level `m` along a finite binary word. -/
def read (p : C.Node) (m : ℕ) : List Bool → Bits
  | [] => p.mark m
  | b :: w => (p.child b).read (m + 1) w

/-- All marks at a node of level `m` and at its descendants. -/
def marks (m : ℕ) := range (p.read m)

theorem marked (m : ℕ) : p.mark m ∈ p.marks m := ⟨[], rfl⟩

theorem descend (m : ℕ) (b : Bool) :
    (p.child b).marks (m + 1) ⊆ p.marks m := by
  rintro _ ⟨w, rfl⟩
  exact ⟨b :: w, rfl⟩

theorem subdivision (m : ℕ) :
    p.marks m = {p.mark m} ∪
      ((p.child false).marks (m + 1) ∪ (p.child true).marks (m + 1)) := by
  ext x
  constructor
  · rintro ⟨(_ | ⟨b, w⟩), rfl⟩
    · exact Or.inl rfl
    cases b
    · exact Or.inr (Or.inl ⟨w, rfl⟩)
    exact Or.inr (Or.inr ⟨w, rfl⟩)
  rintro (rfl | h | h)
  · exact p.marked m
  · exact p.descend m false h
  exact p.descend m true h

theorem bound (m : ℕ) : p.marks m ⊆ p.body := by
  rintro _ ⟨w, rfl⟩
  induction w generalizing p m with
  | nil => exact p.part true (p.reserved m)
  | cons b w ih => exact p.inside b (ih (p.child b) (m + 1))

theorem bounded (m : ℕ) : closure (p.marks m) ⊆ p.body :=
  closure_minimal (p.bound m) p.closed

theorem avoid (x : Bits) : ∃ b, x ∉ (p.child b).body := by
  by_cases h : x ∈ (p.child false).body
  · exact ⟨true, disjoint_left.mp p.disjoint h⟩
  exact ⟨false, h⟩

theorem uncountable : ¬ (closure (p.marks 0)).Countable := by
  intro hc
  obtain ⟨e, he⟩ := hc.exists_eq_range ⟨_, subset_closure (p.marked 0)⟩
  let a : ℕ → C.Node := Nat.rec p fun n q ↦ q.child (q.avoid (e n)).choose
  let T (n : ℕ) := closure ((a n).marks n)
  have ht (n : ℕ) : T (n + 1) ⊆ T n :=
    closure_mono ((a n).descend n ((a n).avoid (e n)).choose)
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed T ht
    (fun n ↦ ⟨_, subset_closure ((a n).marked n)⟩) isClosed_closure.isCompact
    (fun _ ↦ isClosed_closure)
  obtain ⟨n, rfl⟩ :=
    (show x ∈ range e from he ▸ (show x ∈ closure (p.marks 0) from mem_iInter.mp hx 0))
  exact ((a n).avoid (e n)).choose_spec
    ((a (n + 1)).bounded (n + 1) (mem_iInter.mp hx (n + 1)))

end Colours.Node

end TopologyByExample.BoundaryGerms
