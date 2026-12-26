/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.SumProjection
public import TopologyByExample.Theorems.Banach.DimensionClassification
public import TopologyByExample.Theorems.Banach.HalfSpace.SphereComparison

/-!
# Homeomorphism classification of real Banach spaces

For infinite-dimensional spaces, the density character is a complete
invariant. This is the Banach-space case of Toruńczyk's characterization
of Hilbert space topology. We compare both spaces with a common countable
c₀ sum. The projection theorem supplies homeomorphisms in both directions
of the comparison, without any separability assumption.

The finite-dimensional case is distinguished by invariance of dimension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open TopologicalSpace Topology Set Metric
open scoped ZeroAtInfty

namespace TopologyByExample.Banach

open Cardinals

universe u

variable {X Y : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y] [CompleteSpace Y]

/-- Two infinite-dimensional real Banach spaces of equal density
are homeomorphic. -/
theorem homeomorph_of_density_eq (hx : ¬ FiniteDimensional ℝ X)
    (hy : ¬ FiniteDimensional ℝ Y) (h : density X = density Y) :
    Nonempty (X ≃ₜ Y) := by
  have : Nontrivial X := Shrinking.nontrivial_of_infinite hx
  obtain ⟨e⟩ := Shrinking.homeomorph_c0 (E := X × Y) hx (weight_prod_c0_le h.ge)
    (c0_prod_absorb X Y)
  obtain ⟨f⟩ := Shrinking.homeomorph_c0 (E := X × Y) hy (weight_prod_c0_right_le h.le)
    (c0_prod_absorb_right X Y)
  exact ⟨e.trans f.symm⟩

/-- Toruńczyk's classification, with both implications. -/
theorem homeomorph_iff_density_eq (hx : ¬ FiniteDimensional ℝ X)
    (hy : ¬ FiniteDimensional ℝ Y) :
    Nonempty (X ≃ₜ Y) ↔ density X = density Y :=
  ⟨fun ⟨e⟩ ↦ density_homeomorph e, homeomorph_of_density_eq hx hy⟩

/-- In the infinite-dimensional case one may simultaneously preserve
the norm and every nonnegative scalar multiplication. -/
theorem homogeneous_of_density_eq (hx : ¬ FiniteDimensional ℝ X)
    (hy : ¬ FiniteDimensional ℝ Y) (h : density X = density Y) :
    ∃ e : X ≃ₜ Y, (∀ x, ‖e x‖ = ‖x‖) ∧
      ∀ r : ℝ, 0 ≤ r → ∀ x : X, e (r • x) = r • e x := by
  obtain ⟨e⟩ := homeomorph_of_density_eq hx hy h
  exact exists_normPreserving_of_homeomorph hx hy e

/-- Classification including zero spaces and all finite dimensions. -/
theorem banach_homeomorph_iff :
    Nonempty (X ≃ₜ Y) ↔
      (FiniteDimensional ℝ X ∧ FiniteDimensional ℝ Y ∧
        Module.finrank ℝ X = Module.finrank ℝ Y) ∨
      (¬ FiniteDimensional ℝ X ∧ ¬ FiniteDimensional ℝ Y ∧ density X = density Y) := by
  constructor
  · rintro ⟨e⟩
    exact (dimensions_of_homeomorph e).imp_right fun ⟨hx, hy⟩ ↦
      ⟨hx, hy, density_homeomorph e⟩
  rintro (⟨hx, hy, he⟩ | ⟨hx, hy, he⟩)
  · exact nonempty_homeomorph_iff_of_finiteDimensional.mpr ⟨hx, he⟩
  exact homeomorph_of_density_eq hx hy he

end TopologyByExample.Banach
