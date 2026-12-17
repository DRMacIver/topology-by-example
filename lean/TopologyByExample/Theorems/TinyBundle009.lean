/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Order.IsLocallyClosed
public import Mathlib.Topology.Separation.NotNormal
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin022

/-!
# `TopologyByExample.Theorems.TinyBundle009`

Antichain bundle of 5 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClosedDiscreteContinuum
section _Consolidated_001

/-!
# Closed discrete sets of the cardinality of the continuum

We consider spaces with a closed discrete subset of cardinality at least `𝔠`, stated as
`∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s`, and record Jones's lemma in the form of
implications: such a space, if separable, is neither normal nor countably paracompact; and it does
not have countable extent, since `𝔠` is uncountable.

## Main statements

* `TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le`,
  `TopologyByExample.not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le`: Jones's
  lemma, for normality and for countable paracompactness.
* `TopologyByExample.not_countableExtent_of_exists_closed_discrete_continuum_le`: such a space does
  not have countable extent.
* `TopologyByExample.Homeomorph.exists_closed_discrete_continuum_le_iff`: the property is
  invariant under homeomorphism.

## Tags

Jones's lemma, closed discrete set, continuum, normal, countably paracompact, extent

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- **Jones's lemma.** A separable space with a closed discrete subset of cardinality at least
`𝔠` is not normal. -/
theorem not_normalSpace_of_exists_closed_discrete_continuum_le [SeparableSpace X]
    (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) : ¬NormalSpace X := by
  obtain ⟨s, hs, hd, hmk⟩ := h
  have := hd.to_subtype
  exact hs.not_normal_of_continuum_le_mk hmk

/-- **Jones's lemma** for countable paracompactness. A separable space with a closed discrete
subset of cardinality at least `𝔠` is not countably paracompact. -/
theorem not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le [SeparableSpace X]
    (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) : ¬CountablyParacompactSpace X := by
  obtain ⟨s, hs, hd, hmk⟩ := h
  have := hd.to_subtype
  exact hs.not_countablyParacompactSpace_of_continuum_le_mk hmk

/-- A space with a closed discrete subset of cardinality at least `𝔠` does not have countable
extent: that subset is uncountable and has no accumulation point. -/
theorem not_countableExtent_of_exists_closed_discrete_continuum_le
    (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) :
    ¬∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  obtain ⟨s, hs, hd, hmk⟩ := h
  intro hX
  have hc := countableExtent_iff.1 hX s hs hd
  rw [← le_aleph0_iff_set_countable] at hc
  exact (aleph0_lt_continuum.trans_le hmk).not_ge hc

namespace Homeomorph

private theorem exists_closed_discrete_continuum_le_of (e : X ≃ₜ Y)
    (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) :
    ∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨s, hs, hd, hmk⟩ := h
  refine ⟨e '' s, e.isClosed_image.2 hs, hd.image e.isInducing, ?_⟩
  rw [← Cardinal.lift_le.{u}, lift_continuum, mk_image_eq_lift _ _ e.injective,
    ← lift_continuum.{v, u}, Cardinal.lift_le]
  exact hmk

/-- Having a closed discrete subset of cardinality at least `𝔠` is invariant under
homeomorphism. -/
theorem exists_closed_discrete_continuum_le_iff (e : X ≃ₜ Y) :
    (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) ↔
      ∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  ⟨exists_closed_discrete_continuum_le_of e, exists_closed_discrete_continuum_le_of e.symm⟩

end Homeomorph

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.MetricSigmaBasis
section _Consolidated_002

/-!
# Sigma-locally finite bases from small open covers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set TopologicalSpace Topology Metric
namespace TopologyByExample

/-- Locally finite open covers of arbitrarily small diameter form a sigma-locally finite basis. -/
theorem sigmaLocallyFiniteBase_of_small_covers {X : Type*} [PseudoMetricSpace X]
    (B : ℕ → Set (Set X)) (ho : ∀ n v, v ∈ B n → IsOpen v)
    (hc : ∀ n, ⋃₀ B n = univ)
    (hf : ∀ n, LocallyFinite (fun v : B n ↦ (v : Set X)))
    (hs : ∀ ε > (0 : ℝ), ∃ n, ∀ v ∈ B n, ∀ x ∈ v, ∀ y ∈ v, dist x y < ε) :
    SigmaLocallyFiniteBase X := by
  refine ⟨⟨B, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, hf⟩⟩
  · intro v hv
    obtain ⟨n, hn⟩ := mem_iUnion.1 hv
    exact ho n v hn
  · intro x u hxu hu
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hu x hxu
    obtain ⟨n, hn⟩ := hs ε hε
    have hx : x ∈ ⋃₀ B n := by rw [hc]; trivial
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 hx
    refine ⟨v, mem_iUnion.2 ⟨n, hv⟩, hxv, fun y hyv ↦ hball ?_⟩
    exact hn v hv y hyv x hxv

/-- Every pseudometric space has a sigma-locally finite basis. -/
theorem sigmaLocallyFiniteBase_of_pseudoMetricSpace {X : Type*} [PseudoMetricSpace X] :
    SigmaLocallyFiniteBase X := by
  have hc (n : ℕ) : ∃ B : Set (Set X), (∀ v ∈ B, IsOpen v) ∧ ⋃₀ B = univ ∧
      LocallyFinite (fun v : B ↦ (v : Set X)) ∧
      ∀ v ∈ B, ∃ x : X, v ⊆ ball x (1 / ((n : ℝ) + 1)) := by
    obtain ⟨B, hBo, hB, hBf, hBU⟩ := paracompactSpace_iff_sets.1
      (inferInstance : ParacompactSpace X) (range fun x : X ↦ ball x (1 / ((n : ℝ) + 1)))
      (by rintro _ ⟨x, rfl⟩; exact isOpen_ball) (by
        apply eq_univ_of_forall
        intro x
        exact mem_sUnion.mpr ⟨_, mem_range_self x, mem_ball_self (by positivity)⟩)
    refine ⟨B, hBo, hB, hBf, ?_⟩
    intro v hv
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hBU v hv
    exact ⟨x, hx⟩
  choose B hBo hB hBf hBU using hc
  apply sigmaLocallyFiniteBase_of_small_covers B hBo hB hBf
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  refine ⟨n, ?_⟩
  intro v hv x hx y hy
  obtain ⟨z, hz⟩ := hBU n v hv
  have hxz := mem_ball.mp (hz hx)
  have hyz := mem_ball.mp (hz hy)
  have ht := dist_triangle x z y
  rw [dist_comm z y] at ht
  linarith

/-- Every metrizable space has a sigma-locally finite basis. -/
theorem sigmaLocallyFiniteBase_of_metrizableSpace {X : Type*} [TopologicalSpace X]
    [MetrizableSpace X] : SigmaLocallyFiniteBase X := by
  let := TopologicalSpace.metrizableSpaceMetric X
  exact sigmaLocallyFiniteBase_of_pseudoMetricSpace

end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
section _Consolidated_003

/-!
# Countability of sigma-locally finite bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [SigmaLocallyFiniteBase X]

private theorem secondCountableTopology_of_countable_layers
    (h : ∀ S : Set (Set X), LocallyFinite (fun s : S ↦ (s : Set X)) →
      (∀ s : S, IsOpen (s : Set X)) → {s : S | (s : Set X).Nonempty}.Countable) :
    SecondCountableTopology X := by
  obtain ⟨B, hB, hlf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  have hc (n : ℕ) : (Subtype.val '' {b : B n | (b : Set X).Nonempty}).Countable :=
    (h (B n) (hlf n) (fun b ↦ hB.isOpen (mem_iUnion.2 ⟨n, b.property⟩))).image _
  apply hB.sdiff_empty.secondCountableTopology
  apply (countable_iUnion hc).mono
  rintro s ⟨hs, hne⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 hs
  exact mem_iUnion.2 ⟨n, ⟨⟨s, hn⟩, ne_empty_iff_nonempty.1 hne, rfl⟩⟩

/-- The countable chain condition makes a sigma-locally finite base countable. -/
theorem secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : SecondCountableTopology X :=
  secondCountableTopology_of_countable_layers fun _ hlf hopen ↦
    hlf.countable_nonempty_of_ccc hccc hopen

/-- A countably compact space with a sigma-locally finite base is second countable. -/
theorem secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace
    [CountablyCompactSpace X] : SecondCountableTopology X :=
  secondCountableTopology_of_countable_layers fun _ hlf _ ↦
    hlf.finite_nonempty_of_countablyCompactSpace.countable

/-- A separable space with a sigma-locally finite base is second countable. -/
theorem secondCountableTopology_of_sigmaLocallyFiniteBase_of_separableSpace
    [SeparableSpace X] : SecondCountableTopology X :=
  secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc countableChainCondition_of_separableSpace

end TopologyByExample
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.UniformConeCategory
section _Consolidated_004

/-!
# Category and real functions on the uniform cone

Height is a nonconstant real function when the base is inhabited. An isolated
base point supplies an open interval spine, so the cone is not meagre in itself.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- Height distinguishes the apex from every height-one point. -/
theorem not_stronglyConnectedSpace [Nonempty X] : ¬StronglyConnectedSpace (UniformCone X) := by
  intro h
  let := h
  have he := StronglyConnectedSpace.apply_eq_apply
    (⟨height, continuous_height⟩ : C(UniformCone X, ℝ)) apex
    (base (Classical.arbitrary X))
  norm_num [height, apex, base, of] at he

/-- A spine over an isolated point is an open embedded copy of the positive interval. -/
theorem isOpenEmbedding_spine {x : X} (hx : IsOpen ({x} : Set X)) :
    IsOpenEmbedding (fun t : ConeHeight ↦ of (x, t)) := by
  have he : IsOpenEmbedding (Prod.mk x : ConeHeight → X × ConeHeight) := by
    refine ⟨isEmbedding_prodMkRight x, ?_⟩
    have hr : range (Prod.mk x : ConeHeight → X × ConeHeight) = {x} ×ˢ univ := by
      ext p
      constructor
      · rintro ⟨t, rfl⟩
        exact ⟨rfl, mem_univ _⟩
      · rintro ⟨hp, _⟩
        exact ⟨p.2, Prod.ext (mem_singleton_iff.mp hp).symm rfl⟩
    rw [hr]
    exact hx.prod isOpen_univ
  exact isOpenEmbedding_of.comp he

/-- An isolated base point ensures that the uniform cone is of second category. -/
theorem not_isMeagre_univ [HasIsolatedPoint X] :
    ¬IsMeagre (univ : Set (UniformCone X)) := by
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  let : LocallyCompactSpace ConeHeight := isLocallyClosed_Ioc.locallyCompactSpace
  let : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  have he := isOpenEmbedding_spine hx
  intro hm
  exact not_isMeagre_univ_of_baireSpace (X := ConeHeight)
    (hm.preimage_of_isOpenMap he.continuous he.isOpenMap)

end TopologyByExample.UniformCone
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.ConnectedCardinality
section _Consolidated_005

/-!
# Real-valued functions on small connected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Cardinal Topology
namespace TopologyByExample

/-- A connected space smaller than continuum has only constant continuous real functions. -/
theorem stronglyConnectedSpace_of_preconnectedSpace_of_cardinalityLessThanContinuum
    {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]
    (h : CardinalityLessThanContinuum X) : StronglyConnectedSpace X := by
  constructor
  intro f x y
  suffices hle : ∀ x y, f x ≤ f y from le_antisymm (hle x y) (hle y x)
  intro x y
  by_contra hxy
  have hlt : f y < f x := lt_of_not_ge hxy
  have hsub : Icc (f y) (f x) ⊆ range f :=
    (isPreconnected_range f.continuous).Icc_subset (mem_range_self y) (mem_range_self x)
  have hc : continuum ≤ #(range f) :=
    (mk_Icc_real hlt).symm ▸ mk_le_mk_of_subset hsub
  have hbound := (lift_le.mpr hc).trans (mk_range_le_lift (f := f))
  rw [lift_continuum, lift_uzero] at hbound
  exact (not_le_of_gt h) hbound

end TopologyByExample
end

end _Consolidated_005
