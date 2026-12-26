/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Positivity

/-!
# Density and weight bounds across universes

Density and weight agree for pseudometric spaces. As a consequence, an
embedding into a pseudometric space bounds the density of the domain.
For a continuous map with dense range the inequality goes the other way.
The two spaces may belong to different universes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u v

/-- Weight and density coincide for every pseudometric space. -/
theorem weight_eq_density (X : Type*) [PseudoMetricSpace X] : weight X = density X := by
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density X
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  let B (p : D × ℕ) := Metric.ball p.1.val (r p.2)
  refine le_antisymm ((weight_le_iff (aleph0_le_density _)).mpr
    ⟨range B, ?_, mk_range_le.trans ?_⟩) (density_le_weight X)
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨p, rfl⟩
      exact Metric.isOpen_ball
    intro x U hx ho
    obtain ⟨ε, he, hs⟩ := Metric.isOpen_iff.mp ho x hx
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos he)
    have hr : 0 < r n := by unfold r; positivity
    obtain ⟨y, hy, hxy⟩ := hd.exists_dist_lt x hr
    refine ⟨B (⟨y, hy⟩, n), mem_range_self _, Metric.mem_ball.mpr hxy, fun z hz ↦ hs ?_⟩
    exact Metric.mem_ball.mpr ((dist_triangle_right _ _ y).trans_lt
      ((add_lt_add ((Metric.mem_ball.mp hz).trans hn) (hxy.trans hn)).trans_eq (add_halves _)))
  rw [mk_prod, lift_uzero, mk_nat, lift_aleph0]
  exact (mul_le_mul' hc (aleph0_le_density X)).trans_eq (mul_eq_self (aleph0_le_density X))

section

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- Pulling a basis back along an inducing map cannot increase weight. -/
theorem lift_weight_le_of_isInducing (hf : IsInducing f) :
    lift.{v} (weight X) ≤ lift.{u} (weight Y) := by
  obtain ⟨B, hb, hc⟩ := exists_basis_mk_le_weight Y
  have h := lift_le.{v}.mpr (weight_le_of_isTopologicalBasis (hf.isTopologicalBasis hb))
  rw [lift_max, lift_aleph0] at h
  exact h.trans (max_le (by simpa using lift_le.{u}.mpr (aleph0_le_weight Y))
    (mk_image_le_lift.trans (lift_le.mpr hc)))

/-- A continuous map with dense range bounds the density of the target. -/
theorem lift_density_le_of_denseRange (hf : Continuous f) (hd : DenseRange f) :
    lift.{u} (density Y) ≤ lift.{v} (density X) := by
  obtain ⟨D, he, hc⟩ := exists_dense_mk_le_density X
  have h := lift_le.{u}.mpr (density_le_of_dense (hd.dense_image hf he))
  rw [lift_max, lift_aleph0] at h
  exact h.trans (max_le (by simpa using lift_le.{v}.mpr (aleph0_le_density X))
    (mk_image_le_lift.trans (lift_le.mpr hc)))

/-- Homeomorphism invariance of density across universes. -/
theorem lift_density_homeomorph (e : X ≃ₜ Y) :
    lift.{v} (density X) = lift.{u} (density Y) :=
  le_antisymm (lift_density_le_of_denseRange e.symm.continuous e.symm.surjective.denseRange)
    (lift_density_le_of_denseRange e.continuous e.surjective.denseRange)

end

/-- An embedding into a pseudometric space bounds the density of the domain. -/
theorem lift_density_le_of_isEmbedding {X : Type u} {Y : Type v} [TopologicalSpace X]
    [PseudoMetricSpace Y] {f : X → Y} (hf : IsEmbedding f) :
    lift.{v} (density X) ≤ lift.{u} (density Y) := by
  rw [← weight_eq_density]
  exact (lift_le.mpr (density_le_weight _)).trans (lift_weight_le_of_isInducing hf.isInducing)

end TopologyByExample.Cardinals
