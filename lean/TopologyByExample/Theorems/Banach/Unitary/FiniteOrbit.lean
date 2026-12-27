/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Vanishing
public import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Finite-rank tests on a unitary orbit

Vanishing of the diagonal coefficient makes the orbit weakly null
at infinity inside its algebraic span. Symmetric finite-rank tests
whose ranges lie in this span send the orbit to zero in norm.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.Unitary

universe u v w z

variable {D : Type u} [Group D] {S : Subgroup D}
  {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  {π : D →* E ≃ₗᵢ[ℂ] E} {v : E}

/-- For a family in a finite-dimensional subspace it suffices to
test convergence to zero against vectors in that subspace. -/
theorem tendsto_zero_of_inner_finite {α : Type*} {l : Filter α} {x : α → E}
    {W : Submodule ℂ E} [FiniteDimensional ℂ W]
    (hm : ∀ a, x a ∈ W) (ht : ∀ b ∈ W, Tendsto (fun a ↦ ⟪b, x a⟫_ℂ) l (𝓝 0)) :
    Tendsto x l (𝓝 0) := by
  let e := stdOrthonormalBasis ℂ W
  let y (a : α) : W := ⟨x a, hm a⟩
  have hy : Tendsto y l (𝓝 0) := by
    have h (i : Fin (Module.finrank ℂ W)) :
        Tendsto (fun a ↦ ⟪e i, y a⟫_ℂ • e i) l (𝓝 ((0 : ℂ) • e i)) :=
      (ht (e i) (e i).property).smul_const _
    simpa only [e.sum_repr', zero_smul, Finset.sum_const_zero] using
      tendsto_finsetSum Finset.univ fun i _ ↦ h i
  exact (continuous_subtypeVal.tendsto _).comp hy

/-- A symmetric test with finite-dimensional image in the cyclic span. -/
structure FiniteTest (S : Subgroup D) (π : D →* E ≃ₗᵢ[ℂ] E) (v : E) where
  /-- The operator used for the test. -/
  op : E →L[ℂ] E
  symm : ∀ x y, ⟪op x, y⟫_ℂ = ⟪x, op y⟫_ℂ
  finite : ∃ W : Submodule ℂ E, FiniteDimensional ℂ W ∧
    W ≤ orbitSpan S π v ∧ ∀ x, op x ∈ W

namespace FiniteTest

/-- The image of every cyclic orbit tends to zero. -/
theorem tendsto (T : FiniteTest S π v) (h : Vanishes S π v) {x : E} (hx : x ∈ orbitSpan S π v) :
    Tendsto (fun g ↦ T.op (π g x)) (away S) (𝓝 0) := by
  obtain ⟨W, hf, hw, hm⟩ := T.finite
  refine tendsto_zero_of_inner_finite (W := W) (fun g ↦ hm _) fun b _ ↦ ?_
  simp only [← T.symm]
  exact h.pair (hw (hm b)) hx

theorem finite_large (T : FiniteTest S π v) (h : Vanishes S π v)
    {x : E} (hx : x ∈ orbitSpan S π v) {ε : ℝ} (he : 0 < ε) :
    {g ∈ S | ε ≤ ‖T.op (π g x)‖}.Finite :=
  away_finite (T.tendsto h hx) he

theorem mem (T : FiniteTest S π v) (x : E) : T.op x ∈ orbitSpan S π v := by
  obtain ⟨_, _, h, hm⟩ := T.finite
  exact h (hm x)

/-- The orthogonal projection onto the span of finitely many orbit vectors. -/
def projection (F : Finset D) (hF : (F : Set D) ⊆ S) : FiniteTest S π v := by
  let W := Submodule.span ℂ ((fun g ↦ π g v) '' (F : Set D))
  have hf : FiniteDimensional ℂ W := FiniteDimensional.span_of_finite ℂ (F.finite_toSet.image _)
  exact ⟨W.starProjection, W.inner_starProjection_left_eq_right,
    W, hf, Submodule.span_mono (image_mono hF), W.starProjection_apply_mem⟩

theorem projection_eq (F : Finset D) (hF : (F : Set D) ⊆ S) {g : D} (hg : g ∈ F) :
    (projection (π := π) (v := v) F hF).op (π g v) = π g v := by
  have : FiniteDimensional ℂ (Submodule.span ℂ ((fun g ↦ π g v) '' (F : Set D))) :=
    FiniteDimensional.span_of_finite ℂ (F.finite_toSet.image _)
  exact Submodule.starProjection_eq_self_iff.mpr (Submodule.subset_span ⟨g, hg, rfl⟩)

theorem projection_norm (F : Finset D) (hF : (F : Set D) ⊆ S) (x : E) :
    ‖(projection (π := π) (v := v) F hF).op x‖ ≤ ‖x‖ := by
  have : FiniteDimensional ℂ (Submodule.span ℂ ((fun g ↦ π g v) '' (F : Set D))) :=
    FiniteDimensional.span_of_finite ℂ (F.finite_toSet.image _)
  exact Submodule.norm_starProjection_apply_le _ _

end FiniteTest

end TopologyByExample.Banach.Unitary
