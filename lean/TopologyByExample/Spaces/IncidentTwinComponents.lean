/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinBasic

/-!
# Numbering components of a locally countable graph

Countably many steps from a vertex in a graph of countable
degree cover only countably many vertices. Number each of these
components independently, so each vertex has only finitely many
neighbours with a smaller number.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins

open Set

variable {X : Type*} (r : X → X → Prop)

/-- The vertices at the ends of walks of length n. -/
def layer (x : X) : ℕ → Set X
  | 0 => {x}
  | n + 1 => ⋃ y ∈ layer x n, {z | r y z}

/-- The vertices reachable by a finite walk. -/
def component (x : X) := ⋃ n, layer r x n

theorem mem_component (x : X) : x ∈ component r x :=
  mem_iUnion.mpr ⟨0, mem_singleton _⟩

theorem countable_component (hc : ∀ x, {y | r x y}.Countable) (x : X) :
    (component r x).Countable := by
  apply countable_iUnion
  intro n
  induction n with
  | zero => exact countable_singleton _
  | succ n ih => exact ih.biUnion fun y _ ↦ hc y

theorem component_sub {x y : X} (h : r x y) : component r y ⊆ component r x := by
  have hl (n : ℕ) : layer r y n ⊆ layer r x (n + 1) := by
    induction n with
    | zero =>
      exact singleton_subset_iff.mpr (mem_iUnion₂.mpr ⟨x, mem_singleton x, h⟩)
    | succ n ih => exact iUnion₂_mono' fun z hz ↦ ⟨z, ih hz, Subset.rfl⟩
  refine iUnion_subset fun n ↦ (hl n).trans (subset_iUnion _ (n + 1))

/-- A choice of natural numbers injective within every component. -/
theorem component_numbering (hs : ∀ x y, r x y → r y x)
    (hc : ∀ x, {y | r x y}.Countable) :
    ∃ j : X → ℕ, ∀ x y z, r x y → r x z → j y = j z → y = z := by
  let C := {s : Set X // s.Countable}
  have en (s : C) : ∃ e : s.val → ℕ, Function.Injective e := by
    have := s.property.to_subtype
    exact Countable.exists_injective_nat _
  choose e he using en
  let A : X → C := fun x ↦ ⟨component r x, countable_component r hc x⟩
  refine ⟨fun x ↦ e (A x) ⟨x, mem_component _ _⟩, fun x y z hxy hxz h ↦ ?_⟩
  have eq (x y : X) (h : r x y) : A x = A y :=
    Subtype.ext (Subset.antisymm (component_sub r (hs x y h)) (component_sub r h))
  have e' : A y = A z := (eq x y hxy).symm.trans (eq x z hxz)
  have aux (s t : C) (a : s.val) (b : t.val) (hst : s = t) (h : e s a = e t b) :
      a.val = b.val := by
    subst t
    exact congrArg Subtype.val (he s h)
  exact aux _ _ _ _ e' h

end TopologyByExample.IncidentTwins
