/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorGraph

/-!
# Vectorizing bounded operators on scalar functions

Every bounded linear operator from C₀(X,ℝ) to C₀(Y,ℝ) acts canonically
on the corresponding functions with values in any real Banach space.
Testing by functionals gives the defining identity, which also implies
naturality in the Banach space. For nontrivial coefficient spaces the
operator norm stays exactly the same.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  (T : C₀(X, ℝ) →L[ℝ] C₀(Y, ℝ))

/-- The operator on vector-valued functions determined by the scalar operator. -/
def vectorize : C₀(X, E) →L[ℝ] C₀(Y, E) := by
  let g (f : C₀(X, E)) := (exists_actsOn T f).choose
  have h (f : C₀(X, E)) : ActsOn T f (g f) := (exists_actsOn T f).choose_spec
  exact LinearMap.mkContinuous
    { toFun := g
      map_add' f f' := by
        refine (h _).unique fun u ↦ ?_
        rw [map_add, h f u, h f' u, map_add, map_add]
      map_smul' c f := by
        refine (h _).unique fun u ↦ ?_
        rw [map_smul, h f u, map_smul, map_smul]
        rfl }
    ‖T‖ fun f ↦ (h f).norm_le

/-- The defining relation of the vectorized operator. -/
theorem actsOn_vectorize (f : C₀(X, E)) : ActsOn T f (vectorize E T f) :=
  (exists_actsOn T f).choose_spec

/-- An operator on scalar functions acts on elementary inputs by transforming the
scalar coefficient and retaining the fixed vector. -/
@[simp] theorem vectorize_elementary (a : C₀(X, ℝ)) (v : E) :
    vectorize E T (elementary a v) = elementary (T a) v :=
  (actsOn_vectorize E T _).unique (actsOn_elementary T a v)

/-- Vectorizing cannot increase the norm. -/
theorem norm_vectorize_le : ‖vectorize E T‖ ≤ ‖T‖ :=
  (vectorize E T).opNorm_le_bound (norm_nonneg _) fun f ↦ (actsOn_vectorize E T f).norm_le

/-- Vectorizing into a nontrivial Banach space preserves the operator norm. -/
@[simp] theorem norm_vectorize [Nontrivial E] : ‖vectorize E T‖ = ‖T‖ := by
  obtain ⟨v, hv⟩ := exists_ne (0 : E)
  refine le_antisymm (norm_vectorize_le E T)
    (T.opNorm_le_bound (norm_nonneg _) fun a ↦ ?_)
  have h := (vectorize E T).le_opNorm (elementary a v)
  rw [vectorize_elementary, norm_elementary, norm_elementary, ← mul_assoc] at h
  exact le_of_mul_le_mul_right h (norm_pos_iff.mpr hv)

variable {E}

/-- Scalar testing commutes with vectorization. -/
theorem postcompose_vectorize (u : E →L[ℝ] ℝ) (f : C₀(X, E)) :
    postcompose u (vectorize E T f) = T (postcompose u f) := actsOn_vectorize E T f u

/-- Postcomposition by bounded linear maps commutes with vectorization. -/
theorem vectorize_natural {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [CompleteSpace F] (u : E →L[ℝ] F) (f : C₀(X, E)) :
    postcompose u (vectorize E T f) = vectorize F T (postcompose u f) := by
  refine ext_postcompose fun v ↦ ?_
  rw [postcompose_vectorize]
  exact postcompose_vectorize T (v.comp u) f

end TopologyByExample.BanachCK.C0
