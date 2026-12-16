/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.MeasurableExamples
public import TopologyByExample.Theorems.MetricRealcompactness
import all TopologyByExample.Theorems.MetricRealcompactness
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.ParacompactRealcompactness
public import TopologyByExample.Theorems.SizeTwoGapResolutions

/-!
# Hereditary realcompactness and countable fibres

A continuous countable-to-one map into a realcompact metrizable space gives a
point over the image limit of each real-convergent ultrafilter. Separating
each candidate point from the ultrafilter at once in a countable product
forces one of them to be a limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

universe u

variable {X : Type*} [TopologicalSpace X]

/-- The cardinal bound passes to all subspaces, so the paracompactness criterion
can be applied separately on each of them. -/
theorem hereditaryRealcompact_of_paracompact_below [h : HereditarilyParacompactSpace X]
    [T2Space X] [hs : BelowMeasurable X] : HereditarilyRealcompactSpace X := by
  constructor
  intro A
  have := h.out A
  exact realcompactSpace_of_paracompact_of_belowMeasurable
    (BelowMeasurable.of_injective Subtype.val_injective hs)

/-- The discrete double power set of the reals is smaller than any measurable cardinal. -/
theorem SizeTwoGapResolutions.discrete_below :
    BelowMeasurable SizeTwoGapResolutions.DiscreteSuperContinuum := by
  apply BelowMeasurable.double_power
  rw [Cardinal.mk_congr (WithTopology.equiv SizeTwoGapResolutions.SuperContinuum ⊥)]
  change Cardinal.mk (Set (Set ℝ)) = _
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]

/-- A discrete set of measurable size embeds in an Eberlein compact space. -/
theorem BelowMeasurable.exists_eberlein_not_hereditary
    (h : ∃ A : Type u, MeasurableSize A) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), EberleinCompactSpace Y ∧
      ¬HereditarilyRealcompactSpace Y := by
  obtain ⟨A, t, hd, hn⟩ := exists_discrete_iff.mpr h
  refine ⟨OnePoint A, inferInstance, CompactHausdorff.fort_eberleinCompact, fun hY ↦ ?_⟩
  have : RealcompactSpace A := realcompact_of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding
  exact hn belowMeasurable_of_discrete_of_realcompact

variable {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y] [RealcompactSpace Y]
  [CompletelyRegularSpace X] [T0Space X]

private theorem realcompact_of_countable_fibres {f : X → Y} (hc : Continuous f)
    (hf : ∀ y, (f ⁻¹' {y}).Countable) : RealcompactSpace X := by
  classical
  have : T35Space X := ⟨⟩
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  obtain ⟨y, hy⟩ := hF.exists_tendsto_of_realcompactSpace hc
  let D := f ⁻¹' {y}
  have : Countable D := (hf y).to_subtype
  by_contra! hn
  have sep (x : D) : ∃ g : C(X, ℝ), g x.val = 0 ∧ Tendsto g (F : Filter X) (𝓝 1) := by
    have h := hn x.val
    rw [le_nhds_iff] at h
    push Not at h
    obtain ⟨U, hx, ho, hu⟩ := h
    obtain ⟨g, hg, hz, hone⟩ := CompletelyRegularSpace.completely_regular_isOpen x.val U ho hx
    refine ⟨⟨fun z ↦ (g z : ℝ), continuous_subtypeVal.comp hg⟩,
      congrArg Subtype.val hz, tendsto_const_nhds.congr' ?_⟩
    filter_upwards [Ultrafilter.compl_mem_iff_notMem.mpr hu] with z h
    exact (congrArg Subtype.val (hone h)).symm
  choose g hg ht using sep
  let G : X → Y × (D → ℝ) := fun x ↦ (f x, fun d ↦ g d x)
  have cg : Continuous G := hc.prodMk (continuous_pi fun d ↦ (g d).continuous)
  have tg : Tendsto G (F : Filter X) (𝓝 (y, fun _ ↦ 1)) :=
    hy.prodMk_nhds (tendsto_pi_nhds.mpr ht)
  obtain ⟨z, he⟩ := hF.mem_range_of_tendsto cg tg
  let d : D := ⟨z, congrArg Prod.fst he⟩
  exact zero_ne_one ((hg d).symm.trans (congrFun (congrArg Prod.snd he) d))

/-- Every subspace has the same countable-fibre property. -/
theorem hereditaryRealcompact_of_countable_fibres {f : X → Y} (hc : Continuous f)
    (hf : ∀ y, (f ⁻¹' {y}).Countable) : HereditarilyRealcompactSpace X := by
  constructor
  intro S
  exact realcompact_of_countable_fibres (hc.comp continuous_subtypeVal)
    fun y ↦ (hf y).preimage Subtype.val_injective

end TopologyByExample
