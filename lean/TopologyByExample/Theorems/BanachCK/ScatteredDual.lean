/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.AtomicChains
public import TopologyByExample.Theorems.Disconnectedness
import Mathlib.Order.Zorn

/-!
# The dual of the continuous functions on a scattered compactum

Every bounded linear functional on `C(K, ℝ)`, for `K` compact Hausdorff
and scattered, is a unique absolutely summable combination of point
evaluations. Its norm is the sum of the absolute values of its weights.

The proof takes a maximal open set on which an atomic representation holds.
The complement cannot have an isolated point, since one could then add
just that point and keep the representation atomic. No metrizability or
bound on the Cantor–Bendixson rank is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BanachCK

variable (K : Type*) [TopologicalSpace K] [CompactSpace K] [T2Space K] [ScatteredSpace K]

/-- Every bounded functional on a scattered compactum is atomic. -/
theorem surjective_atomicEmbedding : Function.Surjective (atomicEmbedding K) := by
  intro L
  let P := {U : Set K | IsOpen U ∧ ∃ w, RepresentsOn L U w}
  have hempty : ∅ ∈ P := by
    refine ⟨isOpen_empty, 0, fun f hf ↦ ?_⟩
    have he : f = 0 := ContinuousMap.ext fun x ↦ hf x (notMem_empty x)
    rw [he, map_zero, map_zero]
  have hchain (C : Set (Set K)) (hc : C ⊆ P) (hd : IsChain (· ⊆ ·) C) (hn : C.Nonempty) :
      ∃ U ∈ P, ∀ V ∈ C, V ⊆ U := by
    have ho (U) (hu : U ∈ C) : IsOpen U := (hc hu).1
    exact ⟨⋃₀ C, ⟨isOpen_sUnion ho, exists_representsOn_sUnion hn ho hd.directedOn
      (fun _ hu ↦ (hc hu).2)⟩, fun _ hu ↦ subset_sUnion_of_mem hu⟩
  obtain ⟨U, -, ⟨ho, w, hw⟩, hm⟩ := zorn_subset_nonempty P hchain ∅ hempty
  have hu : U = univ := by
    by_contra h
    obtain ⟨x, hx, V, hv, hsub⟩ := ScatteredSpace.exists_isolated
      (nonempty_compl.mpr h)
    have hu' : IsOpen (insert x U) := by
      refine isOpen_iff_mem_nhds.mpr ?_
      rintro y (hy | hy)
      · subst y
        refine Filter.mem_of_superset hv fun z hz ↦ ?_
        by_cases hu : z ∈ U
        · exact Or.inr hu
        exact Or.inl (hsub ⟨hz, hu⟩)
      exact Filter.mem_of_superset (ho.mem_nhds hy) (subset_insert x U)
    exact hx (hm (show insert x U ∈ P from ⟨hu', hw.exists_insert hu'⟩)
      (subset_insert x U) (mem_insert x U))
  subst U
  exact ⟨w, ContinuousLinearMap.ext fun f ↦ (hw f fun x hn ↦ (hn (mem_univ x)).elim).symm⟩

/-- Isometric identification of the dual with the absolutely summable
families indexed by the points. -/
def dualEquivL1 : (C(K, ℝ) →L[ℝ] ℝ) ≃ₗᵢ[ℝ] lp (fun _ : K ↦ ℝ) 1 :=
  (LinearIsometryEquiv.ofSurjective (atomicEmbedding K) (surjective_atomicEmbedding K)).symm

variable {K}

/-- The inverse map evaluates a continuous function against the weights. -/
@[simp]
theorem dualEquivL1_symm_apply (w : lp (fun _ : K ↦ ℝ) 1) (f : C(K, ℝ)) :
    (dualEquivL1 K).symm w f = ∑' x, w x * f x := rfl

/-- Evaluate a bounded linear functional using its atomic decomposition. -/
theorem dual_eq_tsum (L : C(K, ℝ) →L[ℝ] ℝ) (f : C(K, ℝ)) :
    L f = ∑' x, dualEquivL1 K L x * f x := by
  rw [← dualEquivL1_symm_apply, LinearIsometryEquiv.symm_apply_apply]

/-- The norm of a bounded functional is the total absolute mass. -/
theorem dual_norm_eq_tsum (L : C(K, ℝ) →L[ℝ] ℝ) :
    ‖L‖ = ∑' x, |dualEquivL1 K L x| := by
  have h := lp.norm_eq_tsum_rpow (by simp) (dualEquivL1 K L)
  simpa [Real.norm_eq_abs] using h

/-- Each bounded linear functional has at most countably many nonzero weights. -/
theorem countable_support_dual (L : C(K, ℝ) →L[ℝ] ℝ) :
    {x : K | dualEquivL1 K L x ≠ 0}.Countable :=
  (summable_abs_l1 (dualEquivL1 K L)).countable_support.mono
    fun _ hx ↦ abs_ne_zero.mpr hx

/-- Each bounded linear functional is determined by values on a countable subset. -/
theorem exists_countable_support (L : C(K, ℝ) →L[ℝ] ℝ) :
    ∃ s : Set K, s.Countable ∧ ∀ f g : C(K, ℝ), EqOn f g s → L f = L g := by
  refine ⟨_, countable_support_dual L, fun f g he ↦ ?_⟩
  rw [dual_eq_tsum L f, dual_eq_tsum L g]
  refine tsum_congr fun x ↦ ?_
  by_cases hx : dualEquivL1 K L x = 0
  · rw [hx, zero_mul, zero_mul]
  rw [he hx]

end TopologyByExample.BanachCK
