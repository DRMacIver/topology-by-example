/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtendLayers
public import TopologyByExample.Spaces.PolFan
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# A compact metrizable space inside a Peano continuum

Map the Cantor set continuously onto the given compact space, embed that space in the
Hilbert cube and extend the coordinates of the composite over the interval by Tietze's
theorem. Add two coordinates, the distance to the Cantor set and the product of this
distance with the interval parameter. They vanish on the Cantor set and recover the
parameter everywhere else. The image of the interval is a Peano continuum, and the
two added coordinates separate points outside the copy of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set TopologicalSpace Topology Function Metric

namespace TopologyByExample.ArclessPol

private theorem exists_real_coordinates (K : Type) [TopologicalSpace K] [CompactSpace K]
    [MetrizableSpace K] [Nonempty K] :
    ∃ (q : cantorSet → K) (u : C(K, ℕ → ℝ)) (E : C(ℝ, ℕ → ℝ)),
      Surjective q ∧ Injective u ∧ ∀ c : cantorSet, E c = u (q c) := by
  let := metrizableSpaceMetric K
  obtain ⟨p, hp, hps⟩ := exists_nat_bool_continuous_surjective_of_compact K
  let q := p ∘ cantorSetHomeomorphNatToBool
  have hq : Continuous q := hp.comp cantorSetHomeomorphNatToBool.continuous
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := K)
  let u : C(K, ℕ → ℝ) := ⟨fun x i ↦ (e x i : ℝ), continuous_pi fun i ↦
    continuous_subtypeVal.comp ((continuous_apply i).comp he.continuous)⟩
  obtain ⟨E, hE⟩ :=
    (u.comp ⟨q, hq⟩).exists_extension' isClosed_cantorSet.isClosedEmbedding_subtypeVal
  refine ⟨q, u, E, hps.comp cantorSetHomeomorphNatToBool.surjective, ?_, fun c ↦ congrFun hE c⟩
  exact fun _ _ h ↦ he.injective (funext fun i ↦ Subtype.ext (congrFun h i))

/-- A nonempty compact metrizable space embeds in a Peano continuum with a layered
complement to the embedded copy. -/
public theorem exists_peano (K : Type) [TopologicalSpace K] [CompactSpace K]
    [MetrizableSpace K] [Nonempty K] :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (j : K → Y), CompactSpace Y ∧ MetrizableSpace Y ∧
      PathConnectedSpace Y ∧ LocallyConnectedSpace Y ∧ IsClosedEmbedding j ∧
      Layered (range j) := by
  obtain ⟨q, u, E, hq, hu, hE⟩ := exists_real_coordinates K
  let d (t : unitInterval) := infDist t.val cantorSet
  let F (t : unitInterval) := (d t, t.val * d t, E t)
  have hd : Continuous d := (continuous_infDist_pt cantorSet).comp continuous_subtypeVal
  have hf : Continuous F := hd.prodMk ((continuous_subtypeVal.mul hd).prodMk
    (E.continuous.comp continuous_subtypeVal))
  have hbase (c : cantorSet) :
      F ⟨c, cantorSet_subset_unitInterval c.property⟩ = (0, 0, u (q c)) := by
    simp only [F, d, infDist_zero_of_mem c.property, mul_zero, hE]
  let Y := range F
  have : CompactSpace Y := isCompact_iff_compactSpace.mp (isCompact_range hf)
  have : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : PathConnectedSpace unitInterval := PathConnectedSpace.of_locallyPathConnectedSpace
  have hp : PathConnectedSpace Y := isPathConnected_iff_pathConnectedSpace.mp
    (isPathConnected_range hf)
  have hl : LocallyConnectedSpace Y :=
    (hf.rangeFactorization.isClosedMap.isQuotientMap hf.rangeFactorization
      rangeFactorization_surjective).isCoinducing.locallyConnectedSpace
  let j : K → Y := fun x ↦ ⟨(0, 0, u x), by
    obtain ⟨c, rfl⟩ := hq x
    exact ⟨_, hbase c⟩⟩
  have hj : Continuous j := (continuous_const.prodMk
    (continuous_const.prodMk u.continuous)).subtype_mk _
  have hinj : Injective j := fun _ _ he ↦ hu (congrArg (fun y : Y ↦ y.val.2.2) he)
  let h : C(Y, ℝ) := ⟨fun y ↦ y.val.1, continuous_subtypeVal.fst⟩
  let g : C(Y, ℝ) := ⟨fun y ↦ y.val.2.1, continuous_subtypeVal.snd.fst⟩
  have hpos (y : Y) : y ∈ (range j)ᶜ ↔ 0 < h y := by
    constructor
    · intro hy
      obtain ⟨t, ht⟩ := y.property
      change 0 < y.val.1
      rw [← ht]
      apply (isClosed_cantorSet.notMem_iff_infDist_pos ⟨0, zero_mem_cantorSet⟩).mp
      intro hc
      exact hy ⟨q ⟨t, hc⟩, Subtype.ext ((hbase ⟨t, hc⟩).symm.trans ht)⟩
    · rintro hh ⟨x, rfl⟩
      exact lt_irrefl (0 : ℝ) hh
  refine ⟨Y, inferInstance, j, inferInstance, inferInstance, hp, hl, hj.isClosedEmbedding hinj,
    height_bands h g _ hpos ?_⟩
  intro x hx y _ he
  obtain ⟨s, hs⟩ := x.property
  obtain ⟨t, ht⟩ := y.property
  have hdpos := (hpos x).mp hx
  change 0 < x.val.1 at hdpos
  change (x.val.1, x.val.2.1) = (y.val.1, y.val.2.1) at he
  rw [← hs] at hdpos
  rw [← hs, ← ht] at he
  have heq : d s = d t := (Prod.mk.inj he).1
  have hmul : s.val * d s = t.val * d t := (Prod.mk.inj he).2
  rw [← heq] at hmul
  have hst : s = t := Subtype.ext (mul_right_cancel₀ hdpos.ne' hmul)
  exact Subtype.ext (hs.symm.trans ((congrArg F hst).trans ht))

end TopologyByExample.ArclessPol
