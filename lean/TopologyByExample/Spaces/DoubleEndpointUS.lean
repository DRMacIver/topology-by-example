/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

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
