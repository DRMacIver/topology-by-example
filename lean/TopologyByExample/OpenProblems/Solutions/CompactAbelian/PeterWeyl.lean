/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.Defs
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.L2ConvolutionCompact
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.CommonEigen
public import Mathlib.MeasureTheory.Measure.Haar.Basic

/-!
# Characters separate the points of a compact Hausdorff abelian group

This is the abelian case of the Peter–Weyl theorem (Peter and Weyl, 1927): on a compact
Hausdorff abelian topological group `G`, every `g ≠ 1` is moved by a continuous homomorphism
`G → Circle` (`charsSeparate_of_compact`). We follow the standard textbook argument through
compact convolution operators (found, for example, in the books of Hewitt and Ross and of
Folland on abstract harmonic analysis, which were not consulted for this file), in our own
arrangement:

* Fix a Haar measure `μ` on `G` (finite, left invariant, positive on nonempty open sets) and a
  continuous bump `k` with `k 1 ≠ 0` such that `k z` and `k (g * z)` are never both nonzero.
* On `L²(μ)` the operator `S = T† T`, for the convolution operator `T` with kernel `k`, is
  compact and self-adjoint and commutes with every translation `L a`; and `L g` moves a vector
  of the range of `S` (file `L2ConvolutionCompact`).
* By the spectral theorem (file `CommonEigen`) there is a common eigenvector `v` of `S`, with
  eigenvalue `m ≠ 0`, and of every `L a`, with eigenvalue `c a`, such that `c g ≠ 1`.
* The continuous function `ψ x = ⟪φ x, v⟫` representing `T v` is not identically zero and
  satisfies `ψ (a * x) = c a * ψ x`. Hence `c a = ψ (a * x₀) / ψ x₀` for a point `x₀` with
  `ψ x₀ ≠ 0`, so `c` is continuous and multiplicative, and `‖c a‖ = 1` because `L a` is an
  isometry. Thus `c` is a continuous character with `c g ≠ 1`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open MeasureTheory

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

/-- A nonzero continuous function `ψ` with `ψ (a * x) = c a * ψ x` and `‖c a‖ = 1` makes `c` a
continuous character. -/
theorem exists_char_of_eigenfunction {G : Type*} [CommGroup G] [TopologicalSpace G]
    [ContinuousMul G]
    (ψ : C(G, ℂ)) {x₀ : G} (hx₀ : ψ x₀ ≠ 0) (c : G → ℂ) (hc : ∀ a x, ψ (a * x) = c a * ψ x)
    (hnorm : ∀ a, ‖c a‖ = 1) : ∃ χ : ContinuousMonoidHom G Circle, ∀ a, (χ a : ℂ) = c a := by
  have hceq : c = fun a => ψ (a * x₀) / ψ x₀ :=
    funext fun a => by rw [hc, mul_div_cancel_right₀ _ hx₀]
  have hcont : Continuous c := by
    rw [hceq]
    exact (ψ.continuous.comp (continuous_id.mul continuous_const)).div_const _
  have hmul : ∀ a b, c (a * b) = c a * c b := by
    intro a b
    have h := hc (a * b) x₀
    rw [mul_assoc, hc, hc, ← mul_assoc] at h
    exact (mul_right_cancel₀ hx₀ h).symm
  have hone : c 1 = 1 := mul_right_cancel₀ hx₀ (by rw [← hc, one_mul, one_mul])
  refine ⟨{ toFun := fun a => ⟨c a, mem_sphere_zero_iff_norm.2 (hnorm a)⟩
            map_one' := Circle.ext hone
            map_mul' := fun a b => Circle.ext (hmul a b)
            continuous_toFun := hcont.subtype_mk _ }, fun a => rfl⟩

/-- **Peter–Weyl theorem, abelian case.** The continuous characters of a compact Hausdorff
abelian topological group separate its points. -/
theorem charsSeparate_of_compact (G : Type*) [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] [T2Space G] : CharsSeparate G := by
  intro g hg
  borelize G
  let μ : Measure G := Measure.haar
  obtain ⟨k, hk1, hkg⟩ := exists_bump hg
  obtain ⟨y, hy, hne⟩ := exists_mem_range_convSq_ne μ hk1 hkg
  obtain ⟨m, v, c, hm, hv, hSv, hLv, hcg⟩ :=
    exists_common_eigenvector (convSq μ k) (isCompactOperator_convSq μ k)
      (isSymmetric_convSq μ k) (translOp μ) (norm_translOp μ) (translOp_comm μ)
      (convSq_comp_translOp μ k) hy hne
  set ψ := evalCLM (kernelVec μ k) v with hψdef
  have hTv : convOp μ k v ≠ 0 := by
    intro h
    apply hv
    have : m • v = 0 := by
      rw [← hSv, convSq, ContinuousLinearMap.comp_apply, h, map_zero]
    exact (smul_eq_zero.mp this).resolve_left hm
  have hψ : ψ ≠ 0 := by
    intro h
    apply hTv
    rw [convOp_apply, ← hψdef, h, map_zero]
  obtain ⟨x₀, hx₀⟩ : ∃ x₀, ψ x₀ ≠ 0 := by
    by_contra! h
    exact hψ (ContinuousMap.ext h)
  have hc : ∀ a x, ψ (a * x) = c a * ψ x := by
    intro a x
    simp only [ψ, evalCLM_apply]
    rw [inner_kernelVec_mul, hLv, inner_smul_right]
  have hnorm : ∀ a, ‖c a‖ = 1 := by
    intro a
    have h := norm_translOp μ a v
    rw [hLv, norm_smul] at h
    exact mul_right_cancel₀ (norm_ne_zero_iff.mpr hv) (h.trans (one_mul _).symm)
  obtain ⟨χ, hχ⟩ := exists_char_of_eigenfunction ψ hx₀ c hc hnorm
  exact ⟨χ, fun h => hcg (by rw [← hχ, h, Circle.coe_one])⟩

/-- Continuous characters separate the points of every compact Hausdorff abelian group. -/
theorem compactAbelianCharsSeparate : CompactAbelianCharsSeparate :=
  fun K _ _ hK hc ht => @charsSeparate_of_compact K _ _ hK hc ht

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
