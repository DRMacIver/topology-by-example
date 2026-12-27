/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Finite conditions for thinning a transversal

Extend a finite set of points while committing to avoid finitely
many prescribed sets at each step.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Thinning

open Set SetTheory

variable {X I : Type}

/-- Finite selected points and a finite list of sets to avoid from now on. -/
structure Condition (C : I → Set X) where
  /-- Points already selected. -/
  points : Finset X
  /-- Sets forbidden for additional points. -/
  avoid : Finset I

namespace Condition

variable {C : I → Set X}

instance : Nonempty (Condition C) := ⟨⟨∅, ∅⟩⟩

/-- The forbidden points determined by a condition. -/
def banned (p : Condition C) : Set X := ⋃ i ∈ p.avoid, C i

theorem banned_countable (h : ∀ i, (C i).Countable) (p : Condition C) :
    p.banned.Countable :=
  p.avoid.finite_toSet.countable.biUnion fun i _ ↦ h i

instance : Preorder (Condition C) where
  le p q := p.points ⊆ q.points ∧ p.avoid ⊆ q.avoid ∧
    ∀ x ∈ q.points, x ∈ p.banned → x ∈ p.points
  le_refl _ := ⟨Finset.Subset.refl _, Finset.Subset.refl _, fun _ hx _ ↦ hx⟩
  le_trans p q r hpq hqr := by
    refine ⟨hpq.1.trans hqr.1, hpq.2.1.trans hqr.2.1, fun x hx hb ↦ ?_⟩
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp hb
    exact hpq.2.2 x (hqr.2.2 x hx (mem_iUnion₂.mpr ⟨i, hpq.2.1 hi, hm⟩)) hb

theorem compatible {p q : Condition C}
    (h : ∀ x ∈ q.points, x ∈ p.banned → x ∈ p.points)
    (g : ∀ x ∈ p.points, x ∈ q.banned → x ∈ q.points) :
    Compatible p q := by
  classical
  refine ⟨⟨p.points ∪ q.points, p.avoid ∪ q.avoid⟩,
    ⟨Finset.subset_union_left, Finset.subset_union_left, ?_⟩,
    Finset.subset_union_right, Finset.subset_union_right, ?_⟩
  · intro x hx hb
    exact (Finset.mem_union.mp hx).elim id fun hx' ↦ h x hx' hb
  intro x hx hb
  exact (Finset.mem_union.mp hx).elim (fun hx' ↦ g x hx' hb) id

theorem add_point (p : Condition C) {x : X} (hx : x ∉ p.banned) :
    ∃ q ≥ p, x ∈ q.points := by
  classical
  refine ⟨⟨insert x p.points, p.avoid⟩,
    ⟨Finset.subset_insert _ _, Finset.Subset.refl _, ?_⟩, Finset.mem_insert_self _ _⟩
  intro y hy hb
  exact (Finset.mem_insert.mp hy).resolve_left (fun he ↦ hx (he ▸ hb))

theorem add_set (p : Condition C) (i : I) : ∃ q ≥ p, i ∈ q.avoid := by
  classical
  exact ⟨⟨p.points, insert i p.avoid⟩, ⟨Finset.Subset.refl _, Finset.subset_insert _ _,
    fun _ hx _ ↦ hx⟩, Finset.mem_insert_self _ _⟩

end Condition

end TopologyByExample.TransversalFans.Thinning
