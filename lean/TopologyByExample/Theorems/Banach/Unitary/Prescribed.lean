/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Quotient
import TopologyByExample.Theorems.Banach.ClosedHom
import TopologyByExample.Theorems.Banach.JointQuotient
import TopologyByExample.Theorems.Banach.Unitary.Polish
import Mathlib.Analysis.InnerProductSpace.ProdL2
import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# Unitary quotients on a prescribed Hilbert space

A separable complex Hilbert space embeds isometrically in any
infinite-dimensional one. Extending unitary operators by the identity on the
orthogonal complement embeds the unitary groups. A closed subgroup of the
first group is completely metrizable, so its image is closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function TopologicalSpace
open scoped TopologyByExample.Banach.Oscillation.Strong

namespace TopologyByExample.Banach

variable {E H : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
  [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

omit [CompleteSpace E] in
private theorem countable_of_orthonormal [SeparableSpace E] {ι : Type*} {v : ι → E}
    (hv : Orthonormal ℂ v) : Countable ι := by
  refine Pairwise.countable_of_isOpen_disjoint (s := fun i ↦ Metric.ball (v i) (1 / 2))
    (fun i j hij ↦ Metric.ball_disjoint_ball ?_) (fun _ ↦ Metric.isOpen_ball)
    (fun i ↦ ⟨v i, Metric.mem_ball_self (by norm_num)⟩)
  have h := norm_sub_sq (𝕜 := ℂ) (v i) (v j)
  rw [hv.2 hij, hv.1 i, hv.1 j] at h
  rw [dist_eq_norm]
  norm_num at h ⊢
  nlinarith [norm_nonneg (v i - v j)]

private theorem exists_isometry [SeparableSpace E] (hH : ¬ FiniteDimensional ℂ H) :
    Nonempty (E →ₗᵢ[ℂ] H) := by
  obtain ⟨s, b, -⟩ := exists_hilbertBasis ℂ E
  obtain ⟨t, c, hc⟩ := exists_hilbertBasis ℂ H
  have : Countable s := countable_of_orthonormal b.orthonormal
  have : Infinite t := by
    by_contra hf
    have : Finite t := not_infinite_iff_finite.mp hf
    have := Fintype.ofFinite t
    exact hH (Module.Basis.finiteDimensional_of_finite c.toOrthonormalBasis.toBasis)
  obtain ⟨f, hf⟩ := exists_injective_nat s
  let g := Infinite.natEmbedding t ∘ f
  have hg : Injective g := (Infinite.natEmbedding t).injective.comp hf
  exact ⟨(c.orthonormal.comp g hg).orthogonalFamily.linearIsometry.comp
    b.repr.toLinearIsometry⟩

/-- Extend by the identity on the orthogonal complement of the range. -/
private noncomputable def extend (J : E →ₗᵢ[ℂ] H) : (E ≃ₗᵢ[ℂ] E) →* (H ≃ₗᵢ[ℂ] H) :=
  have : CompleteSpace J.range := J.isometry.isUniformInducing.isComplete_range.completeSpace_coe
  let D := J.range.orthogonalDecomposition
  { toFun u := D.trans ((((J.equivRange.symm.trans u).trans J.equivRange).withLpProdCongr 2
      (.refl ℂ J.rangeᗮ)).trans D.symm)
    map_one' := by
      ext x
      have h : WithLp.toLp 2 ((D x).fst, (D x).snd) = D x := rfl
      simp [h]
    map_mul' u v := by ext x; simp }

omit [CompleteSpace H] in
private theorem extend_apply (J : E →ₗᵢ[ℂ] H) (u : E ≃ₗᵢ[ℂ] E) (x : E) :
    extend J u (J x) = J (u x) := by
  have : CompleteSpace J.range := J.isometry.isUniformInducing.isComplete_range.completeSpace_coe
  let D := J.range.orthogonalDecomposition
  have hD (y : E) : D (J y) = WithLp.toLp 2 (J.equivRange y, 0) := by
    simp only [D, Submodule.orthogonalDecomposition_apply]
    congr 2
    · exact Submodule.orthogonalProjectionOnto_mem_subspace_eq_self (J.equivRange y)
    · exact Submodule.orthogonalProjectionOnto_orthogonal_apply_eq_zero (J.equivRange y).property
  apply D.injective
  change D (D.symm _) = _
  rw [D.apply_symm_apply, hD]
  change WithLp.toLp 2 (J.equivRange (u (J.equivRange.symm (D (J x)).fst)), (D (J x)).snd) = _
  rw [hD]
  simp

omit [CompleteSpace H] in
private theorem extend_embedding (J : E →ₗᵢ[ℂ] H) : IsEmbedding (extend J) := by
  have hc : Continuous (extend J) := by
    refine Oscillation.Strong.continuous_iff.mpr fun x ↦ ?_
    have : CompleteSpace J.range :=
      J.isometry.isUniformInducing.isComplete_range.completeSpace_coe
    let D := J.range.orthogonalDecomposition
    change Continuous fun u : E ≃ₗᵢ[ℂ] E ↦
      D.symm (WithLp.toLp 2 (J.equivRange (u (J.equivRange.symm (D x).fst)), (D x).snd))
    exact D.symm.continuous.comp ((WithLp.prod_continuous_toLp 2 _ _).comp
      ((J.equivRange.continuous.comp (Oscillation.Strong.continuous_eval _)).prodMk
        continuous_const))
  have hv : Continuous fun (u : H ≃ₗᵢ[ℂ] H) (x : E) ↦ u (J x) :=
    continuous_pi fun x ↦ Oscillation.Strong.continuous_eval (J x)
  refine .of_comp hc hv ?_
  have h : (fun (u : H ≃ₗᵢ[ℂ] H) (x : E) ↦ u (J x)) ∘ extend J =
      Pi.map (fun _ ↦ J) ∘ fun u : E ≃ₗᵢ[ℂ] E ↦ (⇑u : E → E) := by
    ext u x
    exact extend_apply J u x
  rw [h]
  exact (IsEmbedding.piMap fun _ ↦ J.isometry.isEmbedding).comp
    Oscillation.Strong.evaluation_embedding

/-- Every Polish group is a topological quotient of a closed subgroup of the
strong unitary group of any prescribed infinite-dimensional complex Hilbert space. -/
theorem exists_closed_unitary_quotient_prescribed (G : Type*) [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [PolishSpace G] (hH : ¬ FiniteDimensional ℂ H) :
    ∃ (S : Subgroup (H ≃ₗᵢ[ℂ] H)) (p : S →* G),
      IsClosed (S : Set (H ≃ₗᵢ[ℂ] H)) ∧ Continuous p ∧ IsOpenMap p ∧ Surjective p := by
  obtain ⟨E, _, _, _, _, S, p, hS, hc, ho, hs⟩ := exists_closed_unitary_quotient G
  obtain ⟨J⟩ := exists_isometry (E := E) hH
  have : IsCompletelyMetrizableSpace S := hS.isCompletelyMetrizableSpace
  let f := (extend J).comp S.subtype
  have he : IsEmbedding f := (extend_embedding J).comp .subtypeVal
  obtain ⟨e, ce, oe⟩ := range_equivalence f he
  exact ⟨f.range, p.comp e.toMonoidHom, (closedEmbedding_of_embedding _ he).isClosed_range,
    hc.comp ce, ho.comp oe, hs.comp e.surjective⟩

end TopologyByExample.Banach
