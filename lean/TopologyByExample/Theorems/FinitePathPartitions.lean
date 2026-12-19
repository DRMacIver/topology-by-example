/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteComponentRange
public import TopologyByExample.Theorems.RadialMore

/-!
# Countable closed partitions and path components

A countable closed partition coarsens the path component partition.
For connected spaces with finitely many path components this forces the
partition to be trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.RadialMore

variable {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]

/-- A connected space with finitely many path components is σ-connected. -/
theorem sigmaConnected_of_finite_paths (h : Finite (ZerothHomotopy X)) : SigmaConnected X := by
  refine ⟨fun f hf x y ↦ ?_⟩
  have hp : ∀ ⦃a b : X⦄, Path a b → f a = f b := fun _ _ p ↦ along hf ⟨p⟩
  have hr : (range f).Finite := by
    apply (finite_range (ZerothHomotopy.lift f hp)).subset
    rintro _ ⟨a, rfl⟩
    exact ⟨.mk a, rfl⟩
  have ho : IsOpen {z | f z = f x} := by
    apply isClosed_compl_iff.mp
    have he : {z | f z = f x}ᶜ = ⋃ n ∈ range f \ {f x}, {z | f z = n} := by
      ext a
      simp
    rw [he]
    exact hr.sdiff.isClosed_biUnion fun n _ ↦ hf n
  have hu := (isClopen_iff.mp ⟨hf (f x), ho⟩).resolve_left
    (ne_empty_iff_nonempty.mpr ⟨x, rfl⟩)
  have hy : y ∈ {z | f z = f x} := hu ▸ mem_univ y
  exact hy.symm

/-- Finitely generated zeroth integral homology bounds the number of parts. -/
theorem sigmaConnected_of_fg [FinitelyGeneratedHomologySpace X] : SigmaConnected X :=
  sigmaConnected_of_finite_paths SatH.finite_zerothHomotopy_of_finitelyGeneratedHomology

/-- The same argument uses only finiteness of the zeroth rational Betti number. -/
theorem sigmaConnected_of_euler [h : EulerCharacteristicZeroSpace X] : SigmaConnected X := by
  obtain ⟨_, _, hf, _⟩ := h.out
  exact sigmaConnected_of_finite_paths (FiniteComponentRange.finite_of_finiteH0 ℚ (hf 0))

end TopologyByExample.RadialMore
