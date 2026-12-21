/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactProfiles
public import TopologyByExample.OpenProblems.Resolved.ConnectedEfimov.Quotient
public import TopologyByExample.OpenProblems.Resolved.ConnectedEfimov.Labels
import all TopologyByExample.OpenProblems.Resolved.LabelledEfimov.Profiles
import all TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
import TopologyByExample.Axioms.Independence.Diamond
import TopologyByExample.Cardinals.StandardOrdinals
import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
import TopologyByExample.Theorems.CompactHausdorffTransfers

/-!
# Connected completely normal Efimov compacta of uncountable tightness

Under the axiom of constructibility, glue the restricted resolution over the slowly varying label
space of `ConnectedEfimov.Labels` along consecutive fibres. The resulting connected, completely
normal compact Hausdorff space has weight at most the continuum and size above it. It has
uncountable tightness, no nontrivial convergent sequence and an uncountable family of disjoint
nonempty open sets. This gives the required example for TBE-OP-5806.

Attaching a copy of the connected Fedorchuk compactum at every point of this space gives weight
above the continuum while keeping the other properties, a witness for
`CompactProfile0000000000000000010000000001` (TBE-OP-5796).

This file was written by Claude Opus (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Function TopologicalSpace OnePoint
open scoped Cardinal

namespace TopologyByExample.ConnectedEfimov

open EfimovResolution Forcing CompactHausdorff OpenProblems.CompactProfiles

noncomputable section

/-- The label space has weight at most the continuum. -/
theorem weightAtMostContinuum_lab (d : OrdinalCombinatorics.Diamond) :
    WeightAtMostContinuum (Lab d) := by
  have hU : Cardinals.weight unitInterval ≤ 𝔠 :=
    (Cardinals.weight_eq_aleph0_iff.2 inferInstance).le.trans Cardinal.aleph0_le_continuum
  have hA : Cardinals.weight Amb ≤ 𝔠 := Cardinals.Standard.weight_power_le
    (ConnectedFedorchuk.cardinal_stageOrd.le.trans Cardinal.aleph_one_le_continuum) hU
  have hN : Cardinals.weight (OnePoint ℕ) ≤ 𝔠 := (Cardinals.Standard.weight_onePoint_le _).trans
    ((Cardinals.weight_eq_aleph0_iff.2 inferInstance).le.trans Cardinal.aleph0_le_continuum)
  have : Nonempty Amb := ⟨fun _ ↦ 0⟩
  refine ⟨(Cardinals.weight_le_iff Cardinal.aleph0_lt_continuum.le).mp
    ((Cardinals.weight_subtype_le (LSet d)).trans ?_)⟩
  rw [Cardinals.weight_prod]
  exact max_le hN hA

/-- The gluing data for the label space. -/
theorem exists_glueData (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ∃ (G : Scheme) (l r : Lab (diamond_of_satisfies_axL_univ hL)),
      GlueData G (lab (diamond_of_satisfies_axL_univ hL)) (rem (diamond_of_satisfies_axL_univ hL))
        l r := by
  set d := diamond_of_satisfies_axL_univ hL
  obtain ⟨G, hadj⟩ := adjScheme_of_axL hL
  obtain ⟨l, hl, r, hr, hlr⟩ := exists_two_rem d
  obtain ⟨x, hx, hxl, hxr⟩ := exists_rem_ne d hl hr hlr
  exact ⟨G, l, r,
    { iso := isOpen_singleton_lab d
      cov := mem_rem_or_eq_lab d
      out := lab_not_mem_rem d
      den := fun _ hy U hU k ↦
        frequently_atTop.1 (mapClusterPt_iff_frequently.1 (mapClusterPt_of_mem_rem d hy) U hU) k
      slow := fun hm hx ↦ lab_slow d hm hx
      adj := hadj
      conn := isPreconnected_rem d
      hl := hl
      hr := hr
      lr := hlr
      third := ⟨x, hx, hxl, hxr⟩ }⟩

/-- Under constructibility the glued resolution realizes TBE-OP-5806. -/
public theorem op5806 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    CompactProfile0001000000000000010000000001 := by
  set d := diamond_of_satisfies_axL_univ hL
  obtain ⟨G, l, r, D⟩ := exists_glueData hL
  have hR := compactSpace_R D
  have : SequentiallyDiscreteSpace (R G (lab d) (rem d)) :=
    sequentiallyDiscrete_R G (lab d) (rem d)
      sequentiallyDiscrete_not_hasNontrivialConvergentSequence
  have := sequentiallyDiscrete_glue D
  have hns : ¬ HasNontrivialConvergentSequence (Glue D) :=
    sequentiallyDiscrete_not_hasNontrivialConvergentSequence
  have hccc := not_ccc_glue D
  have hinf : ¬ Finite (Glue D) := fun _ ↦ hccc fun S _ _ ↦ S.toFinite.countable
  have hlarge : ¬ #(Glue D) ≤ 𝔠 := fun h ↦ by
    have := ch_compact_t2_cardAtMostContinuum_sequentiallyCompact
      (OrdinalCombinatorics.Diamond.continuum_hypothesis d) h
    exact hns (seqCompact_infinite_hasNontrivialConvergentSequence hinf)
  have : Nonempty (Lab d) := ⟨lab d 0⟩
  have hwS := OpenProblems.Resolved.LabelledEfimov.resolution_weight G (lab d)
    (weightAtMostContinuum_lab d)
  have hwR : WeightAtMostContinuum (R G (lab d) (rem d)) :=
    ⟨(Cardinals.weight_le_iff Cardinal.aleph0_lt_continuum.le).mp
      ((Cardinals.weight_subtype_le _).trans
        ((Cardinals.weight_le_iff Cardinal.aleph0_lt_continuum.le).mpr hwS.out))⟩
  have hw : WeightAtMostContinuum (Glue D) :=
    weightAtMostContinuum_of_continuous_surjective_compact_t2 (continuous_glue D)
      (surjective_glue D)
  exact ⟨Glue D, inferInstance, compactSpace_glue D, t2Space_glue D, hlarge, hw, hccc,
    not_countablyTight_glue D, hns, completelyNormal_glue D, preconnectedSpace_glue D⟩

/-- Attaching a copy of the connected Fedorchuk compactum at every point of the witness for
TBE-OP-5806 realizes TBE-OP-5796 under constructibility. -/
public theorem op5796 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    CompactProfile0000000000000000010000000001 := by
  obtain ⟨Y, tY, hc, ht, hlarge, -, -, hct, hns, hcn, hpc⟩ := op5806 hL
  set d := diamond_of_satisfies_axL_univ hL
  obtain ⟨p₀, y₁, hy₁⟩ := exists_pair_ne (ConnectedFedorchuk.Space d)
  have hZc : CompactSpace (StalkDuplicate Y univ (ConnectedFedorchuk.Space d) p₀) :=
    StalkDuplicate.compactSpace
  have hZt : T2Space (StalkDuplicate Y univ (ConnectedFedorchuk.Space d) p₀) :=
    StalkDuplicate.t2Space
  have hproj : Surjective (StalkDuplicate.proj (X := Y) (S := univ)
      (Y := ConnectedFedorchuk.Space d) (p₀ := p₀)) := fun x ↦ ⟨Sum.inl x, rfl⟩
  exact ⟨StalkDuplicate Y univ (ConnectedFedorchuk.Space d) p₀, inferInstance,
    hZc, hZt, StalkDuplicate.not_weightAtMostContinuum (by rwa [Cardinal.mk_univ]) hy₁.symm,
    fun _ ↦ hct (countablyTightSpace_of_continuous_surjective_compact_t2
      StalkDuplicate.continuous_proj hproj),
    StalkDuplicate.not_hasNontrivialConvergentSequence hns
      ConnectedFedorchuk.not_hasNontrivialConvergentSequence,
    StalkDuplicate.completelyNormalSpace, StalkDuplicate.preconnectedSpace⟩

end

end TopologyByExample.ConnectedEfimov
