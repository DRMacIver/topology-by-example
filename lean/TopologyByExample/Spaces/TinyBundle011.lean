/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.TinyBundle006
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.SparseTwin085
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Spaces.TinyBundle011`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.LambdaPseudocompact
section _Consolidated_001

/-!
# Pseudocompactness of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- An unbounded continuous real function grows on a closed sequence avoiding a countable set. -/
theorem exists_closed_unbounded_sequence {f : ℝ → ℝ} (hf : Continuous f)
    (hu : ¬BddAbove (range f)) {D : Set ℝ} (hD : D.Countable) :
    ∃ x : ℕ → ℝ, IsClosed (range x) ∧ Disjoint (range x) D ∧ ∀ n : ℕ, (n : ℝ) < f (x n) := by
  have hdense : Dense Dᶜ := hD.dense_compl ℝ
  have hex (n : ℕ) : ∃ x, x ∉ D ∧ (n : ℝ) < f x := by
    obtain ⟨_, ⟨a, rfl⟩, ha⟩ := not_bddAbove_iff.1 hu (n : ℝ)
    obtain ⟨x, hx, hxn⟩ := hdense.inter_open_nonempty {x | (n : ℝ) < f x}
      (isOpen_lt continuous_const hf) ⟨a, ha⟩
    exact ⟨x, hxn, hx⟩
  choose x hx hxn using hex
  refine ⟨x, ?_, ?_, hxn⟩
  · apply isClosed_range_of_not_tendsto
    intro l φ hφ hc
    have hn : Tendsto (fun n ↦ (φ n : ℝ)) atTop atTop :=
      tendsto_natCast_atTop_atTop.comp hφ.tendsto_atTop
    have hlarge : Tendsto (fun n ↦ f (x (φ n))) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ (hxn (φ n)).le) hn
    exact not_tendsto_atTop_of_tendsto_nhds (hf.continuousAt.tendsto.comp hc) hlarge
  · apply disjoint_left.2
    rintro _ ⟨n, rfl⟩ hn
    exact hx n hn

namespace GillmanJerisonLambda

/-- A continuous function unbounded above on Λ is already unbounded on its real subspace. -/
theorem not_bddAbove_real_restriction {f : GillmanJerisonLambda → ℝ} (hf : Continuous f)
    (hu : ¬BddAbove (range f)) : ¬BddAbove (range (f ∘ real)) := by
  rintro ⟨M, hM⟩
  apply hu
  refine ⟨M, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact denseRange_real.induction_on x (isClosed_le hf continuous_const)
    (fun y ↦ hM ⟨y, rfl⟩)

/-- Every continuous real function on Λ is bounded above. -/
theorem bddAbove_range {f : GillmanJerisonLambda → ℝ} (hf : Continuous f) :
    BddAbove (range f) := by
  by_contra hu
  obtain ⟨x, hxclosed, hxdis, hxlarge⟩ := exists_closed_unbounded_sequence
    (hf.comp continuous_real) (not_bddAbove_real_restriction hf hu)
    (countable_range (Nat.cast : ℕ → ℝ))
  obtain ⟨M, hM⟩ := (isCompact_lifted_hull hxclosed hxdis).bddAbove_image hf.continuousOn
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hle : f (real (x n)) ≤ M :=
    hM ⟨real (x n), real_mem_lifted_hull (mem_range_self n), rfl⟩
  have hgt : (n : ℝ) < f (real (x n)) := hxlarge n
  exact (hn.trans hgt).not_ge hle

/-- Every continuous real function on Λ is bounded below. -/
theorem bddBelow_range {f : GillmanJerisonLambda → ℝ} (hf : Continuous f) :
    BddBelow (range f) := by
  obtain ⟨M, hM⟩ := bddAbove_range hf.neg
  refine ⟨-M, ?_⟩
  rintro _ ⟨x, rfl⟩
  have h : -f x ≤ M := hM ⟨x, rfl⟩
  linarith

instance : PseudocompactSpace GillmanJerisonLambda where
  bddAbove_and_bddBelow_range f := ⟨bddAbove_range f.continuous, bddBelow_range f.continuous⟩

/-- Λ is not normal. -/
theorem not_normalSpace : ¬NormalSpace GillmanJerisonLambda := by
  intro h
  let := h
  exact not_countablyCompactSpace (countablyCompactSpace_of_limitPointCompact
    limitPointCompact_of_normalSpace_of_pseudocompactSpace)

/-- Λ is not realcompact. -/
theorem not_realcompactSpace : ¬RealcompactSpace GillmanJerisonLambda := by
  intro h
  let := h
  let : CompactSpace GillmanJerisonLambda := RealcompactSpace.compactSpace
  exact not_countablyCompactSpace inferInstance

/-- The function n ↦ n on the closed natural-number subspace has no continuous extension. -/
theorem not_exists_natural_unbounded_extension :
    ¬∃ g : GillmanJerisonLambda → ℝ, Continuous g ∧ ∀ n : ℕ, g (natural n) = n := by
  rintro ⟨g, hg, he⟩
  obtain ⟨M, hM⟩ := bddAbove_range hg
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hle := hM (mem_range_self (natural n))
  rw [he n] at hle
  exact hn.not_ge hle

end GillmanJerisonLambda
end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.DoubleEndpointUS
section _Consolidated_002

/-!
# Sequential limits at a doubled endpoint

Splitting a point of a Hausdorff space preserves uniqueness of sequential limits if the
complement of the point is sequentially closed. For a non-isolated point of a compact space
the sheets are compact open sets with noncompact intersection. Both phenomena occur at the
first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology OnePoint

namespace TopologyByExample

namespace WithOrigins

variable {X I : Type*} [TopologicalSpace X] {p : X}

/-- Splitting a point which is inaccessible by sequences preserves uniqueness of limits. -/
theorem uniqueSequentialLimitsSpace [T2Space X] (hp : IsSeqClosed ({p}ᶜ : Set X)) :
    UniqueSequentialLimitsSpace (WithOrigins X p I) where
  eq_of_tendsto {u a b} ha hb := by
    obtain ⟨x, i, rfl⟩ := exists_mk a
    obtain ⟨y, j, rfl⟩ := exists_mk b
    have hx : Tendsto (proj ∘ u) atTop (𝓝 x) := (continuous_proj.tendsto _).comp ha
    have hy : Tendsto (proj ∘ u) atTop (𝓝 y) := (continuous_proj.tendsto _).comp hb
    refine mk_eq_mk_iff.mpr ⟨tendsto_nhds_unique hx hy, fun h ↦ ?_⟩
    subst x
    by_contra hij
    have he : ∀ᶠ n in atTop, proj (u n) ≠ p := by
      filter_upwards [ha.eventually ((isOpen_range_chart i).mem_nhds ⟨p, rfl⟩),
        hb.eventually ((isOpen_range_chart j).mem_nhds ⟨y, rfl⟩)] with n hi hj
      obtain ⟨z, hz⟩ := hi
      rw [← hz] at hj ⊢
      intro hz'
      change z = p at hz'
      subst z
      exact hij (origin_mem_range_chart_iff.mp hj)
    obtain ⟨N, hN⟩ := eventually_atTop.mp he
    exact hp (fun n ↦ hN (n + N) (Nat.le_add_left _ _)) (hx.comp (tendsto_add_atTop_nat N)) rfl

/-- Splitting a non-isolated point in a compact Hausdorff space destroys coherence. -/
theorem not_coherentSpace [T2Space X] [CompactSpace X] [(𝓝[≠] p).NeBot] [Nontrivial I] :
    ¬CoherentSpace (WithOrigins X p I) := by
  intro h
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  have hk := h.isCompact_inter _ _ (isCompact_range (continuous_chart i))
    (IsOpen.isSaturated (isOpen_range_chart i)) (isCompact_range (continuous_chart j))
    (IsOpen.isSaturated (isOpen_range_chart j))
  have hc := ((isOpenEmbedding_chart i).isInducing.isCompact_preimage' hk inter_subset_left)
  have he : chart i ⁻¹' (range (chart i) ∩ range (chart j) : Set (WithOrigins X p I)) =
      {p}ᶜ := by
    ext x
    simp only [mem_preimage, mem_inter_iff, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨_, h'⟩ rfl
      exact hij (origin_mem_range_chart_iff.mp h')
    · exact fun hx ↦ ⟨mem_range_self _, x, mk_eq_mk_of_ne hx j i⟩
  rw [he] at hc
  exact not_isOpen_singleton p (by simpa using hc.isClosed.isOpen_compl)

end WithOrigins

namespace OmegaOnePlusOneDoubledEndpoint

open WithOrigins

/-- No sequence of countable ordinals converges to an endpoint. -/
theorem uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace OmegaOnePlusOneDoubledEndpoint :=
  WithOrigins.uniqueSequentialLimitsSpace (by
    rw [OnePoint.compl_infty]
    exact OmegaOnePlusOne.isSeqClosed_range_coe)

/-- The two compact sheets intersect in the noncompact space of countable ordinals. -/
theorem not_coherentSpace : ¬CoherentSpace OmegaOnePlusOneDoubledEndpoint :=
  WithOrigins.not_coherentSpace

/-- The sheets form an open cover by compact Hausdorff spaces. -/
theorem locallyCompactSpace : LocallyCompactSpace OmegaOnePlusOneDoubledEndpoint :=
  inferInstance

/-- The countable ordinals accumulate at the endpoints but every countable subset is bounded. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace OmegaOnePlusOneDoubledEndpoint := by
  intro h
  have hm : origin false ∈ closure (range embed) := by
    have hd : (∞ : OnePoint OmegaOne) ∈ closure (range ((↑) : OmegaOne → OnePoint OmegaOne)) := by
      rw [OnePoint.denseRange_coe.closure_range]
      trivial
    have ht := image_closure_subset_closure_image (continuous_chart (p := ∞) false)
      (s := range ((↑) : OmegaOne → OnePoint OmegaOne)) (mem_image_of_mem _ hd)
    rwa [← range_comp] at ht
  obtain ⟨C, hC, hcnt, hcl⟩ := h.out _ _ hm
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hcnt.preimage isOpenEmbedding_embed.injective)
  have hK : IsClosed (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic b) :=
    ((OmegaOne.isCompact_Iic b).image continuous_coe).isClosed
  have hs : C ⊆ proj ⁻¹' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic b) := by
    intro x hx
    obtain ⟨a, rfl⟩ := hC hx
    exact ⟨a, hb hx, rfl⟩
  exact OnePoint.infty_notMem_range_coe (image_subset_range _ _
    (closure_minimal hs (hK.preimage continuous_proj) hcl))

end OmegaOnePlusOneDoubledEndpoint

end TopologyByExample
end

end _Consolidated_002
