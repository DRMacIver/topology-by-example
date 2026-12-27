/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Constructions
public import Mathlib.Data.Set.Finite.Basic

/-!
# Weak products and finite subproducts

A weak product consists of the tuples differing from a chosen base
point at only finitely many coordinates, with the subspace topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type}

/-- The weak product, or small sigma-product, about a base point. -/
def locus (b : ∀ i, X i) : Set (∀ i, X i) :=
  {x | {i | x i ≠ b i}.Finite}

/-- The weak product as a space. -/
abbrev Space (b : ∀ i, X i) := ↥(locus b)

/-- Coordinates where a tuple differs from the base point. -/
def supp {b : ∀ i, X i} (x : Space b) : Set I := {i | x.val i ≠ b i}

theorem supp_finite {b : ∀ i, X i} (x : Space b) : (supp x).Finite := x.property

variable (X) in
/-- The product of the factors with indices in a given set. -/
abbrev Face (Q : Set I) := (i : Q) → X i

variable {b : ∀ i, X i}

/-- Restrict to the chosen coordinates. -/
def project (Q : Set I) (x : Space b) : Face X Q := fun i ↦ x.val i

open Classical in
/-- Fill the remaining coordinates with the base values. -/
def fill (b : ∀ i, X i) {Q : Set I} (h : Q.Finite) (v : Face X Q) : Space b :=
  ⟨fun i ↦ if hi : i ∈ Q then v ⟨i, hi⟩ else b i,
    h.subset (by
      intro i hi
      by_contra hn
      exact hi (dite_eq_right hn))⟩

theorem fill_in {Q : Set I} (h : Q.Finite) (v : Face X Q) {i : I} (hi : i ∈ Q) :
    (fill b h v).val i = v ⟨i, hi⟩ := dite_eq_left hi

theorem fill_out {Q : Set I} (h : Q.Finite) (v : Face X Q) {i : I} (hi : i ∉ Q) :
    (fill b h v).val i = b i := dite_eq_right hi

variable [∀ i, TopologicalSpace (X i)]

theorem continuous_coord (i : I) : Continuous (fun x : Space b ↦ x.val i) :=
  (continuous_apply i).comp continuous_subtypeVal

theorem continuous_project (Q : Set I) : Continuous (project (b := b) Q) :=
  continuous_pi fun i ↦ continuous_coord (b := b) i.val

theorem continuous_fill (b : ∀ i, X i) {Q : Set I} (h : Q.Finite) :
    Continuous (fill b h) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  by_cases hi : i ∈ Q
  · simp only [dite_eq_left hi]
    exact continuous_apply _
  simp only [dite_eq_right hi]
  exact continuous_const

end TopologyByExample.WeakProduct
