/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.LinearIsometry
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.LinearAlgebra.Pi

/-!
# Coordinate embeddings and isometries of finite powers

Extending a finite family by zero gives a linear isometric embedding
in the supremum norm. A bijection of the index sets gives a surjective
linear isometry.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set

namespace TopologyByExample.Banach

variable {𝕜 E I J : Type*} [Semiring 𝕜] [NormedAddCommGroup E]
  [Module 𝕜 E] [Fintype I] [Fintype J]

/-- Extension by zero from a finite coordinate set. -/
def finiteCoordinateEmbedding (e : I ↪ J) : (I → E) →ₗᵢ[𝕜] (J → E) where
  toFun f := extend e f 0
  map_add' f g := by
    funext j
    change extend e (f + g) 0 j = extend e f 0 j + extend e g 0 j
    by_cases hj : j ∈ range e
    · obtain ⟨i, rfl⟩ := hj
      rw [e.injective.extend_apply, e.injective.extend_apply, e.injective.extend_apply]
      rfl
    rw [extend_apply' _ _ _ hj, extend_apply' _ _ _ hj, extend_apply' _ _ _ hj]
    exact (zero_add _).symm
  map_smul' c f := by
    funext j
    change extend e (c • f) 0 j = c • extend e f 0 j
    by_cases hj : j ∈ range e
    · obtain ⟨i, rfl⟩ := hj
      rw [e.injective.extend_apply, e.injective.extend_apply]
      rfl
    rw [extend_apply' _ _ _ hj, extend_apply' _ _ _ hj]
    exact (smul_zero c).symm
  norm_map' f := by
    change ‖extend e f 0‖ = ‖f‖
    refine le_antisymm ((pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr fun j ↦ ?_)
      ((pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr fun i ↦ ?_)
    · by_cases hj : j ∈ range e
      · obtain ⟨i, rfl⟩ := hj
        rw [e.injective.extend_apply]
        exact norm_le_pi_norm f i
      rw [extend_apply' _ _ _ hj, Pi.zero_apply, norm_zero]
      exact norm_nonneg _
    exact (congrArg norm (e.injective.extend_apply f 0 i)).symm.trans_le
      (norm_le_pi_norm (extend e f 0) (e i))

/-- The embedding copies every old coordinate. -/
@[simp] theorem finiteCoordinateEmbedding_apply (e : I ↪ J) (f : I → E) (i : I) :
    finiteCoordinateEmbedding (𝕜 := 𝕜) (E := E) e f (e i) = f i := e.injective.extend_apply _ _ _

/-- Reindex a finite power by a bijection. -/
def finiteCoordinateEquiv (e : I ≃ J) : (I → E) ≃ₗᵢ[𝕜] (J → E) :=
  LinearIsometryEquiv.ofSurjective
    (finiteCoordinateEmbedding (𝕜 := 𝕜) (E := E) e.toEmbedding) fun g ↦ by
    refine ⟨g ∘ e, funext fun j ↦ ?_⟩
    obtain ⟨i, rfl⟩ := e.surjective j
    exact finiteCoordinateEmbedding_apply (𝕜 := 𝕜) e.toEmbedding (g ∘ e) i

/-- Each coordinate is transported by the underlying bijection. -/
@[simp] theorem finiteCoordinateEquiv_apply (e : I ≃ J) (f : I → E) (i : I) :
    finiteCoordinateEquiv (𝕜 := 𝕜) (E := E) e f (e i) = f i :=
  finiteCoordinateEmbedding_apply (𝕜 := 𝕜) e.toEmbedding f i

/-- A single coordinate identifies isometrically with the coefficient space. -/
def uniquePowerIsometry [Unique I] : (I → E) ≃ₗᵢ[𝕜] E where
  toLinearEquiv := LinearEquiv.funUnique I 𝕜 E
  norm_map' f := by
    change ‖f default‖ = ‖f‖
    refine le_antisymm (norm_le_pi_norm f default)
      ((pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr fun i ↦ ?_)
    rw [Subsingleton.elim i default]

/-- A pair of coordinates has precisely the product norm. -/
def twoPowerIsometry : (Fin 2 → E) ≃ₗᵢ[𝕜] E × E where
  toLinearEquiv := LinearEquiv.finTwoArrow 𝕜 E
  norm_map' f := by
    change ‖(f 0, f 1)‖ = ‖f‖
    rw [Prod.norm_def]
    refine le_antisymm (max_le (norm_le_pi_norm f 0) (norm_le_pi_norm f 1))
      ((pi_norm_le_iff_of_nonneg ((norm_nonneg _).trans (le_max_left _ _))).mpr ?_)
    exact Fin.forall_fin_two.mpr ⟨le_max_left _ _, le_max_right _ _⟩

end TopologyByExample.Banach
