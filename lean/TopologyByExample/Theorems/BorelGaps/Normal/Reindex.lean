/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Normal.Classes
import Mathlib.Logic.Equiv.Set
import Mathlib.Basic.Denumerable

/-!
# Reindexing a sequence of ideals

A sum over a countably infinite index type can be transported directly
from the corresponding sum indexed by the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Separation

/-- FIN can be relabelled on any countably infinite ground set. -/
theorem FromFinOmega.finite_sets (X : Type) [Countable X] [Infinite X] :
    FromFinOmega {A : Set X | A.Finite} := by
  obtain ⟨e⟩ := (inferInstance : Nonempty (X ≃ ℕ))
  have he : transport e {A : Set ℕ | A.Finite} = {A : Set X | A.Finite} := by
    ext A
    exact finite_image_iff e.injective.injOn
  rw [← he]
  exact .iso e .fin

/-- A power-set summand on the natural numbers is available by duality. -/
theorem FromFinOmega.power_set : FromFinOmega (univ : Set (Set ℕ)) := by
  rw [← orth_fin ℕ]
  exact .dual .fin

/-- A bipolar family with no infinite member is FIN. -/
theorem Bipolar.eq_fin_of_no_infinite {X : Type} {I : Set (Set X)} (h : Bipolar I)
    (hn : ¬ ∃ A ∈ I, A.Infinite) : I = {A | A.Finite} := by
  ext A
  exact ⟨fun ha ↦ not_infinite.mp fun hi ↦ hn ⟨A, ha, hi⟩, h.finite_mem⟩

/-- Relabel the index of a countably infinite direct sum by the natural numbers. -/
theorem FromFinOmega.sum_of_infinite {ι : Type} [Countable ι] [Infinite ι]
    {X : ι → Type} {I : ∀ i, Set (Set (X i))} (h : ∀ i, FromFinOmega (I i)) :
    FromFinOmega (directSum I) := by
  obtain ⟨e⟩ := (inferInstance : Nonempty (ℕ ≃ ι))
  let q := Equiv.sigmaCongrLeft (β := X) e
  let M (n : ℕ) := I (e n)
  have he : transport q.symm (directSum M) = directSum I := by
    ext A
    change q.symm '' A ∈ directSum M ↔ A ∈ directSum I
    rw [q.image_symm_eq_preimage]
    exact (e.surjective.forall (p := fun i ↦ Sigma.mk i ⁻¹' A ∈ I i)).symm
  rw [← he]
  exact .iso q.symm (.sum fun n ↦ h (e n))

end TopologyByExample.Alpha.Transversal.Separation
