/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ContinuousMapUpper
public import TopologyByExample.Cardinals.MetricDensity
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Analysis.Normed.Module.RCLike.Basic

/-!
# Density of spaces of continuous functions

For nonempty compact Hausdorff K and a nontrivial real normed space E,
the density of C(K,E) equals the maximum of the weight of K and the
density of E. A dense set of maps gives a basis on K by approximation of
Urysohn functions. Evaluation at a single point gives the other lower bound.
For real functions the density equals the weight even on the empty domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.Cardinals

universe u v

variable {K : Type u} [TopologicalSpace K] [CompactSpace K]

/-- For nonempty K, evaluation onto the codomain bounds the density from below. -/
theorem density_le_density_continuousMap (K : Type u) [TopologicalSpace K] [CompactSpace K]
    [Nonempty K] (E : Type v) [PseudoMetricSpace E] :
    lift.{u} (density E) ≤ density C(K, E) := by
  obtain ⟨x⟩ := ‹Nonempty K›
  let p (f : C(K, E)) := f x
  have hs : Function.Surjective p := fun y ↦ ⟨ContinuousMap.const K y, rfl⟩
  have h := lift_density_le_of_denseRange (show Continuous p from continuous_eval_const x)
    hs.denseRange
  rw [lift_umax.{v, u}, lift_id'.{v, u}] at h
  exact h

variable [T2Space K] {E : Type v} [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]

/-- Inverse images of the half-unit ball under a dense set of continuous functions
form a topological basis for the compact domain. -/
theorem isTopologicalBasis_of_dense_continuousMap {D : Set C(K, E)} (hd : Dense D) :
    IsTopologicalBasis ((fun f : C(K, E) ↦ f ⁻¹' Metric.ball 0 (1 / 2)) '' D) := by
  obtain ⟨u, hu⟩ := exists_ne (0 : E)
  let v := ‖u‖⁻¹ • u
  have hv : ‖v‖ = 1 := norm_smul_inv_norm (𝕜 := ℝ) hu
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨f, -, rfl⟩
    exact Metric.isOpen_ball.preimage f.continuous
  intro x U hx ho
  obtain ⟨g, hg, h₁, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
    ho.isClosed_compl (disjoint_singleton_left.mpr (not_not.mpr hx))
  let f : C(K, E) := ⟨fun z ↦ g z • v, g.continuous.smul continuous_const⟩
  obtain ⟨a, ha, he⟩ := hd.exists_dist_lt f (half_pos zero_lt_one)
  have hap (z : K) : dist (f z) (a z) < 1 / 2 := (ContinuousMap.dist_apply_le_dist z).trans_lt he
  refine ⟨_, ⟨a, ha, rfl⟩, Metric.mem_ball.mpr ?_, ?_⟩
  · have hf : f x = 0 := by
      change g x • v = 0
      rw [show g x = 0 from hg (mem_singleton x), zero_smul]
    rw [dist_comm, ← hf]
    exact hap x
  intro z hz
  by_contra hn
  have hf : f z = v := by
    change g z • v = v
    rw [show g z = 1 from h₁ hn, one_smul]
  have h : dist (f z) 0 < 1 := (dist_triangle _ (a z) _).trans_lt
    ((add_lt_add (hap z) (Metric.mem_ball.mp hz)).trans_eq (add_halves _))
  rw [dist_zero_right, hf, hv] at h
  exact lt_irrefl _ h

/-- The weight of the domain bounds the density from below. -/
theorem weight_le_density_continuousMap (K : Type u) [TopologicalSpace K] [CompactSpace K]
    [T2Space K] (E : Type v) [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E] :
    lift.{v} (weight K) ≤ density C(K, E) := by
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density C(K, E)
  let p (f : C(K, E)) := f ⁻¹' Metric.ball 0 (1 / 2)
  have hm : lift.{v} #(p '' D) ≤ #D := by
    have h := mk_image_le_lift (f := p) (s := D)
    rw [lift_umax.{u, v}, lift_id'.{u, v}] at h
    exact h
  have h := lift_le.{v}.mpr
    (weight_le_of_isTopologicalBasis (isTopologicalBasis_of_dense_continuousMap hd))
  rw [lift_max, lift_aleph0] at h
  exact h.trans (max_le (aleph0_le_density _) (hm.trans hc))

/-- Density of the continuous maps to a nonzero real normed space. -/
theorem density_continuousMap (K : Type u) [TopologicalSpace K] [CompactSpace K]
    [T2Space K] [Nonempty K] (E : Type v) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [Nontrivial E] : density C(K, E) = max (lift.{v} (weight K)) (lift.{u} (density E)) :=
  le_antisymm (density_continuousMap_le K E)
    (max_le (weight_le_density_continuousMap K E) (density_le_density_continuousMap K E))

/-- The density of the real continuous functions is the weight of the compactum. -/
theorem density_continuousMap_real (K : Type u) [TopologicalSpace K] [CompactSpace K]
    [T2Space K] : density C(K, ℝ) = weight K := by
  have h := density_continuousMap_le K ℝ
  rw [lift_uzero, density_eq_aleph0_iff.mpr (inferInstance : SeparableSpace ℝ), lift_aleph0,
    max_eq_left (aleph0_le_weight _)] at h
  exact le_antisymm h ((lift_uzero _).symm.trans_le (weight_le_density_continuousMap K ℝ))

end TopologyByExample.Cardinals
