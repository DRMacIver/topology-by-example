/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Topology.Instances.Matrix
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Compactness.Compact
import all TopologyByExample.OpenProblems.Solutions.TbeOp0322.PeterWeyl

/-!
# Finite unitary representations separating points

Use Deklan Webster's Peter–Weyl argument from TBE-OP-0322 up to the invariant
finite-dimensional subspace. In an orthonormal basis of this space, the
restrictions of the left translations are unitary matrices whose coefficients
depend continuously on the group element.

This adaptation was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.ClosedEmbedding

open TbeOp0322 MeasureTheory Module ContinuousLinearMap
open scoped ComplexInnerProductSpace

private theorem restrict_unitary {K E : Type} [Group K] [TopologicalSpace K]
    [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (π : K →* (E →L[ℂ] E)) (hc : ∀ v, Continuous fun a ↦ π a v)
    (hn : ∀ a v, ‖π a v‖ = ‖v‖) (V : Submodule ℂ E) [FiniteDimensional ℂ V]
    (hi : ∀ a, ∀ u ∈ V, π a u ∈ V)
    (x : K) {u : E} (hu : u ∈ V) (hm : π x u ≠ u) :
    ∃ (n : ℕ) (ρ : K →* Matrix.unitaryGroup (Fin n) ℂ), Continuous ρ ∧ ρ x ≠ 1 := by
  let f : K →* (V →ₗ[ℂ] V) :=
    { toFun := fun a ↦ ((π a).restrict (hi a)).toLinearMap
      map_one' := by
        ext v : 1
        apply Subtype.ext
        change π 1 v.val = v.val
        rw [map_one, one_apply_eq_self]
      map_mul' := by
        intro a b
        ext v : 1
        apply Subtype.ext
        change π (a * b) v.val = π a (π b v.val)
        rw [map_mul, mul_apply_eq_comp] }
  let b := stdOrthonormalBasis ℂ V
  let M := LinearMap.toMatrixOrthonormal b
  have unit (a : K) : M (f a) ∈ Matrix.unitaryGroup (Fin (finrank ℂ V)) ℂ := by
    let e : V ≃ₗᵢ[ℂ] V :=
      { toLinearMap := f a
        invFun := f a⁻¹
        left_inv := fun v ↦ by simp [← mul_apply_eq_comp, ← map_mul]
        right_inv := fun v ↦ by simp [← mul_apply_eq_comp, ← map_mul]
        norm_map' := fun v ↦ hn a v.val }
    exact e.toMatrix_mem_unitaryGroup b b
  let ρ : K →* Matrix.unitaryGroup (Fin (finrank ℂ V)) ℂ :=
    { toFun := fun a ↦ ⟨M (f a), unit a⟩
      map_one' := Subtype.ext (by change M (f 1) = 1; rw [map_one, map_one])
      map_mul' := fun a c ↦ Subtype.ext (by
        change M (f (a * c)) = M (f a) * M (f c)
        rw [map_mul, map_mul]) }
  refine ⟨_, ρ, Continuous.subtype_mk (continuous_matrix fun i j ↦ ?_) _, ?_⟩
  · change Continuous fun a ↦ LinearMap.toMatrixOrthonormal b (f a) i j
    simp only [LinearMap.toMatrixOrthonormal_apply_apply]
    exact continuous_const.inner ((hc (b j).val).subtype_mk _)
  intro he
  have h : M (f x) = 1 := congrArg Subtype.val he
  have hf := M.injective (h.trans (map_one M).symm)
  exact hm (congrArg Subtype.val (DFunLike.congr_fun hf (⟨u, hu⟩ : V)))

/-- Every nonidentity element of a compact Hausdorff group is detected by
a finite-dimensional continuous unitary representation. -/
public theorem unitary_detector {K : Type} [Group K] [TopologicalSpace K]
    [IsTopologicalGroup K] [CompactSpace K] [T2Space K] (x : K) (hx : x ≠ 1) :
    ∃ (n : ℕ) (ρ : K →* Matrix.unitaryGroup (Fin n) ℂ), Continuous ρ ∧ ρ x ≠ 1 := by
  let : MeasurableSpace K := borel K
  have : BorelSpace K := ⟨rfl⟩
  let μ : Measure K := Measure.haar
  obtain ⟨v, hv⟩ := moved_regular μ x hx
  obtain ⟨T, hc, hs, hn, ht⟩ := compact_commutant μ _ (sub_ne_zero.mpr hv)
  obtain ⟨V, _, hi, u, hu, hm⟩ := moved_space (translation μ) (translation_star μ)
    T hc hs ht x v hn
  exact restrict_unitary (translation μ) (continuous_translation μ) (translation_norm μ)
    V hi x hu hm

end TopologyByExample.OpenProblems.Solutions.ClosedEmbedding
