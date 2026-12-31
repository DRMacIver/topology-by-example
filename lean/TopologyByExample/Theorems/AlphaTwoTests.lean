/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoPointwise
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.GridProperties
import Mathlib.Topology.MetricSpace.Ultra.Pi
import Mathlib.Topology.Piecewise
import all TopologyByExample.Theorems.AlphaTwoPointwise

/-!
# Paths and clopens as tests for pointwise convergence

A path in the target encodes continuous scalar tests. A strongly
zero-dimensional domain or an ultrametric target supplies clopen tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace Metric

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem path_tests [PseudoMetricSpace Z] {a b : Y} (p : Path a b) :
    Tests X Z a b := by
  intro n F G hf hg r hr
  let z (x : X) := (dist (F x) (G x) - r) / r
  have hz : Continuous z := ((hf.dist hg).sub continuous_const).div_const _
  let q (x : X) := projIcc (0 : ℝ) 1 zero_le_one (z x)
  have hq : Continuous q := continuous_projIcc.comp hz
  refine ⟨⟨⟨p ∘ q, p.continuous.comp hq⟩⟩, ?_, ?_⟩
  · intro x hx
    have he : q x = 0 := projIcc_of_le_left _ (div_nonpos_of_nonpos_of_nonneg
      (sub_nonpos.mpr hx) hr.le)
    change p (q x) = a
    rw [he, p.source]
  intro x hx
  have he : q x = 1 := projIcc_of_right_le _ ((one_le_div hr).mpr (by linarith))
  change p (q x) = b
  rw [he, p.target]

/-- A path with distinct endpoints in a T₁ target lets α₄ control
pointwise convergence to arbitrary pseudometrizable targets. -/
theorem two_of_path [T1Space Y] [TopologicalSpace Z] [PseudoMetrizableSpace Z]
    (hp : ¬TotallyPathDisconnectedSpace Y) [Alpha.Space .four (PointwiseFunctionSpace X Y)] :
    Alpha.Space .two (PointwiseFunctionSpace X Z) := by
  rw [totallyPathDisconnectedSpace_iff] at hp
  push Not at hp
  obtain ⟨a, b, ⟨p⟩, hab⟩ := hp
  let := pseudoMetrizableSpacePseudoMetric Z
  exact two_of_tests (U := {b}ᶜ) (isClosed_singleton.isOpen_compl.mem_nhds hab)
    (notMem_compl_iff.mpr rfl) (path_tests p)

/-- With a path in a metrizable target the middle and last α-properties
of the pointwise function space coincide. -/
theorem two_or_totallyPathDisconnected (ht : MetrizableSpace Y)
    (ha : Alpha.Space .four (PointwiseFunctionSpace X Y)) :
    TotallyPathDisconnectedSpace Y ∨ Alpha.Space .two (PointwiseFunctionSpace X Y) :=
  or_iff_not_imp_left.mpr fun hp ↦ two_of_path hp

private theorem by_clopens [PseudoMetricSpace Z] (a b : Y)
    (h : ∀ (n : ℕ) (F G : X → Fin n → Z), Continuous F → Continuous G →
      ∀ r : ℝ, 0 < r → ∃ D : Set X, IsClopen D ∧
        (∀ x, dist (F x) (G x) ≤ r → x ∈ D) ∧ (∀ x, 2 * r ≤ dist (F x) (G x) → x ∉ D)) :
    Tests X Z a b := by
  classical
  intro n F G hf hg r hr
  obtain ⟨D, hd, hs, ht⟩ := h n F G hf hg r hr
  have hc : Continuous (fun x ↦ if x ∈ D then a else b) :=
    continuous_if (fun _ hx ↦ by simp [hd.frontier_eq] at hx) continuousOn_const continuousOn_const
  exact ⟨⟨⟨_, hc⟩⟩, fun x hx ↦ ite_eq_left (hs x hx), fun x hx ↦ ite_eq_right (ht x hx)⟩

private theorem strong_tests [StronglyZeroDimensionalSpace X] [PseudoMetricSpace Z] (a b : Y) :
    Tests X Z a b := by
  apply by_clopens
  intro n F G hf hg r hr
  let d (x : X) := dist (F x) (G x)
  have hd : Continuous d := hf.dist hg
  let f (x : X) := max (d x - r) 0
  let g (x : X) := max (2 * r - d x) 0
  have hu : Continuous f := (hd.sub continuous_const).max continuous_const
  have hv : Continuous g := (continuous_const.sub hd).max continuous_const
  have ht : Disjoint (f ⁻¹' {0}) (g ⁻¹' {0}) := by
    refine disjoint_left.mpr fun x (hx : f x = 0) (hy : g x = 0) ↦ ?_
    have h₁ : d x - r ≤ 0 := (le_max_left _ _).trans_eq hx
    have h₂ : 2 * r - d x ≤ 0 := (le_max_left _ _).trans_eq hy
    linarith
  obtain ⟨D, hD, h₁, h₂⟩ := StronglyZeroDimensionalSpace.out _ _
    ⟨f, hu, rfl⟩ ⟨g, hv, rfl⟩ ht
  exact ⟨D, hD, fun x hx ↦ h₁ (show f x = 0 from max_eq_right (sub_nonpos.mpr hx)),
    fun x hx ↦ h₂ (show g x = 0 from max_eq_right (sub_nonpos.mpr hx))⟩

/-- On a strongly zero-dimensional domain the α₄ property with any
nontrivial T₁ target controls every pseudometrizable target. -/
theorem two_of_strong [StronglyZeroDimensionalSpace X] [T1Space Y] [Nontrivial Y]
    [TopologicalSpace Z] [PseudoMetrizableSpace Z]
    [Alpha.Space .four (PointwiseFunctionSpace X Y)] :
    Alpha.Space .two (PointwiseFunctionSpace X Z) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  let := pseudoMetrizableSpacePseudoMetric Z
  exact two_of_tests (U := {b}ᶜ) (isClosed_singleton.isOpen_compl.mem_nhds hab)
    (notMem_compl_iff.mpr rfl) (strong_tests a b)

private theorem same_target {W : Type*} [PseudoMetricSpace W]
    (h : ∀ a b : W, Tests X W a b) [Alpha.Space .four (PointwiseFunctionSpace X W)] :
    Alpha.Space .two (PointwiseFunctionSpace X W) := by
  by_cases ht : ∃ a b : W, 0 < dist b a
  · obtain ⟨a, b, ha⟩ := ht
    exact two_of_tests (ball_mem_nhds a ha) (show b ∉ ball a (dist b a) by simp [mem_ball])
      (h a b)
  apply Alpha.two_of_diagonal
  intro f s _
  refine ⟨fun _ ↦ 0, isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦
    Metric.tendsto_nhds.mpr fun ε hε ↦ Eventually.of_forall fun n ↦ ?_)⟩
  exact lt_of_le_of_lt (le_of_not_gt fun he ↦ ht ⟨_, _, he⟩) hε

/-- A strongly zero-dimensional domain supplies the clopen separators
for any pseudometrizable target. -/
theorem two_of_strong_domain (hx : StronglyZeroDimensionalSpace X)
    (hy : PseudoMetrizableSpace Y) (ha : Alpha.Space .four (PointwiseFunctionSpace X Y)) :
    Alpha.Space .two (PointwiseFunctionSpace X Y) := by
  let := pseudoMetrizableSpacePseudoMetric Y
  exact same_target strong_tests

private theorem ultra_tests {W : Type*} [MetricSpace W] [IsUltrametricDist W] (a b : Y) :
    Tests X W a b := by
  apply by_clopens
  intro n F G hf hg r hr
  let D := {x | dist (F x) (G x) < 2 * r}
  refine ⟨D, ⟨?_, isOpen_lt (hf.dist hg) continuous_const⟩,
    fun _ hx ↦ hx.trans_lt (by linarith), fun _ hx ↦ hx.not_gt⟩
  rw [← isOpen_compl_iff]
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  have hr' : 0 < 2 * r := by positivity
  have ha := hf.continuousAt.preimage_mem_nhds (ball_mem_nhds (F x) hr')
  have hb := hg.continuousAt.preimage_mem_nhds (ball_mem_nhds (G x) hr')
  refine mem_of_superset (inter_mem ha hb) fun y hy hy' ↦ hx ?_
  have h₁ : dist (F x) (F y) < 2 * r := by rw [dist_comm]; exact hy.1
  exact (IsUltrametricDist.dist_triangle_max (F x) (F y) (G x)).trans_lt
    (max_lt h₁ ((IsUltrametricDist.dist_triangle_max (F y) (G y) (G x)).trans_lt
      (max_lt hy' hy.2)))

/-- For an ultrametrizable target the distance test itself is clopen. -/
theorem two_of_ultra_target (hy : UltrametrizableSpace Y)
    (ha : Alpha.Space .four (PointwiseFunctionSpace X Y)) :
    Alpha.Space .two (PointwiseFunctionSpace X Y) := by
  obtain ⟨m, ht, hu⟩ := hy.out
  cases ht
  let := m
  have : IsUltrametricDist Y := ⟨hu⟩
  exact same_target ultra_tests

end TopologyByExample.PointwiseFunctionSpace
