/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SphereFew
public import TopologyByExample.Theorems.CellLike.FaceLast

/-!
# Monotone labels on the face poset

Given arbitrary labels on the original vertices, assign each
face the largest label of a vertex it contains. All labels of
a flag of faces then occur already in its largest face.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Sphere

variable {P Q : Type} [PartialOrder P] [PartialOrder Q] {m : ℕ}

open Poly

variable [Fintype P]

/-- Maximum of the labels on a face. -/
def maxMap (l : P → Fin (m + 2)) : Faces P →o Fin (m + 2) where
  toFun A := (vset A).sup' (vset_nonempty A) l
  monotone' := by
    intro A B h
    exact Finset.sup'_le _ _ fun i hi ↦ Finset.le_sup' l (vset_le.mpr h hi)

theorem max_occurs (l : P → Fin (m + 2)) (A : Faces P) :
    ∃ i ∈ vset A, maxMap l A = l i :=
  Finset.exists_mem_eq_sup' (vset_nonempty A) l

theorem max_few (l : P → Fin (m + 2))
    (h : ∀ A : Faces P, ∃ s : Finset (Fin (m + 2)), s.card ≤ m ∧ ∀ i ∈ vset A, l i ∈ s) :
    Few (maxMap l) := by
  intro k x
  obtain ⟨s, hs, hl⟩ := h (x (Fin.last _))
  refine ⟨s, hs, ?_⟩
  intro j
  obtain ⟨i, hi, e⟩ := max_occurs l (x j)
  rw [e]
  exact hl _ (vset_le.mpr (x.monotone (Fin.le_last j)) hi)

theorem max_together (f : Flags P ⟶ Sphere m) (l : P → Fin (m + 2))
    (h : ∀ A : Faces P, ∃ j, ∀ i ∈ vset A, label f i ≠ j ∧ l i ≠ j) :
    Together (label (Flags.map (lastVertex P) ≫ f)) (maxMap l) := by
  rw [label_pre]
  intro k x
  obtain ⟨j, hj⟩ := h (x (Fin.last _))
  refine ⟨j, ?_⟩
  intro i
  have hs := vset_le.mpr (x.monotone (Fin.le_last i))
  refine ⟨(hj _ (hs (last_mem (x i)))).1, ?_⟩
  obtain ⟨p, hp, e⟩ := max_occurs l (x i)
  rw [e]
  exact (hj _ (hs hp)).2

end Sphere

end TopologyByExample.CellLike
