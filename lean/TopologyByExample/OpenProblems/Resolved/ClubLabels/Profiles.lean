/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClubLabels.Ladders
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Profiles
public import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Profiles
public import TopologyByExample.OpenProblems.Resolved.LabelledEfimov.Profiles
import all TopologyByExample.OpenProblems.Resolved.LabelledEfimov.Profiles
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.ParacompactScattered

/-!
# Small labelled resolutions of uncountable tightness

Use a perfect subspace of the binary Cohen compactum as the label space.
A point of the resolution is determined by its height and one label, so
its size remains at most the continuum. The interval-valued example as
a second summand produces a disconnected space of positive dimension.

This file adapts the labelled profiles written by Codex (OpenAI's AI model) working under the
direction of Deklan Webster. This file was written by Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

open Set Function Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Resolved.LabelledEfimov

open EfimovResolution ConnectedEfimov

open Forcing.SmallSplitting CompactHausdorff CompactProfiles

/-- A height and a single label specify any point of the resolution. -/
public theorem resolution_card {X : Type}
    (G : Scheme) (f : ℕ ↪ X) (h : #X ≤ 𝔠) : #(Space G f) ≤ 𝔠 := by
  let c (p : Space G f) := (height G f p, coord G f ((height G f p).elim ⊥ id) p)
  have hi : Injective c := by
    intro p q he
    have h1 : height G f p = height G f q := congrArg (Prod.fst : Height × X → Height) he
    have h2 : coord G f ((height G f p).elim ⊥ id) p =
        coord G f ((height G f q).elim ⊥ id) q := congrArg (Prod.snd : Height × X → X) he
    refine same_point G f h1 fun b hb ↦ ?_
    rw [← h1, hb, OnePoint.elim_some] at h2
    exact h2
  exact (Cardinal.mk_le_of_injective hi).trans
    (cardinalityAtMostContinuum_prod omegaOnePlusOne_cardinalityAtMostContinuum h)

/-- The small zero-dimensional resolution with uncountable tightness. -/
public theorem op5858 (G : Scheme) (h : CohenHypothesis) :
    CompactProfile0011000000000000010010000000 := by
  obtain ⟨X, t, hk, ht, hx, hns, hq, hc, hs, hz⟩ := op5935 h
  have hn : ¬ ScatteredSpace X := fun _ ↦ hns compact_t2_scattered_seqCompact
  rw [scatteredSpace_iff] at hn
  push Not at hn
  obtain ⟨S, hp, hn⟩ := hn
  let K := closure S
  have : Nonempty K := hn.closure.to_subtype
  have : SeparableSpace K := hs.out K
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : ZeroDimensionalSpace K :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  have hseq : ¬ HasNontrivialConvergentSequence K := by
    rintro ⟨⟨f, p, hi, hu⟩⟩
    exact hq ⟨⟨Subtype.val ∘ f, p.val, Subtype.val_injective.comp hi,
      (continuous_subtypeVal.tendsto p).comp hu⟩⟩
  have hcrowd (x : K) : ¬ IsOpen ({x} : Set K) := by
    intro ho
    obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp ho
    have hxv : x.val ∈ V := show x ∈ Subtype.val ⁻¹' V from he.symm ▸ mem_singleton x
    obtain ⟨y, ⟨hy, hyk⟩, hyx⟩ := preperfect_iff_nhds.mp
      hp.perfect_closure.preperfect x.val x.property _ (hv.mem_nhds hxv)
    have hm : (⟨y, hyk⟩ : K) ∈ Subtype.val ⁻¹' V := hy
    rw [he] at hm
    exact hyx (congrArg Subtype.val (mem_singleton_iff.mp hm))
  obtain ⟨f, hf⟩ := labels hcrowd
  have : ScatteredSpace (OnePoint OmegaOne) :=
    scatteredSpace_onePoint_iff.mpr OmegaOne.scatteredSpace
  have : ZeroDimensionalSpace (OnePoint OmegaOne) :=
    zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace
  have hsmall : #K ≤ 𝔠 := (Cardinal.mk_set_le K).trans hx
  exact ⟨Space G f, inferInstance, inferInstance, inferInstance, resolution_card G f hsmall,
    not_countableChainCondition_of_surjective (height_cont G f) (height_surj G f)
      (not_countableChainCondition_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe
        OmegaOne.not_countableChainCondition), not_countablyTight G f, no_seq G f hseq,
    completelyNormal G f hf, zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing⟩

/-- Adding a small interval-valued compactum as a second component gives TBE-OP-5856. -/
public theorem op5856 (G : Scheme) (h : CohenHypothesis) :
    CompactProfile0011000000000000010000000000 := by
  obtain ⟨X, t, hk, ht, hx, he, hn, hq, hc, hz⟩ := op5858 G h
  obtain ⟨Y, u, hyk, hyt, hy, hys, hyc, _, hyn, hyp⟩ := IntervalSplitting.op5933 h
  have : Nonempty X := by
    by_contra hem
    have : IsEmpty X := not_nonempty_iff.mp hem
    exact hn ⟨fun _ x ↦ isEmptyElim x⟩
  have : Nonempty Y := by
    by_contra hem
    have : IsEmpty Y := not_nonempty_iff.mp hem
    exact hyp inferInstance
  exact ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hx, hy⟩,
    not_countableChainCondition_of_isOpenEmbedding IsOpenEmbedding.inl he,
    fun e ↦ hn (countablyTightSpace_sum_iff.mp e).1,
    fun e ↦ (hasNontrivialConvergentSequence_sum_iff.mp e).elim hq hys, inferInstance,
    fun e ↦ hyn (zeroDimensionalSpace_sum_iff.mp e).2, not_preconnectedSpace_sum⟩

end TopologyByExample.OpenProblems.Resolved.LabelledEfimov
