/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Markers
public import TopologyByExample.Theorems.AlphaTwoTests
import all TopologyByExample.Theorems.AlphaTwoPointwise
import all TopologyByExample.Theorems.AlphaTwoTests
import all TopologyByExample.Theorems.AlphaInjection
import Mathlib.Topology.MetricSpace.Ultra.Pi

/-!
# Transferring upper cones between pointwise function spaces

Use a continuous test that separates small and large errors in each
entry of a matrix. A single bound on the test functions works with
the original target. For α₁ only the one-coordinate test is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

open Alpha SelectionPrinciples

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A two-value test transfers α₁ at one constant map to the whole
pointwise function space with the other target. -/
theorem one_of_tests [PseudoMetricSpace Z] {a b : Y} {U : Set Y}
    (ha : U ∈ 𝓝 a) (hb : b ∉ U) (ht : Tests X Z a b)
    (h : Selects .one (constant X a)) : Space .one (PointwiseFunctionSpace X Z) := by
  refine ⟨fun f ↦ one_iff_cone.mpr fun s hs ↦ ?_⟩
  let F (n m : ℕ) (x : X) (_ : Fin 1) := (s n m).toFun x
  let G (x : X) (_ : Fin 1) := f.toFun x
  have hf (n m) : Continuous (F n m) := continuous_pi fun _ ↦ (s n m).toContinuousMap.continuous
  have hg : Continuous G := continuous_pi fun _ ↦ f.toContinuousMap.continuous
  choose p hp hq using fun n m ↦ ht 1 (F n m) G (hf n m) hg _ (accuracy_pos n)
  have hlim (n) : Tendsto (p n) atTop (𝓝 (constant X a)) := by
    refine isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)
    have hc : Tendsto (fun m ↦ F n m x) atTop (𝓝 (G x)) := tendsto_pi_nhds.mpr fun _ ↦
      tendsto_pi_nhds.mp (isEmbedding_toFun.tendsto_nhds_iff.mp (hs n)) x
    refine (tendsto_const_nhds (x := a)).congr' ?_
    filter_upwards [Metric.tendsto_nhds.mp hc _ (accuracy_pos n)] with m hm
    exact (hp n m x hm.le).symm
  obtain ⟨d, hd⟩ := one_iff_cone.mp h p hlim
  refine ⟨d, fun g hgd ↦ isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr
    fun x ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_)⟩
  have hu : ∀ᶠ n in atTop, (p n (g n)).toFun x ∈ U :=
    (tendsto_pi_nhds.mp (isEmbedding_toFun.tendsto_nhds_iff.mp (hd g hgd)) x).eventually ha
  have hz : Tendsto (fun n ↦ 2 * accuracy n) atTop (𝓝 0) := by
    simpa only [mul_zero] using (tendsto_const_nhds (x := (2 : ℝ))).mul accuracy_tendsto
  filter_upwards [hu, hz.eventually_lt_const hε] with n hn he
  refine (dist_le_pi_dist (F n (g n) x) (G x) 0).trans_lt (lt_trans ?_ he)
  exact lt_of_not_ge fun hbig ↦ hb (hq _ _ _ hbig ▸ hn)

/-- On a strongly zero-dimensional domain a single nontrivial T₁
target tests α₁ for all pseudometrizable targets. -/
theorem one_of_strong [StronglyZeroDimensionalSpace X] [T1Space Y] [Nontrivial Y]
    [TopologicalSpace Z] [PseudoMetrizableSpace Z] (h : Space .one (PointwiseFunctionSpace X Y)) :
    Space .one (PointwiseFunctionSpace X Z) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  let := pseudoMetrizableSpacePseudoMetric Z
  exact one_of_tests (U := {b}ᶜ) (isClosed_singleton.isOpen_compl.mem_nhds hab)
    (notMem_compl_iff.mpr rfl) (strong_tests a b) (h.out _)

/-- With ultrametrizable output, an arbitrary nontrivial T₁ input
target suffices, with no zero-dimensionality hypothesis on the domain. -/
theorem one_to_ultra [T1Space Y] [Nontrivial Y]
    [TopologicalSpace Z] (hz : UltrametrizableSpace Z)
    (h : Space .one (PointwiseFunctionSpace X Y)) :
    Space .one (PointwiseFunctionSpace X Z) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  obtain ⟨m, he, hu⟩ := hz.out
  cases he
  let := m
  have : IsUltrametricDist Z := ⟨hu⟩
  exact one_of_tests (U := {b}ᶜ) (isClosed_singleton.isOpen_compl.mem_nhds hab)
    (notMem_compl_iff.mpr rfl) (ultra_tests a b) (h.out _)

/-- The same transfer for a single successful diagonal. -/
theorem two_to_ultra [T1Space Y] [Nontrivial Y]
    [TopologicalSpace Z] (hz : UltrametrizableSpace Z)
    [Space .four (PointwiseFunctionSpace X Y)] :
    Space .two (PointwiseFunctionSpace X Z) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  obtain ⟨m, he, hu⟩ := hz.out
  cases he
  let := m
  have : IsUltrametricDist Z := ⟨hu⟩
  exact two_of_tests (U := {b}ᶜ) (isClosed_singleton.isOpen_compl.mem_nhds hab)
    (notMem_compl_iff.mpr rfl) (ultra_tests a b)

end TopologyByExample.PointwiseFunctionSpace
