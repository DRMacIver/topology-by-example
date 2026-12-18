/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.Resolved.CompactComplementProfiles
import TopologyByExample.Theorems.CountableArcSeparation
import TopologyByExample.Spaces.TinyBundle011
import TopologyByExample.Spaces.CoCompact
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Locally arc-connected spaces with unique sequential limits

Apply the complete arc construction to the two bases used for the
arc-connected questions. Both bases admit separation on countable traces,
since countable sets of countable ordinals are bounded below ω₁.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology OnePoint

namespace TopologyByExample.OpenProblems.Solutions.ArcTraceQuestions

open FrontierMined CompactComplementProfiles CountableArcSeparation

open CompactComplementCopy in
private theorem co_ordinal : Separates (CompactComplementCopy OmegaOne) := by
  intro D hd x y hn
  let A := insert x (insert y D)
  have hk := OmegaOne.omegaBounded (of.symm '' A) (((hd.insert y).insert x).image _)
  have hsub : A ⊆ of '' closure (of.symm '' A) := fun a ha ↦
    ⟨_, subset_closure (mem_image_of_mem _ ha), of.apply_symm_apply a⟩
  obtain ⟨U, V, hu, hv, hx, hy, h⟩ := t2_separation (of.symm.injective.ne hn)
  obtain ⟨U', hu', eu⟩ := continuousOn_iff'.mp (continuousOn_symm hk) U hu
  obtain ⟨V', hv', ev⟩ := continuousOn_iff'.mp (continuousOn_symm hk) V hv
  have hx' := hsub (mem_insert x _)
  have hy' := hsub (mem_insert_of_mem x (mem_insert y D))
  refine ⟨U', V', hu', hv', ?_, ?_, ?_⟩
  · exact (eu.subset ⟨hx, hx'⟩).1
  · exact (ev.subset ⟨hy, hy'⟩).1
  intro z hz hzu hzv
  have hz' := hsub (mem_insert_of_mem x (mem_insert_of_mem y hz))
  exact disjoint_left.mp h (eu.symm.subset ⟨hzu, hz'⟩).1 (ev.symm.subset ⟨hzv, hz'⟩).1

open WithOrigins in
private theorem doubled : Separates OmegaOnePlusOneDoubledEndpoint := by
  intro D hd x y hn
  obtain ⟨a, i, rfl⟩ := exists_mk x
  obtain ⟨b, j, rfl⟩ := exists_mk y
  by_cases he : a = b
  · subst b
    have ha : a = ∞ := by
      by_contra ha
      exact hn (mk_eq_mk_of_ne ha i j)
    subst a
    let C := ((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' (proj '' D)
    have hc : C.Countable := (hd.image _).preimage OnePoint.coe_injective
    let K := ((↑) : OmegaOne → OnePoint OmegaOne) '' closure C
    have hK : IsClosed K := ((OmegaOne.omegaBounded C hc).image OnePoint.continuous_coe).isClosed
    have hi : (∞ : OnePoint OmegaOne) ∈ Kᶜ := by
      rintro ⟨a, _, ha⟩
      exact OnePoint.coe_ne_infty a ha
    refine ⟨_, _, isOpenMap_chart i _ hK.isOpen_compl, isOpenMap_chart j _ hK.isOpen_compl,
      mem_image_of_mem _ hi, mem_image_of_mem _ hi, ?_⟩
    rintro _ hz ⟨a, ha, rfl⟩ ⟨b, _, hb⟩
    rcases OnePoint.ne_infty_iff_exists.mp (show a ≠ ∞ from fun h ↦ by
      subst a
      obtain ⟨rfl, hj⟩ := mk_eq_mk_iff.mp hb
      exact hn (mk_eq_mk_iff.mpr ⟨rfl, fun _ ↦ (hj rfl).symm⟩)) with ⟨c, rfl⟩
    exact ha ⟨c, subset_closure (show c ∈ C from ⟨_, hz, rfl⟩), rfl⟩
  obtain ⟨U, V, hu, hv, hx, hy, h⟩ := t2_separation he
  exact ⟨_, _, hu.preimage continuous_proj, hv.preimage continuous_proj, hx, hy,
    fun _ _ hz ↦ disjoint_left.mp h hz⟩

/-- TBE-OP-11227. Add arcs to the doubled endpoint. -/
public theorem op11227 : Curated100Frontier11227 := by
  have hs := complete doubled
  have := CountableArcSeparation.unique hs
  have : T1Space (CompleteArcSpace OmegaOnePlusOneDoubledEndpoint) :=
    t1Space_of_uniqueSequentialLimitsSpace
  exact ⟨_, _, local_arcs hs, inferInstance, fun h ↦
    OmegaOnePlusOneDoubledEndpoint.not_coherentSpace
      (reflects_coherent CompleteArcSpace.isClosedEmbedding_vertex.isEmbedding h)⟩

/-- TBE-OP-11228. Add arcs to the compact-complement copy of ω₁. -/
public theorem op11228 : Curated100Frontier11228 := by
  have hs := complete co_ordinal
  have := CountableArcSeparation.unique co_ordinal
  have := CountableArcSeparation.unique hs
  have : T1Space (CompleteArcSpace (CompactComplementCopy OmegaOne)) :=
    t1Space_of_uniqueSequentialLimitsSpace
  exact ⟨_, _, local_arcs hs, inferInstance, fun h ↦ obstruction OmegaOne.not_compactSpace
    (reflects_wellFiltered CompleteArcSpace.isClosedEmbedding_vertex.isEmbedding h)⟩

assert_standard_axioms op11227
assert_standard_axioms op11228

end TopologyByExample.OpenProblems.Solutions.ArcTraceQuestions
