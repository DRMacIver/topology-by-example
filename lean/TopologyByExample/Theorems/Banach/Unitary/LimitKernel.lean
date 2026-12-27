/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Generators
public import Mathlib.Analysis.InnerProductSpace.GramMatrix

/-!
# A cyclic representation from the stabilized coefficients

Every finite principal submatrix is a Gram matrix at one of the
finite stages. Complete the kernel space and use left translation.
The countable family of kernel vectors spans a dense subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.FreeStage

open FreeGroup hiding map_inv map_mul map_one

universe u v w z

open TopologyByExample.Banach.Unitary TopologicalSpace

variable {G : Type w} [Group G] [MetricSpace G] {n k : ℕ}
  [SeparableSpace G] [IsTopologicalGroup G] [IsIsometricSMul G G]

variable (G)

open scoped ComplexOrder

/-- Positive definite kernel of the limiting representation. -/
def kernel : PositiveKernel Γ where
  gram := Matrix.of fun x y ↦ coeff G (x⁻¹ * y)
  positive := by
    apply Matrix.posSemidef_iff_submatrix_finset.mpr
    intro s
    obtain ⟨n, hn⟩ := (s.eventually_all.mpr (fun x _ ↦ eventually_level x)).exists
    let S := run G n
    convert Matrix.posSemidef_gram ℂ (fun x : s ↦ S.π x S.v) using 1
    ext x y : 1
    change coeff G ((x : Γ)⁻¹ * y) = _
    rw [coeff_eq G ((level n).mul_mem ((level n).inv_mem (hn _ x.property))
      (hn _ y.property)), Stage.coeff_pair]
    rfl

theorem inner_kernel (x y : Γ) :
    ⟪(kernel G).vector x, (kernel G).vector y⟫_ℂ = coeff G (x⁻¹ * y) :=
  (kernel G).inner_vector x y

theorem norm_kernel (x : Γ) : ‖(kernel G).vector x‖ = 1 := by
  rw [norm_eq_sqrt_re_inner (𝕜 := ℂ), inner_kernel, inv_mul_cancel, coeff_one]
  simp

/-- Unitary representation on the cyclic Hilbert space. -/
def action : Γ →* (kernel G).Space ≃ₗᵢ[ℂ] (kernel G).Space :=
  (kernel G).representation (· * ·) one_mul mul_assoc fun g x y ↦ by
    change coeff G ((g * x)⁻¹ * (g * y)) = coeff G (x⁻¹ * y)
    simp [mul_assoc]

theorem action_vector (g x : Γ) : action G g ((kernel G).vector x) = (kernel G).vector (g * x) :=
  PositiveKernel.representation_vector ..

theorem action_coeff (g : Γ) :
    ⟪(kernel G).vector 1, action G g ((kernel G).vector 1)⟫_ℂ = coeff G g := by
  rw [action_vector, inner_kernel, inv_one, one_mul, mul_one]

theorem action_generator (k i : ℕ) {w : Γ} (hw : w ∈ train k) :
    ⟪(kernel G).vector w, action G (generator k i) ((kernel G).vector w)⟫_ℂ = (factor k : ℂ) := by
  rw [action_vector, inner_kernel, generator_trained G k i hw]

end TopologyByExample.Banach.FreeStage
