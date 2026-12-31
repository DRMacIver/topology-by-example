/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.DimensionTransfer
import TopologyByExample.Theorems.MarkedSheetsSections

/-!
# Exact dimension of finite products of resolved prisms

Each factor contributes exactly three to the covering dimension,
regardless of the choice of exceptional sites.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

private theorem dimension_cube (d : ℕ) : CoveringDimLe (Fin d → I) d := by
  let f : (Fin d → I) → (Fin d → I) × Unit := fun x ↦ (x, ())
  have hf : Continuous f := continuous_id.prodMk continuous_const
  exact MarkedSheets.coveringDimLe_cube
    (hf.isClosedEmbedding fun _ _ e ↦ congrArg Prod.fst e).isInducing

/-- The covering dimension of a product of n resolutions is 3n. -/
theorem product_dimension {ι : Type*} [Fintype ι] (E : ι → Set ℝ) (n : ℕ) :
    CoveringDimLe (Products.Family E) n ↔ Fintype.card ι * 3 ≤ n :=
  ⟨Products.lower E, fun h ↦
    (Products.finite_cube_dimension E _).mpr ((dimension_cube _).mono h)⟩

/-- In particular the resolved prism always has dimension three. -/
theorem dimension (E : Set ℝ) (n : ℕ) : CoveringDimLe (Space E) n ↔ 3 ≤ n := by
  let e := Products.singleton E
  have h : CoveringDimLe (Space E) n ↔
      CoveringDimLe (Products.Family (fun _ : Unit ↦ E)) n :=
    ⟨PolishSpaces.coveringDimLe_of_isClosedEmbedding e.symm.isClosedEmbedding,
      PolishSpaces.coveringDimLe_of_isClosedEmbedding e.isClosedEmbedding⟩
  simpa using h.trans (product_dimension _ n)

/-- The resolved prism is finite-dimensional. -/
theorem finiteDimension (E : Set ℝ) : FiniteDimensionalSpace (Space E) :=
  ⟨3, (dimension E 3).mpr le_rfl⟩

/-- It cannot be one-dimensional. -/
theorem not_dimOne (E : Set ℝ) : ¬DimAtMostOneSpace (Space E) :=
  fun h ↦ (show ¬3 ≤ 1 by decide) ((dimension E 1).mp h.out)

end TopologyByExample.LuzinResolution
