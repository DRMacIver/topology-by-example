/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KCSquare
import Mathlib.Topology.Separation.Connected
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import TopologyByExample.Spaces.CorkscrewDispersionTreeTwoLimitRudin
public import TopologyByExample.Spaces.HewittStarDoubledCircle
import all TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.HewittTelophase
public import TopologyByExample.Spaces.WilanskyUltrafilterSpace
import all TopologyByExample.Spaces.WilanskyUltrafilterSpace
public import TopologyByExample.Spaces.RealsCocountablePoint

/-!
# Embedded double limits and compact sets that are not closed

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace EmbeddedDoubleLimits

private theorem transfer {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hi : Function.Injective f) (hc : Continuous f)
    (h : ¬ UniqueSequentialLimitsSpace X) : ¬ UniqueSequentialLimitsSpace Y := by
  intro hs
  exact h ⟨fun ha hb ↦ hi (hs.eq_of_tendsto ((hc.tendsto _).comp ha) ((hc.tendsto _).comp hb))⟩

open CorkscrewDispersionTree in
/-- Two limits in the starting space remain limits in the corkscrew tree. -/
theorem corkscrew : ¬ UniqueSequentialLimitsSpace S1ClusterCT1NonT2NonCM := by
  apply transfer base_injective continuous_base
  apply transfer Sum.inl_injective continuous_inl
  intro h
  have he := h.eq_of_tendsto (TwoLimitSequence.tendsto_nat false)
    (TwoLimitSequence.tendsto_nat true)
  cases he

open HewittBaseCondensation

open TelophaseBase in
/-- A sequence decreasing to zero tends to both origins in the base. -/
theorem telophase : ¬ UniqueSequentialLimitsSpace HewittTelophase := by
  have he := isClosedEmbedding_base (attach := HewittTelophase.starAttach)
  apply transfer he.injective he.continuous
  let u (n : ℕ) : Ioc (0 : ℝ) 1 :=
    ⟨1 / ((n : ℝ) + 1), by positivity, div_le_self zero_le_one (by simp)⟩
  have ht (b : Bool) : Tendsto (fun n ↦ pos (u n)) atTop (𝓝 (origin b)) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    obtain ⟨ε,hε,hh⟩ := ho.1 b hu
    filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hε)] with n hn
    exact hh _ hn (by simp)
  intro h
  cases h.eq_of_tendsto (ht false) (ht true)

open CircleDoubledSequence in
/-- The two copies of the first doubled point both receive a punctured sequence. -/
theorem circleBase : ¬ UniqueSequentialLimitsSpace CircleDoubledSequence := by
  obtain ⟨s,hs⟩ := Filter.exists_seq_tendsto (𝓝[>] (seqAngle 0))
  obtain ⟨hts,hns⟩ := tendsto_nhdsWithin_iff.mp hs
  let u := Circle.exp ∘ s
  have ht : Tendsto u atTop (𝓝 (seqPt 0)) := (Circle.exp.continuous.tendsto _).comp hts
  have hn : ∀ᶠ n in atTop, u n ≠ seqPt 0 := by
    have hl : seqAngle 0 < 1 := by linarith [seqAngle_le_quarter 0]
    filter_upwards [hns,hts.eventually (gt_mem_nhds hl)] with n hn hm h
    have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
    have hmem : s n ∈ Icc (0 : ℝ) 1 := ⟨(seqAngle_pos 0).le.trans (le_of_lt hn),hm.le⟩
    exact (ne_of_gt hn) (Circle.exp_injOn_Icc hlt hmem (seqAngle_mem_Icc 0) h)
  have htwin : Tendsto (pt ∘ u) atTop (𝓝 (twin 0)) := by
    refine tendsto_nhds.mpr fun U ho ha ↦ ?_
    obtain ⟨ε,hε,hh⟩ := ho.2 0 ha
    filter_upwards [Metric.tendsto_nhds.mp ht ε hε,hn] with n hd hne
    exact hh _ hd (fun h ↦ hne (pt.inj h))
  intro h
  cases h.eq_of_tendsto ((continuous_pt.tendsto _).comp ht) htwin

/-- The two limits in the doubled circle remain distinct in the condensation. -/
theorem circle : ¬ UniqueSequentialLimitsSpace HewittStarDoubledCircle := by
  have he := isClosedEmbedding_base (attach := HewittStarDoubledCircle.starAttach)
  apply transfer he.injective he.continuous
  exact circleBase

open Spaces.WilanskyUltrafilterSpace in
/-- The sequence together with its cofinite limit omits all ultrafilter points. -/
theorem wilansky : ¬ KCSpace Space := by
  intro h
  have ht : Tendsto nat atTop (𝓝 (tip none)) := by
    rw [← Nat.cofinite_eq_atTop]
    exact tendsto_nhds.mpr fun U ho hu ↦ ho none hu
  have hf := finite_trace (h.isClosed_of_isCompact _ ht.isCompact_insert_range)
    ht.isCompact_insert_range
  exact Set.infinite_univ (α := ℕ) (hf.subset fun n _ ↦ Or.inr (mem_range_self n))

open RealsCocountablePoint in
/-- The image of the unit interval is not closed at the extra point. -/
theorem reals : ¬ KCSpace RealsCocountablePoint := by
  intro h
  have hc := h.isClosed_of_isCompact _
    ((isCompact_Icc (a := (0 : ℝ)) (b := 1)).image continuous_ofReal)
  have hd := dense_of_mem_nhds_infty (hc.isOpen_compl.mem_nhds (infty_notMem_image _))
  obtain ⟨_,⟨x,hx,rfl⟩,hy⟩ := hd.inter_open_nonempty _
    (isOpenEmbedding_ofReal.isOpenMap _ isOpen_Ioo)
    ((Set.nonempty_Ioo.mpr (zero_lt_one : (0 : ℝ) < 1)).image ofReal)
  exact hy ⟨x,Ioo_subset_Icc_self hx,rfl⟩

end EmbeddedDoubleLimits

end TopologyByExample
