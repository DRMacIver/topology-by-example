/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteClopenSumGroup

/-!
# Sums with a repeated summand

Suppose that the sum of two copies of a space D is homeomorphic to D.
Allow spaces with finitely many clopens, and also their sums with D.
These spaces are closed under binary sums, and the compact-open group
property of a sum is equivalent to that of both summands. Indeed, we
can collect the two copies of D and replace them by one before applying
the finite-clopen criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample.IndependentProjection

/-- A space with finitely many clopens, optionally augmented by a copy of D. -/
def Admissible (D X : Type) [TopologicalSpace D] [TopologicalSpace X] : Prop :=
  Finite (Clopens X) ∨ ∃ (A : Type) (_ : TopologicalSpace A),
    Finite (Clopens A) ∧ Nonempty (X ≃ₜ (A ⊕ D))

/-- The common summand itself is admissible. -/
theorem Admissible.self (D : Type) [TopologicalSpace D] : Admissible D D :=
  Or.inr ⟨Empty, inferInstance, finiteClopens_of_preconnected Empty,
    ⟨(Homeomorph.emptySum D Empty).symm⟩⟩

variable {D X Y : Type} [TopologicalSpace D] [TopologicalSpace X] [TopologicalSpace Y]

private def combine {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    (f : X ≃ₜ (A ⊕ D)) (g : Y ≃ₜ (B ⊕ D)) (e : (D ⊕ D) ≃ₜ D) :
    (X ⊕ Y) ≃ₜ ((A ⊕ B) ⊕ D) :=
  (f.sumCongr g).trans ((Homeomorph.sumSumSumComm _ _ _ _).trans
    ((Homeomorph.refl (A ⊕ B)).sumCongr e))

/-- If two copies of D form another copy, admissibility is closed under sums. -/
theorem Admissible.sum (hx : Admissible D X) (hy : Admissible D Y) (e : (D ⊕ D) ≃ₜ D) :
    Admissible D (X ⊕ Y) := by
  rcases hx with hx | ⟨A, t, ha, ⟨f⟩⟩ <;> rcases hy with hy | ⟨B, u, hb, ⟨g⟩⟩
  · exact Or.inl (finiteClopens_sum X Y)
  · exact Or.inr ⟨X ⊕ B, inferInstance, finiteClopens_sum X B,
      ⟨((Homeomorph.refl X).sumCongr g).trans (Homeomorph.sumAssoc X B D).symm⟩⟩
  · exact Or.inr ⟨Y ⊕ A, inferInstance, finiteClopens_sum Y A,
      ⟨(Homeomorph.sumComm X Y).trans (((Homeomorph.refl Y).sumCongr f).trans
        (Homeomorph.sumAssoc Y A D).symm)⟩⟩
  exact Or.inr ⟨A ⊕ B, inferInstance, finiteClopens_sum A B, ⟨combine f g e⟩⟩

/-- On admissible spaces, the compact-open group property passes both ways through sums. -/
theorem Admissible.compactOpenHomeoGroup_sum_iff (hx : Admissible D X)
    (hy : Admissible D Y) (e : (D ⊕ D) ≃ₜ D) :
    CompactOpenHomeoGroup (X ⊕ Y) ↔ CompactOpenHomeoGroup X ∧ CompactOpenHomeoGroup Y := by
  rcases hx with hx | ⟨A, t, ha, ⟨f⟩⟩
  · exact compactOpenHomeoGroup_sum_iff_of_finiteClopens (Or.inl hx)
  rcases hy with hy | ⟨B, u, hb, ⟨g⟩⟩
  · exact compactOpenHomeoGroup_sum_iff_of_finiteClopens (Or.inr hy)
  rw [Homeomorph.compactOpenHomeoGroup_iff (combine f g e),
    Homeomorph.compactOpenHomeoGroup_iff f, Homeomorph.compactOpenHomeoGroup_iff g]
  have := finiteClopens_sum A B
  simp only [compactOpenHomeoGroup_sum_iff_of_finiteClopens_left]
  tauto

/-- An infinite discrete factor absorbs doubling. -/
theorem discreteProdSum (I Y : Type) [TopologicalSpace I] [TopologicalSpace Y]
    [DiscreteTopology I] [Infinite I] : Nonempty (((I × Y) ⊕ (I × Y)) ≃ₜ (I × Y)) := by
  have h : Cardinal.mk (I ⊕ I) = Cardinal.mk I := by
    rw [Cardinal.mk_sum, Cardinal.lift_uzero, Cardinal.add_mk_eq_self]
  obtain ⟨e⟩ := Cardinal.eq.mp h
  exact ⟨Homeomorph.sumProdDistrib.symm.trans
    (e.toHomeomorphOfDiscrete.prodCongr (Homeomorph.refl Y))⟩

end TopologyByExample.IndependentProjection
