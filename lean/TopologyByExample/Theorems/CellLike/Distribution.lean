/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Family

/-!
# Distributing square-free products over two sets of variables

Encode the terms of the expansion by ordered pairs of complementary
subsets. Distinct monomials have disjoint expansions. Only one-factor
monomials have precisely the two expected unmixed terms modulo two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open Finset
open scoped symmDiff

namespace Distribution

variable {I : Type*} [DecidableEq I] {s t : Finset I}
  {z : Finset I × Finset I} {u : Finset (Finset I)}

/-- Split at a chosen subset of the given set. -/
def pair (s : Finset I) : Finset I ↪ Finset I × Finset I :=
  ⟨fun t ↦ (t, s \ t), fun _ _ e ↦ (Prod.mk.inj e).1⟩

/-- All complementary ordered pairs. -/
def terms (s : Finset I) : Finset (Finset I × Finset I) := s.powerset.map (pair s)

/-- Terms in a finite collection of expansions. -/
def expand (u : Finset (Finset I)) : Finset (Finset I × Finset I) := u.biUnion terms

theorem mem_terms : z ∈ terms s ↔ z.1 ⊆ s ∧ z.2 = s \ z.1 := by
  rw [terms, mem_map]
  constructor
  · rintro ⟨v, hv, rfl⟩
    exact ⟨mem_powerset.mp hv, rfl⟩
  · rintro ⟨hz, hz'⟩
    exact ⟨z.1, mem_powerset.mpr hz, Prod.ext rfl hz'.symm⟩

theorem union_eq (h : z ∈ terms s) : z.1 ∪ z.2 = s := by
  obtain ⟨hz, he⟩ := mem_terms.mp h
  rw [he, union_sdiff_of_subset hz]

theorem disjoint (h : s ≠ t) : Disjoint (terms s) (terms t) :=
  disjoint_left.mpr fun _ hs ht ↦ h ((union_eq hs).symm.trans (union_eq ht))

/-- Axis embeddings. -/
def horizontal (I : Type*) : Finset I ↪ Finset I × Finset I :=
  ⟨fun s ↦ (s, ∅), fun _ _ e ↦ (Prod.mk.inj e).1⟩

/-- Vertical axis embedding. -/
def vertical (I : Type*) : Finset I ↪ Finset I × Finset I :=
  ⟨fun s ↦ (∅, s), fun _ _ e ↦ (Prod.mk.inj e).2⟩

/-- Terms in the sum of the two coordinate substitutions. -/
def axes (u : Finset (Finset I)) : Finset (Finset I × Finset I) :=
  u.map (horizontal I) ∆ u.map (vertical I)

theorem mem_axes (h : z ∈ axes u) : z.1 = ∅ ∨ z.2 = ∅ := by
  rcases mem_symmDiff.mp h with h | h
  · obtain ⟨_, _, rfl⟩ := mem_map.mp h.1
    exact .inr rfl
  · obtain ⟨_, _, rfl⟩ := mem_map.mp h.1
    exact .inl rfl

theorem origin_excluded : (∅, ∅) ∉ axes u := by
  intro h
  rcases mem_symmDiff.mp h with h | h
  · obtain ⟨s, hs, he⟩ := mem_map.mp h.1
    have e : s = ∅ := (Prod.mk.inj he).1
    subst s
    exact h.2 (mem_map.mpr ⟨_, hs, rfl⟩)
  · obtain ⟨s, hs, he⟩ := mem_map.mp h.1
    have e : s = ∅ := (Prod.mk.inj he).2
    subst s
    exact h.2 (mem_map.mpr ⟨_, hs, rfl⟩)

theorem singleton_of_equal (h : expand u = axes u) (hs : s ∈ u) : ∃ i, s = {i} := by
  rcases s.eq_empty_or_nonempty with rfl | ⟨i, hi⟩
  · have he : (∅, ∅) ∈ expand u :=
      mem_biUnion.mpr ⟨∅, hs, mem_terms.mpr ⟨empty_subset _, by simp⟩⟩
    exact False.elim (origin_excluded (h ▸ he))
  · have he : ({i}, s \ {i}) ∈ expand u :=
      mem_biUnion.mpr ⟨s, hs, mem_terms.mpr ⟨singleton_subset_iff.mpr hi, rfl⟩⟩
    rw [h] at he
    have h₀ : s \ {i} = ∅ :=
      (mem_axes he).resolve_left (singleton_nonempty _).ne_empty
    exact ⟨i, Subset.antisymm (sdiff_eq_empty_iff_subset.mp h₀) (singleton_subset_iff.mpr hi)⟩

end Distribution

end TopologyByExample.CellLike
