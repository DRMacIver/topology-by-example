/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Pixley.Example
public import TopologyByExample.Theorems.Banach.Selection.Pixley.Dimension
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# A compact C-space of unbounded covering dimension

The one-point compactification of the disjoint sum of the finite
cubes has a countable compact finite-dimensional cover. On this
domain a lower hemicontinuous field of compact retracts of convex
subsets of ℓ¹ can fail to admit any continuous selection despite
a common estimate on the retractions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology OnePoint
open scoped lp

namespace TopologyByExample.Banach.Pixley

/-- The cube whose covering dimension exceeds n. -/
abbrev Cube (n : ℕ) := Fin (n + 1) → unitInterval

/-- The compactification with one cube of every positive dimension. -/
abbrev Cubes := OnePoint (Σ n, Cube n)

/-- The compact finite-dimensional pieces of the domain. -/
def piece : ℕ → Set Cubes
  | 0 => {∞}
  | n + 1 => range (sumLevel Cube n)

theorem compact_piece (n) : IsCompact (piece n) := by
  cases n with
  | zero => exact isCompact_singleton
  | succ n => exact isCompact_range (isOpenEmbedding_sumLevel n).continuous

theorem finiteDimensional_piece (n) : FiniteDimensionalSpace (piece n) := by
  cases n with
  | zero =>
    change FiniteDimensionalSpace ↥({∞} : Set Cubes)
    exact PolishSpaces.finiteDimensional_of_subsingleton
  | succ n =>
    let e := (isOpenEmbedding_sumLevel (K := Cube) n).toIsEmbedding.toHomeomorph
    exact (Homeomorph.finiteDimensionalSpace_iff e).mp
      (CWComplexes.finiteDimensional_fin_unitInterval _)

theorem iUnion_piece : ⋃ n, piece n = univ := by
  refine iUnion_eq_univ_iff.mpr (OnePoint.forall.mpr ⟨⟨0, rfl⟩, ?_⟩)
  rintro ⟨n, x⟩
  exact ⟨n + 1, x, rfl⟩

theorem t2_cubes : T2Space Cubes := by
  have : WeaklyLocallyCompactSpace (Σ n, Cube n) := by
    constructor
    rintro ⟨n, x⟩
    exact ⟨range (Sigma.mk (β := Cube) n), isCompact_range continuous_sigmaMk,
      IsOpenEmbedding.sigmaMk.isOpen_range.mem_nhds (mem_range_self x)⟩
  infer_instance

theorem propertyC_cubes : HasHaverPropertyC Cubes := by
  have := t2_cubes
  exact hasHaverPropertyC_of_compact_cover compact_piece finiteDimensional_piece iUnion_piece

/-- A lower hemicontinuous field of compact retracts of finite
coordinate boxes in ℓ¹ with no selection over this C-space. -/
theorem exists_field_cubes :
    ∃ F : Cubes → Set ℓ¹(ℕ, ℝ), LowerHemicontinuous F ∧
      (∀ x, (F x).Nonempty ∧ IsCompact (F x) ∧ Nonempty (ControlledRetraction (F x))) ∧
      ¬ ∃ f, Continuous f ∧ ∀ x, f x ∈ F x :=
  exists_field (K := Cube) PolishSpaces.not_coveringDimLe_fin_unitInterval

end TopologyByExample.Banach.Pixley
