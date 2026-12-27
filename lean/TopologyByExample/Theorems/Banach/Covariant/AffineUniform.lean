/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.BoundedAffine
public import Mathlib.Analysis.Normed.Lp.ProdLp
import Mathlib.Tactic.Linarith

/-!
# Uniform embeddings of affine groups

An embedding for which left translations are uniformly Lipschitz
induces the left uniformity. Apply this to the product of the vector
coordinate and a left-invariant metric embedding of the acting group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Topology WithLp
open scoped TopologyByExample.Banach.Semidirect

namespace TopologyByExample.Banach

variable {G E : Type*} [Group G] [TopologicalSpace G] [MetricSpace E]

/-- The metric induces the left uniformity, expressed using neighborhoods of one. -/
def InducesLeftUniformity (f : G → E) : Prop :=
  (∀ ε : ℝ, 0 < ε → ∃ U : Set G, IsOpen U ∧ 1 ∈ U ∧
    ∀ x y : G, x⁻¹ * y ∈ U → dist (f x) (f y) < ε) ∧
  (∀ U : Set G, IsOpen U → 1 ∈ U → ∃ δ : ℝ, 0 < δ ∧
    ∀ x y : G, dist (f x) (f y) < δ → x⁻¹ * y ∈ U)

/-- A common Lipschitz bound for left translations suffices. -/
theorem inducesLeftUniformity_of_lipschitz {f : G → E} (hf : IsEmbedding f)
    {C : ℝ} (hC : 0 < C) (h : ∀ g x y, dist (f (g * x)) (f (g * y)) ≤ C * dist (f x) (f y)) :
    InducesLeftUniformity f := by
  constructor
  · intro ε hε
    refine ⟨{x | dist (f 1) (f x) < ε / C},
      isOpen_lt (continuous_const.dist hf.continuous) continuous_const, ?_, ?_⟩
    · rw [Set.mem_ofPred_eq, dist_self]
      exact div_pos hε hC
    · intro x y hxy
      have he := h x 1 (x⁻¹ * y)
      rw [mul_one, mul_inv_cancel_left, mul_comm] at he
      exact he.trans_lt ((lt_div_iff₀ hC).mp hxy)
  · intro U ho hu
    have hm := ho.mem_nhds hu
    rw [hf.isInducing.nhds_eq_comap] at hm
    obtain ⟨s, hs, hs'⟩ := hm
    obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.mp hs
    refine ⟨ε / C, div_pos hε hC, fun x y hxy ↦ hs' (hb (Metric.mem_ball.mpr ?_))⟩
    have he := h x⁻¹ x y
    rw [inv_mul_cancel, mul_comm] at he
    rw [dist_comm]
    exact he.trans_lt ((lt_div_iff₀ hC).mp hxy)

namespace UniformlyBoundedAction

variable {K V : Type*} [NormedAddCommGroup K] [NormedSpace ℝ K]
  [NormedAddCommGroup V] (π : UniformlyBoundedAction G K) {f : G → V}

/-- Pair the translation coordinate with a metric embedding of the acting group. -/
def affineMap (f : G → V) (x : π.AffineGroup) : WithLp 2 (K × V) :=
  toLp 2 (x.left.toAdd, f x.right)

theorem isEmbedding_affineMap (hf : IsEmbedding f) : IsEmbedding (π.affineMap f) := by
  have hi : IsEmbedding (Multiplicative.toAdd : Multiplicative K → K) :=
    IsEmbedding.id (X := K)
  exact (homeomorphProd 2 K V).symm.isEmbedding.comp
    ((hi.prodMap hf).comp Semidirect.coordinates.isEmbedding)

omit [TopologicalSpace G] in
theorem dist_affineMap_mul_le (hf : ∀ g x y, dist (f (g * x)) (f (g * y)) = dist (f x) (f y))
    (g x y : π.AffineGroup) : dist (π.affineMap f (g * x)) (π.affineMap f (g * y)) ≤
      max π.bound 1 * dist (π.affineMap f x) (π.affineMap f y) := by
  let C := max π.bound 1
  have hc : 1 ≤ C := le_max_right _ _
  have hx : ‖(g * x).left.toAdd - (g * y).left.toAdd‖ ≤ C * ‖x.left.toAdd - y.left.toAdd‖ := by
    change ‖g.left.toAdd + π.act g.right x.left.toAdd -
      (g.left.toAdd + π.act g.right y.left.toAdd)‖ ≤ _
    rw [add_sub_add_left_eq_sub, ← map_sub]
    exact (π.norm_act_le ..).trans (mul_le_mul_of_nonneg_right (le_max_left ..) (norm_nonneg _))
  have hy : ‖f (g * x).right - f (g * y).right‖ ≤ C * ‖f x.right - f y.right‖ := by
    rw [← dist_eq_norm, ← dist_eq_norm, SemidirectProduct.mul_right,
      SemidirectProduct.mul_right, hf]
    exact le_mul_of_one_le_left dist_nonneg hc
  apply le_of_sq_le_sq _ (by positivity)
  simp only [dist_eq_norm, prod_norm_sq_eq_of_L2, sub_fst, sub_snd, affineMap,
    toLp_fst, toLp_snd, mul_pow, mul_add]
  exact add_le_add (by rw [← mul_pow]; exact pow_le_pow_left₀ (norm_nonneg _) hx 2)
    (by rw [← mul_pow]; exact pow_le_pow_left₀ (norm_nonneg _) hy 2)

/-- Affine groups inherit a uniform embedding from an invariant metric embedding. -/
theorem inducesLeftUniformity_affineMap (hf : IsEmbedding f)
    (hi : ∀ g x y, dist (f (g * x)) (f (g * y)) = dist (f x) (f y)) :
    InducesLeftUniformity (π.affineMap f) :=
  inducesLeftUniformity_of_lipschitz (π.isEmbedding_affineMap hf)
    (lt_of_lt_of_le zero_lt_one (le_max_right ..)) (π.dist_affineMap_mul_le hi)

end UniformlyBoundedAction

end TopologyByExample.Banach
