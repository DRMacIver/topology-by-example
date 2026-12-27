/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Based
import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# Coordinate restriction and isometric insertion on vector-valued c₀

Restriction to any subset of indices has a norm-preserving linear
right inverse given by insertion of zeros. Countable restrictions are
separable when the coefficient space is separable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {I E : Type*} [TopologicalSpace I] [DiscreteTopology I] [NormedAddCommGroup E]
  [NormedSpace ℝ E] (D : Set I)

/-- Restrict a null family to a subset of the index set. -/
def restrictCoordinates : C₀(I, E) →L[ℝ] C₀(D, E) :=
  LinearMap.mkContinuous
    { toFun f := ofCofinite (f ∘ Subtype.val)
        ((tendsto_cofinite f).comp Subtype.val_injective.tendsto_cofinite)
      map_add' _ _ := rfl
      map_smul' _ _ := rfl }
    1 fun f ↦ by
      rw [one_mul]
      exact (norm_le (norm_nonneg _)).mpr fun j ↦ norm_apply_le f j.val

/-- Pointwise restriction. -/
@[simp]
theorem restrictCoordinates_apply (f : C₀(I, E)) (i : D) : restrictCoordinates D f i = f i := rfl

/-- Insert zeros outside a subset of the index set. -/
def insertCoordinates : C₀(D, E) →ₗᵢ[ℝ] C₀(I, E) := by
  classical
  let g (f : C₀(D, E)) (i : I) := if hi : i ∈ D then f ⟨i, hi⟩ else 0
  have hg (f : C₀(D, E)) := tendsto_cofinite_zero_iff_finite (f := g f) |>.mpr <| by
    intro ε he
    refine ((finite_norm_ge f he).image Subtype.val).subset fun i hi ↦ ?_
    by_cases hd : i ∈ D
    · exact ⟨⟨i, hd⟩, by simpa [g, hd] using hi, rfl⟩
    change ε ≤ ‖g f i‖ at hi
    rw [show g f i = 0 from dite_eq_right hd, norm_zero] at hi
    exact (he.not_ge hi).elim
  refine
    { toFun := fun f ↦ ofCofinite (g f) (hg f)
      map_add' := fun f h ↦ ZeroAtInftyContinuousMap.ext fun i ↦ ?_
      map_smul' := fun a f ↦ ZeroAtInftyContinuousMap.ext fun i ↦ ?_
      norm_map' := fun f ↦ ?_ }
  · change g (f + h) i = g f i + g h i
    by_cases hi : i ∈ D <;> simp [g, hi]
  · change g (a • f) i = a • g f i
    by_cases hi : i ∈ D <;> simp [g, hi]
  refine le_antisymm ((norm_le (norm_nonneg _)).mpr fun i ↦ ?_)
    ((norm_le (norm_nonneg _)).mpr fun j ↦ ?_)
  · change ‖g f i‖ ≤ _
    by_cases hi : i ∈ D
    · rw [show g f i = f ⟨i, hi⟩ from dite_eq_left hi]
      exact norm_apply_le _ _
    rw [show g f i = 0 from dite_eq_right hi, norm_zero]
    exact norm_nonneg _
  refine le_trans ?_ (norm_apply_le _ j.val)
  change ‖f j‖ ≤ ‖g f j.val‖
  rw [show g f j.val = f j from dite_eq_left j.property]

/-- Insertion recovers the original value at every retained index. -/
@[simp]
theorem insertCoordinates_apply (f : C₀(D, E)) (i : D) : insertCoordinates D f i = f i := by
  classical
  exact dite_eq_left i.property

/-- All omitted coordinates vanish. -/
theorem insertCoordinates_eq_zero (f : C₀(D, E)) {i : I} (hi : i ∉ D) :
    insertCoordinates D f i = 0 := by
  classical
  exact dite_eq_right hi

/-- Coordinate restriction is a retraction. -/
@[simp]
theorem restrictCoordinates_insertCoordinates (f : C₀(D, E)) :
    restrictCoordinates D (insertCoordinates D f) = f :=
  ZeroAtInftyContinuousMap.ext (insertCoordinates_apply D f)

/-- On a countable locally compact Hausdorff space, separable coefficients
give a separable space of functions vanishing at infinity. -/
theorem separableSpace_vector_of_countable {X : Type*} [TopologicalSpace X] [T2Space X]
    [WeaklyLocallyCompactSpace X] [Countable X] [SeparableSpace E] : SeparableSpace C₀(X, E) := by
  have : Countable (OnePoint X) := inferInstanceAs (Countable (Option X))
  have : SecondCountableTopology (OnePoint X) :=
    secondCountableTopology_of_countable_of_locallyCompact_of_t2
  exact (zeroExtension (𝕜 := ℝ) (X := X) (E := E)).isometry.isEmbedding.separableSpace

end TopologyByExample.BanachCK.C0
