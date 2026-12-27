/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.BanachMazur
public import TopologyByExample.Theorems.BanachCK.WeightedPullback
import TopologyByExample.Theorems.BanachCK.TensorDense
import TopologyByExample.Operators.OnePoint

/-!
# Isometric universality of C₀ spaces

For locally compact Hausdorff X, the presence of an isometric linear
copy of C([0,1]) in C₀(X) is equivalent to nonscatteredness. In this
case every separable real normed space embeds linearly and isometrically,
even with arbitrary nonzero normed coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable {X : Type*} [TopologicalSpace X]

namespace C0

/-- Scalar functions embed isometrically using any fixed unit vector. -/
theorem nonempty_linearIsometry_scalar (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [Nontrivial E] : Nonempty (C₀(X, ℝ) →ₗᵢ[ℝ] C₀(X, E)) := by
  obtain ⟨v, -, -, hv, -⟩ := exists_scalar_copy E
  exact ⟨⟨(elementaryCLM v).toLinearMap,
    fun f ↦ (norm_elementary f v).trans (by rw [hv, mul_one])⟩⟩

variable [T2Space X] [WeaklyLocallyCompactSpace X]

/-- Isometric universality of the scalar functions vanishing at infinity. -/
theorem nonempty_linearIsometry_of_not_scattered (h : ¬ ScatteredSpace X)
    (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E] :
    Nonempty (E →ₗᵢ[ℝ] C₀(X, ℝ)) := by
  obtain ⟨p, hp, hs⟩ := exists_surjective_hilbertCube_of_not_scattered
    (X := OnePoint X) (mt scatteredSpace_onePoint_iff.mp h)
  obtain ⟨T⟩ := nonempty_linearIsometry_of_surjective_cube ℝ hp hs
  exact ⟨T.comp (nonempty_linearIsometry_hilbertCube E).some⟩

/-- The test by a single interval function space works for C₀ as well. -/
theorem nonempty_linearIsometry_interval_iff :
    Nonempty (C(unitInterval, ℝ) →ₗᵢ[ℝ] C₀(X, ℝ)) ↔ ¬ ScatteredSpace X := by
  refine ⟨fun ⟨T⟩ h ↦ ?_, fun h ↦ nonempty_linearIsometry_of_not_scattered h _⟩
  exact BanachCK.nonempty_linearIsometry_interval_iff.mp ⟨zeroExtension.comp T⟩
    (scatteredSpace_onePoint_iff.mpr h)

/-- Classification of the isometrically universal real C₀ spaces. -/
theorem universal_iff_not_scattered :
    (∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E],
      Nonempty (E →ₗᵢ[ℝ] C₀(X, ℝ))) ↔ ¬ ScatteredSpace X :=
  ⟨fun h ↦ nonempty_linearIsometry_interval_iff.mp (h _),
    fun h _ _ _ _ ↦ nonempty_linearIsometry_of_not_scattered h _⟩

/-- Arbitrary nonzero real normed coefficients retain isometric universality. -/
theorem nonempty_vector_linearIsometry_of_not_scattered (h : ¬ ScatteredSpace X)
    (E F : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [Nontrivial F] :
    Nonempty (E →ₗᵢ[ℝ] C₀(X, F)) := by
  obtain ⟨T⟩ := nonempty_linearIsometry_scalar (X := X) F
  exact ⟨T.comp (nonempty_linearIsometry_of_not_scattered h E).some⟩

end C0

/-- Vector-valued continuous functions on nonscattered compacta are isometrically universal. -/
theorem nonempty_vector_linearIsometry_of_not_scattered [CompactSpace X] [T2Space X]
    (h : ¬ ScatteredSpace X) (E F : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [SeparableSpace E] [NormedAddCommGroup F] [NormedSpace ℝ F] [Nontrivial F] :
    Nonempty (E →ₗᵢ[ℝ] C(X, F)) := by
  obtain ⟨T⟩ := C0.nonempty_vector_linearIsometry_of_not_scattered h E F
  exact ⟨(vectorCompactEquivZeroAtInfty F).symm.toLinearIsometry.comp T⟩

end TopologyByExample.BanachCK
