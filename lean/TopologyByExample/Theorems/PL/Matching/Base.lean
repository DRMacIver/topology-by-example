/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
public import Mathlib.Data.Fintype.Powerset

/-!
# Face counts and cofaces of an abstract simplicial complex

We index faces by cardinality, so a vertex has rank one and an edge has rank two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL.Matching

variable {V : Type*}

/-- The members of a family containing a prescribed set. -/
def above (A : Finset (Finset V)) (s : Finset V) : Finset (Finset V) := by
  classical
  exact A.filter (s ⊆ ·)

/-- Membership in the family above a given set. -/
@[simp] theorem mem_above {A : Finset (Finset V)} {s t : Finset V} :
    t ∈ above A s ↔ t ∈ A ∧ s ⊆ t := by
  classical
  exact mem_filter

/-- Cofaces are monotone in the ambient family. -/
theorem above_mono {A B : Finset (Finset V)} (h : A ⊆ B) (s : Finset V) :
    above A s ⊆ above B s := fun _ ht ↦
  mem_above.mpr ⟨h (mem_above.mp ht).1, (mem_above.mp ht).2⟩

variable [Finite V]

/-- The faces of specified cardinality. -/
def cells (K : PreAbstractSimplicialComplex V) (n : ℕ) : Finset (Finset V) := by
  classical
  letI := Fintype.ofFinite V
  exact univ.filter fun s ↦ s ∈ K ∧ s.card = n

/-- Membership in a family of faces of prescribed size. -/
@[simp] theorem mem_cells {K : PreAbstractSimplicialComplex V} {n : ℕ} {s : Finset V} :
    s ∈ cells K n ↔ s ∈ K ∧ s.card = n := by
  classical
  simp only [cells, mem_filter, mem_univ, true_and]

end TopologyByExample.PL.Matching
