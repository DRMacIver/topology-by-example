/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Selector.Basic
public import TopologyByExample.Theorems.BorelGaps.Classification

/-!
# Recognising a family by success of its selector

A selector succeeds exactly on the complement of the family. When
membership in the orthogonal is Borel this gives a Borel test. On
the opposite side of a bipolar pair this proves Guevara's result
recorded as Theorem 10.18 in Uzcátegui Aylwin's survey.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set MeasureTheory

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type} [Countable X] {I : Set (Set X)}

/-- On a countable ground set the definition uses exactly the Borel
sigma-algebras of the two cubes. -/
theorem uniformlyFrechet_iff_borel_map :
    UniformlyFrechet I ↔ ∃ F : (X → Bool) → X → Bool,
      @Measurable (X → Bool) (X → Bool) (borel (X → Bool)) (borel (X → Bool)) F ∧
      ∀ u, u ∉ incidence I → codeSet (F u) ⊆ codeSet u ∧
        (codeSet (F u)).Infinite ∧ codeSet (F u) ∈ orth I := by
  rw [← BorelSpace.measurable_eq (α := X → Bool)]
  rfl

/-- A selector for a family and a Borel test for its orthogonal give a
Borel test for the family itself. -/
theorem UniformlyFrechet.borel_of_orth (h : UniformlyFrechet I)
    (ho : MeasurableSet (incidence (orth I))) : MeasurableSet (incidence I) := by
  obtain ⟨F, hf, hs⟩ := h
  have hsub : Measurable fun u ↦ codeSet (F u) ⊆ codeSet u := by
    change Measurable fun u ↦ ∀ x : X, F u x = true → u x = true
    refine .forall fun x ↦ ((measurable_pi_iff.mp hf x).eq_const true).imp ?_
    exact (show Measurable fun u : X → Bool ↦ u x from measurable_pi_apply x).eq_const true
  have hin : Measurable fun u ↦ (codeSet (F u)).Infinite :=
    (((Generated.fin X).borel.1).mem.comp hf).not
  have hm : Measurable fun u ↦ codeSet (F u) ∈ orth I := ho.mem.comp hf
  have he : (incidence I)ᶜ = {u | codeSet (F u) ⊆ codeSet u ∧
      (codeSet (F u)).Infinite ∧ codeSet (F u) ∈ orth I} := by
    ext u
    refine ⟨hs u, ?_⟩
    rintro ⟨ha, hi, hb⟩ hu
    exact hi ((hb _ hu).subset (subset_inter Subset.rfl ha))
  rw [← compl_compl (incidence I), he]
  exact (hsub.and (hin.and hm)).setOf.compl

/-- The orthogonal of a Fréchet Borel ideal is Borel if that orthogonal
is uniformly Fréchet. -/
theorem Bipolar.borel_orth_of_uniformlyFrechet (h : Bipolar I)
    (hi : MeasurableSet (incidence I)) (ho : UniformlyFrechet (orth I)) :
    MeasurableSet (incidence (orth I)) := by
  apply ho.borel_of_orth
  rwa [show orth (orth I) = I from h]

end TopologyByExample.Alpha.Transversal.Separation
