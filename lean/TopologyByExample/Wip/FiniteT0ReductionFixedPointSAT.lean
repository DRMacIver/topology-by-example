/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.FiniteT0.MapSearchOrder

/-!
# The constraint system for fixed-point-free maps

A Boolean assignment represents a fixed-point-free monotone map when it picks one
incomparable image per point and respects every cover relation. These are the constraints
sent to the reducer's SAT solver, before auxiliary variables are introduced for cardinality
clauses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

/-- Exactly one image per point, only incomparable images, and order preservation along covers. -/
def FixedPointFreeAssignment {α : Type*} [PartialOrder α] (assigned : α → α → Bool) : Prop :=
  (∀ x, ∃! y, assigned x y = true) ∧
  (∀ x y, assigned x y = true → ¬x ≤ y ∧ ¬y ≤ x) ∧
  (∀ x x', x ⋖ x' → ∀ y, assigned x y = true → ∃ y', y ≤ y' ∧ assigned x' y' = true)

/-- The reverse cover support clauses are consequences of the original constraints. -/
theorem FixedPointFreeAssignment.cover_support_reverse {α : Type*} [PartialOrder α]
    {assigned : α → α → Bool} (h : FixedPointFreeAssignment assigned)
    {x x' : α} (hx : x ⋖ x') {z : α} (hz : assigned x' z = true) :
    ∃ y, y ≤ z ∧ assigned x y = true := by
  obtain ⟨y, hy, _⟩ := h.1 x
  obtain ⟨z', hz', hassigned⟩ := h.2.2 x x' hx y hy
  obtain ⟨v, _, hv⟩ := h.1 x'
  have he : z' = z := (hv z' hassigned).trans (hv z hz).symm
  exact ⟨y, he ▸ hz', hy⟩

/-- The reducer's constraints are satisfiable exactly when the poset fails the fixed-point
property. -/
theorem exists_fixedPointFreeAssignment_iff {α : Type*} [PartialOrder α] [Finite α]
    [LocallyFiniteOrder α] :
    (∃ assigned : α → α → Bool, FixedPointFreeAssignment assigned) ↔
      ¬ OrderFixedPointProperty α := by
  classical
  constructor
  · rintro ⟨assigned, htotal, hinc, hcovers⟩ hproperty
    choose f hf using htotal
    have hmono : Monotone f := (monotone_iff_forall_covBy f).mpr fun x x' hx ↦ by
      obtain ⟨y', hy', hchosen⟩ := hcovers x x' hx (f x) (hf x).1
      rwa [(hf x').2 y' hchosen] at hy'
    obtain ⟨x, hx⟩ := hproperty f hmono
    exact (hinc x (f x) (hf x).1).1 hx.ge
  · intro h
    unfold OrderFixedPointProperty at h
    push Not at h
    obtain ⟨f, hmono, hfree⟩ := h
    refine ⟨(fun x y ↦ decide (y = f x)), ?_, ?_, ?_⟩
    · intro x
      exact ⟨f x, by simp, fun y hy ↦ of_decide_eq_true hy⟩
    · intro x y hy
      have hxy : y = f x := of_decide_eq_true hy
      subst y
      constructor
      · intro hel
        obtain ⟨b, hb⟩ := MapSearch.Problem.exists_fixed_of_le_apply hmono hel
        exact hfree b hb
      · intro hel
        obtain ⟨b, hb⟩ := MapSearch.Problem.exists_fixed_of_apply_le hmono hel
        exact hfree b hb
    · intro x x' hx y hy
      have hxy : y = f x := of_decide_eq_true hy
      exact ⟨f x', hxy ▸ hmono x x' hx.le, by simp⟩

assert_standard_axioms exists_fixedPointFreeAssignment_iff

end TopologyByExample.FinitePoset
