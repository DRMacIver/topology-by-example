/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.TreeKernel
public import TopologyByExample.Theorems.Banach.Unitary.Gram
public import Mathlib.Analysis.InnerProductSpace.Adjoint

/-!
# Simultaneous unitary dilation on a free group

Given contractions indexed by generators, every reduced product of
them and their adjoints is the compression of the corresponding
word in unitaries on a single larger Hilbert space. Whenever a word
acts isometrically on a vector, the dilated action agrees on that vector.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach

universe u v w z

open FreeGroup
open scoped ComplexOrder

variable {ι : Type u} {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
variable [DecidableEq ι] (A : FreeContractions ι E)

namespace FreeContractions

/-- The original Hilbert space sits in the copy at the root. -/
def root : E →ₗᵢ[ℂ] A.kernel.Space :=
  linearIsometryOfGram (fun x ↦ A.kernel.vector (1, x))
    (fun x y ↦ by rw [PositiveKernel.inner_vector, kernel_apply, pairing_self])

theorem root_apply (x : E) : A.root x = A.kernel.vector (1, x) := rfl

theorem inner_dilation (g : FreeGroup ι) (x y : E) :
    ⟪A.root x, A.dilation g (A.root y)⟫_ℂ = ⟪x, A.reduced g y⟫_ℂ := by
  rw [root_apply, root_apply, dilation_vector, mul_one, PositiveKernel.inner_vector,
    kernel_apply, pairing, inv_one, one_mul]

/-- Compression to the root recovers every reduced product. -/
theorem compress [CompleteSpace E] (g : FreeGroup ι) (x : E) :
    A.root.toContinuousLinearMap.adjoint (A.dilation g (A.root x)) = A.reduced g x := by
  apply ext_inner_left ℂ
  intro y
  rw [ContinuousLinearMap.adjoint_inner_right]
  exact A.inner_dilation _ _ _

/-- If no norm is lost at the root then the whole image is there. -/
theorem dilation_eq (g : FreeGroup ι) (x : E) (h : ‖A.reduced g x‖ = ‖x‖) :
    A.dilation g (A.root x) = A.root (A.reduced g x) := by
  apply (sub_eq_zero.mp _).symm
  apply (inner_self_eq_zero (𝕜 := ℂ)).mp
  rw [inner_sub_left, inner_sub_right, inner_sub_right, ← inner_conj_symm
    (A.dilation g (A.root x)) (A.root (A.reduced g x)), inner_dilation, A.root.inner_map_map,
    LinearIsometryEquiv.inner_map_map, A.root.inner_map_map]
  simp [inner_self_eq_norm_sq_to_K, h]

end FreeContractions

variable [CompleteSpace E]

/-- Use adjoints on the negative letters of a family of contractions. -/
def freeContractionsOfNormLE (T : ι → E →L[ℂ] E) (ht : ∀ i, ‖T i‖ ≤ 1) :
    FreeContractions ι E where
  edge a := cond a.2 (T a.1) (T a.1).adjoint
  norm_le := by
    rintro ⟨i, b⟩ x
    apply (ContinuousLinearMap.le_opNorm _ x).trans
    exact mul_le_of_le_one_left (norm_nonneg _) (by cases b <;> simpa using ht i)
  reverse := by
    rintro ⟨i, b⟩ x y
    cases b
    · exact (ContinuousLinearMap.adjoint_inner_left (T i) y x).symm
    exact ContinuousLinearMap.adjoint_inner_right (T i) x y

/-- A simultaneous unitary dilation of arbitrary contractions, with the
compression identity on the entire free group. -/
theorem exists_free_unitary_dilation (T : ι → E →L[ℂ] E) (ht : ∀ i, ‖T i‖ ≤ 1) :
    ∃ (F : Type (max u v)) (_ : NormedAddCommGroup F) (_ : InnerProductSpace ℂ F)
      (_ : CompleteSpace F) (j : E →ₗᵢ[ℂ] F) (π : FreeGroup ι →* F ≃ₗᵢ[ℂ] F),
      ∀ g x, j.toContinuousLinearMap.adjoint (π g (j x)) =
        (freeContractionsOfNormLE T ht).reduced g x := by
  let A := freeContractionsOfNormLE T ht
  exact ⟨A.kernel.Space, inferInstance, inferInstance, inferInstance, A.root,
    A.dilation, A.compress⟩

end TopologyByExample.Banach
