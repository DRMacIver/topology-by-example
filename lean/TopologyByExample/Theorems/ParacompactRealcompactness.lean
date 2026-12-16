/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import Mathlib.Topology.ContinuousMap.Bounded.Basic
import Mathlib.Topology.PartitionOfUnity
import TopologyByExample.Theorems.FullParacompact
public import TopologyByExample.Theorems.MetricRealcompactness

/-!
# Realcompactness of paracompact Hausdorff spaces below the first measurable cardinal

The metrizable case suffices for the corresponding implication of Katětov's theorem
on paracompact spaces. A locally finite partition of unity defines a continuous map
to a metric space of bounded functions. The metric image of a small space is still
small, so any real-convergent ultrafilter has a limit in that image.

Kriegl and Michor, *The Convenient Setting of Global Analysis*, §17.2 (12), (16)–(18),
attribute the paracompact criterion to M. Katětov, *Measures in Fully Normal Spaces*,
Fundamenta Mathematicae 38 (1951), 73–84, p. 82.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal Filter Set Topology
open scoped BoundedContinuousFunction

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A continuous map into a realcompact space has a limit along any nontrivial
real-convergent filter. -/
theorem RealConvergent.exists_tendsto_of_realcompactSpace {F : Filter X} [F.NeBot]
    (hF : RealConvergent F) {Y : Type*} [TopologicalSpace Y] [RealcompactSpace Y]
    {f : X → Y} (hf : Continuous f) : ∃ y, Tendsto f F (𝓝 y) := by
  choose z hz using fun g : C(Y, ℝ) ↦ hF ⟨g ∘ f, g.continuous.comp hf⟩
  have ht : Tendsto (realEvaluation ∘ f) F (𝓝 z) := tendsto_pi_nhds.mpr hz
  have he := RealcompactSpace.isClosedEmbedding_realEvaluation (X := Y)
  obtain ⟨y, rfl⟩ := he.isClosed_range.mem_of_tendsto ht
    (Eventually.of_forall fun x ↦ mem_range_self (f x))
  exact ⟨y, he.isInducing.tendsto_nhds_iff.mpr ht⟩

/-- On a discrete realcompact space, every countably complete ultrafilter is principal. -/
theorem belowMeasurable_of_discrete_of_realcompact [DiscreteTopology X] [RealcompactSpace X] :
    BelowMeasurable X := by
  constructor
  intro F hF
  have hr : BelowMeasurable ℝ :=
    BelowMeasurable.two_continuum (mk_real.le.trans (cantor _).le)
  have h : RealConvergent (F : Filter X) := by
    intro f
    obtain ⟨r, hr⟩ := BelowMeasurable.fiber F hF hr f
    exact ⟨r, tendsto_nhds_of_eventually_eq hr⟩
  obtain ⟨x, hx⟩ := h.exists_tendsto_of_realcompactSpace continuous_id
  exact ⟨x, hx (isOpen_discrete _ |>.mem_nhds (mem_singleton x))⟩

/-- Local finiteness makes the vector of partition values continuous in the supremum
metric, so all its coordinates attain their limits at a common point. -/
private theorem RealConvergent.partition_limits {F : Filter X} [F.NeBot]
    (hF : RealConvergent F) (hX : BelowMeasurable X) {ι : Type u}
    (φ : PartitionOfUnity ι X univ) : ∃ x, ∀ i, Tendsto (φ i) F (𝓝 (φ i x)) := by
  classical
  let : TopologicalSpace ι := ⊥
  have : DiscreteTopology ι := discreteTopology_bot ι
  let g : X → ι →ᵇ ℝ := fun x ↦
    BoundedContinuousFunction.mkOfDiscrete (fun i ↦ φ i x) 1 fun i j ↦ by
      rw [Real.dist_eq, abs_le]
      constructor <;> linarith [φ.nonneg i x, φ.le_one i x, φ.nonneg j x, φ.le_one j x]
  have hg : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro x
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨s, hs⟩ := φ.exists_finset_nhds x
    have hnear : ∀ᶠ y in 𝓝 x, ∀ i ∈ s, dist (φ i y) (φ i x) < ε / 2 :=
      (eventually_all_finset s).mpr fun i _ ↦
        Metric.tendsto_nhds.mp ((φ i).continuous.tendsto x) _ (half_pos hε)
    filter_upwards [hs, hnear] with y hy h
    refine lt_of_le_of_lt ?_ (half_lt_self hε)
    refine (BoundedContinuousFunction.dist_le (half_pos hε).le).mpr fun i ↦ ?_
    change dist (φ i y) (φ i x) ≤ ε / 2
    by_cases hi : i ∈ s
    · exact (h i hi).le
    have hx₀ : φ i x = 0 := not_ne_iff.mp fun hm ↦ hi (hs.self_of_nhds.2 hm)
    have hy₀ : φ i y = 0 := not_ne_iff.mp fun hm ↦ hi (hy.2 hm)
    rw [hx₀, hy₀, dist_self]
    exact (half_pos hε).le
  have hsmall : BelowMeasurable (range g) := BelowMeasurable.of_le mk_range_le hX
  have : RealcompactSpace (range g) := realcompactSpace_of_metrizable_of_belowMeasurable hsmall
  obtain ⟨⟨_, x, rfl⟩, hx⟩ := hF.exists_tendsto_of_realcompactSpace
    (f := rangeFactorization g) (hg.subtype_mk _)
  refine ⟨x, fun i ↦ ?_⟩
  exact ((BoundedContinuousFunction.lipschitz_eval_const i).continuous.comp
    continuous_subtypeVal).continuousAt.tendsto.comp hx

/-- A paracompact Hausdorff space below every measurable cardinal is realcompact. -/
theorem realcompactSpace_of_paracompact_of_belowMeasurable [T2Space X] [ParacompactSpace X]
    (hX : BelowMeasurable X) : RealcompactSpace X := by
  classical
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  by_contra! hn
  have h (x : X) : ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ U ∉ F := by
    have hn' := hn x
    rw [le_nhds_iff] at hn'
    push Not at hn'
    exact hn'
  choose U hx ho hU using h
  obtain ⟨φ, hφ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  obtain ⟨x, hlim⟩ := hF.partition_limits hX φ
  obtain ⟨i, hi⟩ := φ.exists_pos (mem_univ x)
  apply hU i
  refine mem_of_superset (hlim i (Ioi_mem_nhds hi)) fun y hy ↦ ?_
  exact hφ i (subset_closure (show φ i y ≠ 0 from ne_of_gt hy))

/-- A discrete space is realcompact precisely when its cardinality lies below
every measurable cardinal. -/
theorem realcompactSpace_iff_belowMeasurable_of_discrete [DiscreteTopology X] :
    RealcompactSpace X ↔ BelowMeasurable X :=
  ⟨fun _ ↦ belowMeasurable_of_discrete_of_realcompact,
    fun h ↦ by
      have : ParacompactSpace X := FullyT4Space.paracompactSpace
      exact realcompactSpace_of_paracompact_of_belowMeasurable h⟩

end TopologyByExample
