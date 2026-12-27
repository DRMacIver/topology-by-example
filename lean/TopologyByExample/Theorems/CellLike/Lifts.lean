/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Triangular

/-!
# Extending a graded fibre basis

Only finitely many members of a fixed degree are needed in each
calculation. An extension of the family specifies actual cochains
on the total space and their common vertex restrictions in the charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {B E X : SSet.{0}} {f : E ⟶ B} {C : Charts f X}
  {I J : Type*} {p q : ℕ}

namespace Family

variable (V : Family X I)

/-- The degree-q indices. -/
abbrev Index (q : ℕ) := {i // V.deg i = q}

/-- Only finitely many members in each degree. -/
def LocallyFinite : Prop := ∀ q, Finite (V.Index q)

theorem at_index (s : Finset (V.Index q)) :
    V.At q (s.map (Function.Embedding.subtype _)) := by
  intro i hi
  obtain ⟨j, _, rfl⟩ := mem_map.mp hi
  exact j.property

theorem independent_coeff [Fintype (V.Index q)] (hi : V.Independent q)
    (t : V.Index q → F) (h : ∑ i, t i • V.val i = 0) : ∀ i, t i = 0 := by
  classical
  let s := univ.filter (fun i ↦ t i ≠ 0)
  have e : V.total (s.map (Function.Embedding.subtype _)) = ∑ i, t i • V.val i := by
    rw [total, sum_map, ← sum_filter_of_ne (f := fun i ↦ t i • V.val i)
      (p := fun i ↦ t i ≠ 0)
      (fun i _ h ↦ fun he ↦ h (by rw [he, zero_smul]))]
    refine sum_congr rfl fun i hi ↦ ?_
    rcases F_cases (t i) with hz | hz
    · exact False.elim ((mem_filter.mp hi).2 hz)
    · rw [hz, one_smul]
      rfl
  have he := hi (V.at_index s) (e.trans h)
  intro i
  by_contra hn
  have hs := mem_map_of_mem (Function.Embedding.subtype _) (show i ∈ s by simp [s, hn])
  rw [he] at hs
  exact notMem_empty _ hs

theorem spans_coeff [Fintype (V.Index q)] (hs : V.Spans q)
    (y : H X) (hy : Pure q y.val) : ∃ t : V.Index q → F, y = ∑ i, t i • V.val i := by
  classical
  obtain ⟨s, hs, rfl⟩ := hs y hy
  refine ⟨fun i ↦ if i.val ∈ s then 1 else 0, ?_⟩
  rw [total, ← sum_subtype_of_mem V.val hs]
  simp only [ite_smul, one_smul, zero_smul, ← sum_filter]
  refine sum_congr ?_ fun _ _ ↦ rfl
  ext i
  simp

end Family

/-- Common cochain lifts of a fibre family over a fixed system of charts. -/
structure Lifts (C : Charts f X) (V : Family X I) where
  /-- The chosen extensions. -/
  b : I → Co E
  /-- Restrictions to the fibres. -/
  v : I → Co X
  normal : ∀ i, Normal (V.deg i) (b i)
  degree : ∀ i, Pure (V.deg i) (v i)
  cycle : ∀ i, d (v i) = 0
  trace : ∀ i, Trace C (b i) (v i)
  weight : ∀ i, W f 2 (d (b i))
  represents : ∀ i, cl (v i) = V.val i

namespace Lifts

variable {V : Family X I} (L : Lifts C V)

/-- A homogeneous component as specified for the first calculation. -/
def fibre (h : V.Basis) (q : ℕ) [Fintype (V.Index q)] : FibreBasis C q (V.Index q) where
  b i := L.b i
  v i := L.v i
  normal i := by have hi := L.normal i; rwa [i.property] at hi
  degree i := by have hi := L.degree i; rwa [i.property] at hi
  cycle i := L.cycle i
  trace i := L.trace i
  weight i := L.weight i
  independent t ht := V.independent_coeff (h.independent _) t (by
    simpa only [L.represents] using ht)
  spans y hy := by
    obtain ⟨t, ht⟩ := V.spans_coeff (h.spans _) y hy
    exact ⟨t, by simpa only [L.represents] using ht⟩

end Lifts

end TopologyByExample.CellLike
