/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompanion.Graphs
public import TopologyByExample.Theorems.AlphaPsiTest
public import TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A labelling of the compactified Ψ-space

Use an almost disjoint family coding convergence at the distinguished
point of a countably infinite space. Every ground point receives its
own label. Give the tips and infinity the distinguished label. This
map preserves and reflects set convergence at infinity and has a
section sending the distinguished point to infinity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology OnePoint

namespace TopologyByExample.Alpha.Companion

open Psi Orthogonal PsiSpace

variable {X : Type*} [TopologicalSpace X] {A : Set (Set ℕ)} {x : X}

/-- The almost disjoint presentation of convergence at one point. -/
structure Code (x : X) (A : Set (Set ℕ)) where
  /-- Enumeration of the underlying space. -/
  e : ℕ ≃ X
  /-- The test family is almost disjoint. -/
  ad : IsAlmostDisjointFamily A
  /-- Agreement on all subsets of the countable space. -/
  sets : ∀ S : Set X, Converges x S ↔ Avoids A (e ⁻¹' S)

namespace Code

variable (c : Code x A)

/-- Read a label from each point of the compactification. -/
def read : OnePoint (PsiSpace A) → X
  | ∞ => x
  | OnePoint.some (nat n) => c.e n
  | OnePoint.some (point _) => x

/-- Only the distinguished label may have multiple occurrences. -/
theorem finite (y : X) (hy : y ≠ c.read ∞) : (c.read ⁻¹' {y}).Finite := by
  refine (finite_singleton (ground A (c.e.symm y))).subset ?_
  rintro (_ | (n | a)) h
  · exact (hy (Eq.symm h)).elim
  · rw [← show c.e n = y from h, c.e.symm_apply_apply]
    rfl
  exact (hy (Eq.symm h)).elim

/-- At infinity the labelling preserves and reflects the convergence of sets. -/
theorem read_iff (S : Set (OnePoint (PsiSpace A))) :
    Converges x (c.read '' S) ↔ Converges ∞ S := by
  let B := c.e '' (ground A ⁻¹' S)
  have he : Converges x B ↔ Converges ∞ S := by
    rw [c.sets B, converges c.ad, show c.e ⁻¹' B = _ from
      preimage_image_eq _ c.e.injective]
  have h₁ : B ⊆ c.read '' S := by
    rintro _ ⟨n, hn, rfl⟩
    exact ⟨ground A n, hn, rfl⟩
  have h₂ : c.read '' S ⊆ B ∪ {x} := by
    rintro _ ⟨(_ | (n | a)), h, rfl⟩
    · exact .inr rfl
    · exact .inl ⟨n, h, rfl⟩
    exact .inr rfl
  exact ⟨fun h ↦ he.mp (h.subset h₁), fun h ↦ ((he.mpr h).union
    (show Converges x {x} from fun _ _ ↦ (finite_singleton x).sdiff)).subset h₂⟩

open Classical in
/-- A section, putting x at infinity instead of at its ground copy. -/
def write (z : X) : OnePoint (PsiSpace A) := if z = x then ∞ else ground A (c.e.symm z)

/-- The section keeps all points distinct. -/
theorem leftInverse : LeftInverse c.read c.write := by
  intro z
  unfold write
  split
  next h => exact h.symm
  exact c.e.apply_symm_apply z

/-- The section already compares the two distinguished points. -/
theorem write_iff (S : Set X) :
    Converges (c.write x) (c.write '' S) ↔ Converges x S := by
  rw [show c.write x = ∞ from ite_eq_left rfl, ← c.read_iff, image_image]
  simp only [c.leftInverse _, image_id']

/-- All other points go to isolated points. -/
theorem isolated {z : X} (h : z ≠ x) : IsOpen {c.write z} := by
  have ho := isOpen_image_coe.mpr (isOpen_singleton_nat (𝒜 := A) (c.e.symm z))
  rw [image_singleton] at ho
  rw [show c.write z = ground A (c.e.symm z) from ite_eq_right h]
  exact ho

end Code

end TopologyByExample.Alpha.Companion
