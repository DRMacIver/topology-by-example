/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SumPieces
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The orbits of a sum of homogeneous connected spaces

If homogeneous spaces are connected and pairwise not homeomorphic, then the orbits of their
topological sum are the pieces. In particular the orbits are open, and there are infinitely many of
them if there are infinitely many pieces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.SumPieces

variable {ι : Type} {A : ι → Type} [∀ i, TopologicalSpace (A i)] [∀ i, ConnectedSpace (A i)]

/-- Two points of the sum are in the same orbit if and only if they are in the same piece. -/
theorem mem_orbit_iff (hA : ∀ i j, Nonempty (A i ≃ₜ A j) → i = j)
    (hh : ∀ i, HomogeneousSpace (A i)) (i : ι) (x : A i) (y : Σ i, A i) :
    (∃ f : (Σ i, A i) ≃ₜ Σ i, A i, f ⟨i, x⟩ = y) ↔ y.1 = i := by
  classical
  constructor
  · rintro ⟨f, rfl⟩
    obtain ⟨r, hr⟩ := exists_restrict hA f
    rw [hr]
  · obtain ⟨j, y⟩ := y
    rintro rfl
    obtain ⟨g, hg⟩ := (hh j).out x y
    refine ⟨sumMap (Function.update (fun _ ↦ .refl _) j g), ?_⟩
    rw [sumMap_apply, Function.update_self, hg]

/-- The orbits of the sum are open. -/
theorem openOrbits (hA : ∀ i j, Nonempty (A i ≃ₜ A j) → i = j)
    (hh : ∀ i, HomogeneousSpace (A i)) : OpenOrbitsSpace (Σ i, A i) := by
  refine ⟨fun ⟨i, x⟩ ↦ ?_⟩
  have : {y | ∃ f : (Σ i, A i) ≃ₜ Σ i, A i, f ⟨i, x⟩ = y} = range (Sigma.mk i) := by
    ext y
    rw [mem_ofPred_eq, mem_orbit_iff hA hh]
    constructor
    · obtain ⟨j, y⟩ := y
      rintro rfl
      exact mem_range_self y
    · rintro ⟨z, rfl⟩
      rfl
  rw [this]
  exact isOpen_range_sigmaMk

/-- A sum of infinitely many pieces has infinitely many orbits. -/
theorem not_finitelyManyOrbits [Infinite ι] (hA : ∀ i j, Nonempty (A i ≃ₜ A j) → i = j)
    (hh : ∀ i, HomogeneousSpace (A i)) : ¬FinitelyManyOrbitsSpace (Σ i, A i) := by
  intro h
  have := h.out
  let F : Quotient (homeoOrbitSetoid (Σ i, A i)) → ι :=
    Quotient.lift Sigma.fst fun a b hab ↦ ((mem_orbit_iff hA hh a.1 a.2 b).1 hab).symm
  have hF : Surjective F := fun i ↦ ⟨⟦⟨i, Classical.arbitrary (A i)⟩⟧, rfl⟩
  have := Finite.of_surjective F hF
  exact not_finite ι

end TopologyByExample.OpenProblems.Resolved.SumPieces
