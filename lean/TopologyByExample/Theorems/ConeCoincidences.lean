/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.UniformConeSequentialLimits
public import TopologyByExample.Theorems.CompactParacompactTransfers
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Spaces.TinyBundle011

/-!
# Closed coincidence sets and uniform cones

A Hausdorff-valued map reduces the coincidence test to an open subspace
containing every nonsingleton fibre. This gives the exact test on a uniform
cone. Applying it to Deklan Webster's choice of cone over a doubled ordinal
gives a contractible example for Lattenero's Open Problem 7.1(2)
(arXiv:2603.03228v6).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function Filter

namespace TopologyByExample

open CompactTests

universe u v

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- The coincidence test pulls back along any continuous injection. -/
theorem CompactTests.KTwoHausdorff.of_injective [KTwoHausdorff Y]
    {j : X → Y} (hj : Continuous j) (hi : Injective j) : KTwoHausdorff X where
  out K _ _ _ f g hf hg := by
    simpa only [comp_apply, hi.eq_iff] using
      KTwoHausdorff.out K (j ∘ f) (j ∘ g) (hj.comp hf) (hj.comp hg)

/-- It suffices to test in an open chart containing the nonsingleton fibres
of a continuous map to a Hausdorff space. -/
theorem CompactTests.KTwoHausdorff.of_open_chart [KTwoHausdorff Y]
    {Z : Type v} [TopologicalSpace Z] [T2Space Z] {h : X → Z} (hh : Continuous h)
    {j : Y → X} (hj : IsOpenEmbedding j)
    (hpair : ∀ a b, h a = h b → a ≠ b → a ∈ range j) : KTwoHausdorff X where
  out K _ _ _ f g hf hg := by
    apply isClosed_iff_nhds.mpr
    intro x hx
    have ht : h (f x) = h (g x) :=
      closure_minimal (show {y | f y = g y} ⊆ {y | (h ∘ f) y = (h ∘ g) y} from
        fun _ hy ↦ congrArg h hy)
        (isClosed_eq (hh.comp hf) (hh.comp hg)) (mem_closure_iff_nhds.mpr hx)
    change f x = g x
    by_contra hn
    have hU := (hj.isOpen_range.preimage hf).mem_nhds (hpair _ _ ht hn)
    have hV := (hj.isOpen_range.preimage hg).mem_nhds (hpair _ _ ht.symm (Ne.symm hn))
    obtain ⟨D, hd, hc, hs⟩ := exists_mem_nhds_isClosed_subset (inter_mem hU hV)
    have : CompactSpace D := isCompact_iff_compactSpace.mp hc.isCompact
    choose a ha using fun y : D ↦ (show f y ∈ range j from (hs y.property).1)
    choose b hb using fun y : D ↦ (show g y ∈ range j from (hs y.property).2)
    have ca : Continuous a := by
      rw [hj.toIsEmbedding.continuous_iff, show j ∘ a = f ∘ Subtype.val from funext ha]
      exact hf.comp continuous_subtypeVal
    have cb : Continuous b := by
      rw [hj.toIsEmbedding.continuous_iff, show j ∘ b = g ∘ Subtype.val from funext hb]
      exact hg.comp continuous_subtypeVal
    have he := hc.isClosedEmbedding_subtypeVal.isClosedMap _ (KTwoHausdorff.out D a b ca cb)
    have hx' : x ∈ Subtype.val '' {y : D | a y = b y} := by
      apply isClosed_iff_nhds.mp he
      intro U hu
      obtain ⟨y, ⟨hy, hyd⟩, (heq : f y = g y)⟩ := hx _ (inter_mem hu hd)
      exact ⟨y, hy, ⟨y, hyd⟩, hj.injective ((ha ⟨y, hyd⟩).trans
        (heq.trans (hb ⟨y, hyd⟩).symm)), rfl⟩
    obtain ⟨y, (hy : a y = b y), rfl⟩ := hx'
    exact hn ((ha y).symm.trans ((congrArg j hy).trans (hb y)))

/-- A uniform cone has closed coincidence sets on compact Hausdorff domains
exactly when the base does. -/
theorem UniformCone.kTwoHausdorff_iff :
    KTwoHausdorff (UniformCone X) ↔ KTwoHausdorff X := by
  constructor
  · intro _
    exact KTwoHausdorff.of_injective continuous_base isEmbedding_base.injective
  intro _
  have : KTwoHausdorff (X × ConeHeight) := by
    constructor
    intro K _ _ _ f g hf hg
    have h₁ := KTwoHausdorff.out K (Prod.fst ∘ f) (Prod.fst ∘ g) hf.fst hg.fst
    have h₂ := isClosed_eq hf.snd hg.snd
    convert h₁.inter h₂ using 1
    ext z
    simp only [Prod.ext_iff, mem_ofPred_eq, mem_inter_iff, comp_apply]
  apply KTwoHausdorff.of_open_chart continuous_height isOpenEmbedding_of
  rintro (_ | a) (_ | b) h hn
  · exact (hn rfl).elim
  · exact (b.2.property.1.ne h).elim
  · exact mem_range_self a
  · exact mem_range_self a

/-- Splitting a nonisolated point of a compact Hausdorff space destroys
the coincidence property. -/
theorem WithOrigins.not_kTwoHausdorff [CompactSpace X] [T2Space X]
    {p : X} [(𝓝[≠] p).NeBot] {ι : Type u} [Nontrivial ι] :
    ¬KTwoHausdorff (WithOrigins X p ι) := by
  intro h
  obtain ⟨i, j, hij⟩ := exists_pair_ne ι
  have hc := h.out X (chart i) (chart j) (continuous_chart i) (continuous_chart j)
  have he : {x | (chart i : X → WithOrigins X p ι) x = chart j x} = {p}ᶜ := by
    ext x
    simp only [mem_ofPred_eq, chart_apply, mk_eq_mk_iff, true_and, mem_compl_iff,
      mem_singleton_iff]
    exact ⟨fun h e ↦ hij (h e), fun h e ↦ (h e).elim⟩
  rw [he, isClosed_compl_iff] at hc
  exact not_isOpen_singleton p hc

/-- Lattenero's Open Problem 7.1(2), with contractibility in addition. -/
theorem UniformCone.doubledEndpoint :
    CompactSpace (UniformCone OmegaOnePlusOneDoubledEndpoint) ∧
    ContractibleSpace (UniformCone OmegaOnePlusOneDoubledEndpoint) ∧
    PathConnectedSpace (UniformCone OmegaOnePlusOneDoubledEndpoint) ∧
    UniqueSequentialLimitsSpace (UniformCone OmegaOnePlusOneDoubledEndpoint) ∧
    ¬KTwoHausdorff (UniformCone OmegaOnePlusOneDoubledEndpoint) := by
  have := OmegaOnePlusOneDoubledEndpoint.uniqueSequentialLimitsSpace
  have : ContractibleSpace (UniformCone OmegaOnePlusOneDoubledEndpoint) :=
    PolishSpaces.uniformCone_contractible
  exact ⟨compactSpace_iff.mpr OmegaOnePlusOneDoubledEndpoint.compactSpace, this, inferInstance,
    UniformConeSequentialLimits.uniqueSequentialLimitsSpace_uniformCone,
    fun h ↦ WithOrigins.not_kTwoHausdorff (kTwoHausdorff_iff.mp h)⟩

end TopologyByExample
