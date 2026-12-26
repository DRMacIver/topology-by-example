/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Coordinates
public import TopologyByExample.Theorems.Banach.Sequence.Cubes
public import TopologyByExample.Theorems.Banach.BasicGroups
public import TopologyByExample.Theorems.Banach.BasicPowers

/-!
# Powers of separable Banach spaces

The products in this file carry the product topology. Infinite Cartesian
powers of nonzero separable Banach spaces depend only on the cardinal of
the index set. For infinite-dimensional spaces, a product with any
separable Banach space can be absorbed, as can a nonzero countable number
of copies of the space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E]
  [CompleteSpace E] [NormedAddCommGroup F] [NormedSpace ℝ F] [SeparableSpace F] [CompleteSpace F]

/-- A separable infinite-dimensional Banach space absorbs every separable
Banach space as a Cartesian factor. -/
theorem homeomorph_prod (hi : ¬ FiniteDimensional ℝ E) :
    Nonempty ((E × F) ≃ₜ E) :=
  andersonKadec (infinite_prod_left hi F) hi

/-- Every infinite-dimensional separable Banach space is homeomorphic to
its square. -/
theorem homeomorph_square (hi : ¬ FiniteDimensional ℝ E) : Nonempty ((E × E) ≃ₜ E) :=
  homeomorph_prod hi

/-- Finite and countably infinite powers of a separable infinite-dimensional
Banach space are homeomorphic to the space itself, including the cube. -/
theorem homeomorph_power (hi : ¬ FiniteDimensional ℝ E) (ι : Type*) [Countable ι] [Nonempty ι] :
    Nonempty ((ι → E) ≃ₜ E) := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  obtain ⟨e⟩ := homeomorph_realPower_pi (E := fun _ : ι ↦ E) (.inl ⟨i, hi⟩)
  exact ⟨e.trans (homeomorph_realPower hi).some.symm⟩

/-- Any infinite power of a nonzero separable Banach space is homeomorphic
to the same power of the line. This includes finite-dimensional factors. -/
theorem homeomorph_infinitePower (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [SeparableSpace E] [CompleteSpace E] [Nontrivial E] (ι : Type*) [Infinite ι] :
    Nonempty ((ι → E) ≃ₜ (ι → ℝ)) := by
  obtain ⟨J, hJ, ⟨a⟩, hn, -⟩ := exists_realCoordinates E
  have := hn inferInstance
  let e : ι × J ≃ ι := (Equiv.prodComm _ _).trans
    (Classical.choice nonempty_prod_equiv_of_countable)
  exact ⟨((Homeomorph.piCongrRight fun _ : ι ↦ a).trans Homeomorph.piCurry.symm).trans
    (Homeomorph.piCongrLeft (Y := fun _ ↦ ℝ) e)⟩

/-- The same infinite power gives homeomorphic products even when the two
nonzero separable Banach spaces have different finite dimensions. -/
theorem homeomorph_infinitePowers [Nontrivial E] [Nontrivial F] (ι : Type*) [Infinite ι] :
    Nonempty ((ι → E) ≃ₜ (ι → F)) := by
  obtain ⟨e⟩ := homeomorph_infinitePower E ι
  obtain ⟨f⟩ := homeomorph_infinitePower F ι
  exact ⟨e.trans f.symm⟩

/-- Every Cartesian power of a separable infinite-dimensional Banach
space is basically homogeneous, with no cardinality bound on the power. -/
theorem basicallyHomogeneous_power (hi : ¬ FiniteDimensional ℝ E) (ι : Type*) :
    BasicallyHomogeneous (ι → E) :=
  (BasicallyHomogeneous.of_seminormed ℝ E).power (homeomorph_square hi).some.symm ι

end TopologyByExample.Banach
