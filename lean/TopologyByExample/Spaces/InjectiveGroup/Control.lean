/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Weight
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Uniformly small penalties dominating subspace distances

A map of diameter at most one on a uniform subspace is dominated by a
pseudometric on the ambient space that is small on entourages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

open scoped Uniformity SetRel NNReal

noncomputable section

variable {X : Type*} [UniformSpace X] {Y : Type*} [PseudoMetricSpace Y] {A : Set X}

/-- A pseudometric used to weight the observations of a subspace map. -/
structure Control (f : A → Y) where
  /-- The penalty. -/
  cost : X → X → ℝ
  /-- No penalty at a given point. -/
  self : ∀ x, cost x x = 0
  /-- Symmetry. -/
  symm : ∀ x y, cost x y = cost y x
  /-- Nonnegativity. -/
  nonneg : ∀ x y, 0 ≤ cost x y
  /-- Triangle inequality. -/
  triangle : ∀ x y z, cost x z ≤ cost x y + cost y z
  /-- Domination of subspace distances. -/
  dom : ∀ a b : A, dist (f a) (f b) ≤ cost a b
  /-- Entourage control. -/
  small : ∀ ε > 0, ∀ᶠ p in 𝓤 X, cost p.1 p.2 < ε

theorem exists_control {f : A → Y} (hf : UniformContinuous f)
    (hb : ∀ a b, dist (f a) (f b) ≤ 1) : Nonempty (Control f) := by
  obtain ⟨c⟩ := exists_chain hf hb
  let M := PseudoMetricSpace.ofPreNNDist c.weight c.weight_self c.weight_comm
  let D : X → X → ℝ := @dist X M.toDist
  have hD (x y : X) : D x y ≤ c.weight x y :=
    PseudoMetricSpace.dist_ofPreNNDist_le _ _ _ _ _
  have hw (x y : X) : (c.weight x y : ℝ) ≤ 2 * D x y :=
    PseudoMetricSpace.le_two_mul_dist_ofPreNNDist _ _ _ c.triple_weight x y
  refine ⟨fun x y ↦ 2 * D x y, ?_, ?_, ?_, ?_, fun a b ↦ (c.dist_le_weight a b).trans
    (hw _ _), ?_⟩
  · exact fun x ↦ by simp [D]
  · exact fun x y ↦ congrArg (2 * ·) (dist_comm _ _)
  · exact fun x y ↦ mul_nonneg zero_le_two dist_nonneg
  · exact fun x y z ↦ (mul_le_mul_of_nonneg_left (dist_triangle x y z) zero_le_two).trans_eq
      (mul_add _ _ _)
  · intro ε hε
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (half_pos hε) (one_half_lt_one : (1 / 2 : ℝ) < 1)
    filter_upwards [c.mem n] with p hp
    have hl : (c.weight p.1 p.2 : ℝ) ≤ (1 / 2 : ℝ) ^ n := by
      simpa only [NNReal.coe_pow, NNReal.coe_div, NNReal.coe_one, NNReal.coe_two] using
        NNReal.coe_le_coe.mpr (c.weight_le hp)
    exact (lt_div_iff₀' zero_lt_two).mp ((hD _ _).trans_lt (hl.trans_lt hn))

end
end TopologyByExample.InjectiveGroup
