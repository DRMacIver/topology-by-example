/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.DerivedOnePoint
public import TopologyByExample.Theorems.BanachCK.Psi
import all TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Recovering a Ψ-space from its compactification

The added branches form the first derivative, a discrete set. When
there are infinitely many branches, the second derivative of the
one-point compactification consists of infinity alone. This recovers
the original space and distinguishes the multiplicities of finite sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology OnePoint

namespace TopologyByExample.PsiSpace

variable {A B : Set (Set ℕ)}

/-- The only nonisolated points of a Ψ-space of infinite sets are its added points. -/
theorem first_derived (ha : ∀ a ∈ A, a.Infinite) :
    cbDerivedSetIter 1 (univ : Set (PsiSpace A)) = addedPoints := by
  change cbDerivedSet univ = range point
  ext x
  rw [← not_iff_not, not_mem_cbDerivedSet_univ_iff_isOpen_singleton]
  cases x with
  | nat n => exact iff_of_true (isOpen_singleton_nat n) (by simp)
  | point a =>
    refine iff_of_false (fun ho ↦ ha a a.property ?_) (not_not.mpr (mem_range_self a))
    exact (isOpen_iff.mp ho a (mem_singleton _)).subset fun _ h ↦
      ⟨h, by simp⟩

/-- The second derivative of a Ψ-space is empty. -/
theorem second_derived (ha : ∀ a ∈ A, a.Infinite) :
    cbDerivedSetIter 2 (univ : Set (PsiSpace A)) = ∅ := by
  change cbDerivedSet (cbDerivedSetIter 1 univ) = ∅
  rw [first_derived ha]
  refine eq_empty_iff_forall_notMem.mpr fun _ h ↦ ?_
  obtain ⟨⟨a, rfl⟩, hx⟩ := h
  obtain ⟨_, hu, ⟨b, rfl⟩, hn⟩ :=
    mem_closure_iff.mp hx _ (isOpen_basic a ∅) (mem_basic _ _)
  exact hn (congrArg point (inr_mem_basic_iff.mp hu))

variable [Infinite A] [Infinite B]

/-- Infinitely many added points cannot form a compact set. -/
theorem not_isCompact_addedPoints (A : Set (Set ℕ)) [Infinite A] :
    ¬ IsCompact (addedPoints (𝒜 := A)) := by
  intro h
  obtain ⟨s, hs, -⟩ := compact_cover h
  exact infinite_univ (s.finite_toSet.subset fun a _ ↦ hs a (mem_range_self _))

/-- Infinity is the unique point of the second derivative of the compactification. -/
theorem second_derived_onePoint (ha : ∀ a ∈ A, a.Infinite) :
    cbDerivedSetIter 2 (univ : Set (OnePoint (PsiSpace A))) = {∞} := by
  exact cbDerivedSetIter_onePoint_eq_singleton
    (by rw [first_derived ha]; exact not_isCompact_addedPoints A) (second_derived ha)

/-- Homeomorphisms of compactifications must fix infinity. -/
theorem homeomorph_apply_infty (ha : ∀ a ∈ A, a.Infinite) (hb : ∀ b ∈ B, b.Infinite)
    (e : OnePoint (PsiSpace A) ≃ₜ OnePoint (PsiSpace B)) : e ∞ = ∞ :=
  homeomorph_eq_of_singleton_derived e (second_derived_onePoint ha) (second_derived_onePoint hb)

/-- Compactification preserves and reflects the homeomorphism type. -/
theorem nonempty_homeomorph_onePoint_iff (ha : ∀ a ∈ A, a.Infinite)
    (hb : ∀ b ∈ B, b.Infinite) :
    Nonempty (OnePoint (PsiSpace A) ≃ₜ OnePoint (PsiSpace B)) ↔
      Nonempty (PsiSpace A ≃ₜ PsiSpace B) :=
  nonempty_homeomorph_onePoint_iff_of_singleton_derived
    (second_derived_onePoint ha) (second_derived_onePoint hb)

end TopologyByExample.PsiSpace
