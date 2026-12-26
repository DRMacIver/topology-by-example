/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.ScatteredMetricRefinement
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.Perfect

/-!
# A countably compact scattered space which maps onto the unit interval

Under the Continuum Hypothesis there is a locally compact, scattered, countably compact Hausdorff
space of cardinality `ℵ₁` with a continuous map onto the unit interval. It is the scattered
refinement of `TopologyByExample.Theorems.ScatteredMetricRefinement`, for a list of all countable
sets of points. We also show that a continuous real function on a compact scattered space has a
countable range, so such a space is not compact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Resolved.ScatteredOnto

/-- A continuous real function on a compact scattered space has a countable range. -/
theorem countable_range_of_scattered {K : Type} [TopologicalSpace K] [CompactSpace K]
    [ScatteredSpace K] {f : K → ℝ} (hf : Continuous f) : (range f).Countable := by
  by_contra hc
  obtain ⟨D, hD, ⟨y₀, hy₀⟩, hDf⟩ :=
    exists_perfect_nonempty_of_isClosed_of_not_countable (isCompact_range hf).isClosed hc
  let K' : Set K := f ⁻¹' D
  have : CompactSpace K' := isCompact_iff_compactSpace.1 (hD.isClosed.preimage hf).isCompact
  let g : K' → D := fun x ↦ ⟨f x.val, x.property⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hgs : Function.Surjective g := fun y ↦ by
    obtain ⟨x, hx⟩ := hDf y.property
    exact ⟨⟨x, (congrArg (· ∈ D) hx).mpr y.property⟩, Subtype.ext hx⟩
  obtain ⟨E, hE, hEs, hmin⟩ := exists_compact_surjective_zorn_subset hg hgs
  have hS : ScatteredSpace E := ScatteredSpace.of_injective
    (f := fun x : E ↦ x.val.val) (Subtype.val_injective.comp Subtype.val_injective)
    (continuous_subtypeVal.comp continuous_subtypeVal)
  obtain ⟨x₀, hx₀, -⟩ := hEs.symm.subset (mem_univ (⟨y₀, hy₀⟩ : D))
  obtain ⟨x, -, U, hU, hUx⟩ :=
    scatteredSpace_iff_exists_isolated.1 hS Set.univ ⟨⟨x₀, hx₀⟩, trivial⟩
  rw [inter_univ] at hUx
  have hx : IsOpen ({x} : Set E) := isOpen_singleton_iff_nhds_eq_pure x |>.2
    (le_antisymm (le_pure_iff.2 (mem_of_superset hU hUx)) (pure_le_nhds x))
  have hgE : Continuous (E.domRestrict g) := hg.comp continuous_subtypeVal
  refine hmin {x}ᶜ (fun h ↦ (h.symm.subset (mem_univ x)) rfl) hx.isClosed_compl ?_
  have hcl : IsClosed (Subtype.val '' (E.domRestrict g '' {x}ᶜ) : Set ℝ) :=
    ((hx.isClosed_compl.isCompact.image hgE).image continuous_subtypeVal).isClosed
  have h1 : ∀ y : D, y ≠ E.domRestrict g x → y ∈ E.domRestrict g '' {x}ᶜ := fun y hy ↦ by
    obtain ⟨z, hz, rfl⟩ := hEs.symm.subset (mem_univ y)
    exact ⟨⟨z, hz⟩, fun h ↦ hy (congrArg (E.domRestrict g) h), rfl⟩
  refine eq_univ_of_forall fun y ↦ ?_
  by_cases hy : y = E.domRestrict g x
  · have h2 : y.val ∈ (Subtype.val '' (E.domRestrict g '' {x}ᶜ) : Set ℝ) := by
      refine hcl.closure_subset (mem_closure_iff_nhds.2 fun V hV ↦ ?_)
      obtain ⟨z, ⟨hzV, hzD⟩, hzy⟩ := accPt_iff_nhds.1 (hD.preperfect y.val y.property) V hV
      exact ⟨z, hzV, ⟨z, hzD⟩, h1 _ fun h ↦ hzy (congrArg Subtype.val (h.trans hy.symm)), rfl⟩
    obtain ⟨z, hz, hzy⟩ := h2
    exact Subtype.ext hzy ▸ hz
  · exact h1 y hy

section Refinement

open Conj3ScatteredNormalZD CHScattered OrdinalCombinatorics

attribute [local instance] Conj3ScatteredNormalZD.instOrderBotOmegaOne
  Conj3ScatteredNormalZD.instSuccOrderOmegaOne

private theorem exists_data (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) : ∃ (D : StageData I)
    (e : OmegaOne ≃ I), (∀ p, D.proj p = e p.coordIdx) ∧
      ∀ u : ℕ → Point, ∃ γ, D.guess γ = range u := by
  have h1 : #OmegaOne = ℵ₁ := by
    simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
  have h2 : #I = ℵ₁ := (mk_Icc_real zero_lt_one).trans hCH
  have h3 : #(ℕ → Point) = ℵ₁ := by
    rw [mk_arrow, mk_nat, lift_aleph0, lift_id, cardinal_point, ← hCH, continuum_power_aleph0]
  obtain ⟨e⟩ := Cardinal.eq.1 (h1.trans h2.symm)
  obtain ⟨g⟩ := Cardinal.eq.1 (h1.trans h3.symm)
  exact ⟨⟨fun p ↦ e p.coordIdx, fun γ ↦ range (g γ)⟩, e, fun p ↦ rfl, fun u ↦
    ⟨g.symm u, by simp⟩⟩

private theorem exists_accPt {D : StageData I} {e : OmegaOne ≃ I}
    (he : ∀ p, D.proj p = e p.coordIdx) (hg : ∀ u : ℕ → Point, ∃ γ, D.guess γ = range u)
    {u : ℕ → SpaceOf D} (hu : Function.Injective u) : ∃ x, AccPt x (𝓟 (range u)) := by
  by_contra! h
  have hcl : IsClosed (range u) := isClosed_iff_accPt.2 fun x hx ↦ (h x hx).elim
  obtain ⟨t, -, ht⟩ := isCompact_univ.exists_mapClusterPt (f := atTop)
    (u := fun n ↦ projOf D (u n)) (by simp)
  obtain ⟨γ, hγ⟩ := hg u
  obtain ⟨β, hβ⟩ := exists_bound_below_of_countable (Set.countable_range (u : ℕ → Point))
  let δ := max (max γ β) (e.symm t)
  let p : Point := ⟨Order.succ δ, e.symm t, 0, (le_max_right _ _).trans (Order.le_succ δ)⟩
  have hδ : δ < p.level := Order.lt_succ δ
  have hβp : β < p.level := ((le_max_right γ β).trans (le_max_left _ _)).trans_lt hδ
  have hγp : γ < p.level := ((le_max_left γ β).trans (le_max_left _ _)).trans_lt hδ
  have hnc : NonCompactNear D (N D) p.level (closureBelow (N D) p.level (D.guess γ))
      (D.proj p) := by
    intro s k _
    let K : Set (SpaceOf D) := ⋃ w ∈ s, nhdSet D w 0
    have hK : IsCompact K :=
      s.finite_toSet.isCompact_biUnion fun w _ ↦ isCompact_nhdSet D w 0
    have hfin : {n | u n ∈ K}.Finite := by
      by_contra hinf
      obtain ⟨x, -, hx⟩ := (Set.Infinite.image hu.injOn hinf).exists_accPt_of_subset_isCompact hK
        (by rintro _ ⟨n, hn, rfl⟩; exact hn)
      exact h x (hx.mono (principal_mono.2 (image_subset_range u _)))
    have hball := Nat.frequently_atTop_iff_infinite.1 (ht.frequently
      (Metric.ball_mem_nhds t (by positivity : (0 : ℝ) < 1 / (k + 1))))
    obtain ⟨n, hn, hnK⟩ := (hball.sdiff hfin).nonempty
    refine ⟨u n, ⟨(hβ (mem_range_self n)).trans hβp, fun m ↦ ⟨u n, mem_N D (u n) m, ?_⟩⟩, hnK, ?_⟩
    · rw [hγ]
      exact mem_range_self n
    · rw [he p, e.apply_symm_apply]
      exact hn
  have hp : (p : SpaceOf D) ∈ closure (range u) := by
    refine (mem_closure_iff_nhds_basis (nhds_hasBasis_nhdSet D p)).2 fun k _ ↦ ?_
    obtain ⟨q, hq, _, hqm⟩ := hits_closureBelow D (bot_le.trans_lt hγp).ne' hγp.le rfl hnc k
    obtain ⟨m, hm⟩ := open_like_N D p k hq
    obtain ⟨a, ham, ha⟩ := hqm m
    exact ⟨a, hγ ▸ ha, hm ham⟩
  exact lt_asymm (hβ (hcl.closure_subset hp)) hβp

/-- Under the Continuum Hypothesis there is a locally compact scattered countably compact space of
size `ℵ₁` which maps onto the unit interval. -/
theorem exists_space (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) : ∃ (Z : Type) (_ : TopologicalSpace Z),
    T2Space Z ∧ WeaklyLocallyCompactSpace Z ∧ ScatteredSpace Z ∧
    CountablyCompactSpace Z ∧ #Z = ℵ₁ ∧
    ∃ g : Z → I, Continuous g ∧ Function.Surjective g := by
  obtain ⟨D, e, he, hg⟩ := exists_data hCH
  refine ⟨SpaceOf D, inferInstance, inferInstance, ⟨fun p ↦ ⟨nhdSet D p 0, isCompact_nhdSet D p 0,
    (isOpen_nhdSet D p 0).mem_nhds (mem_N D p 0)⟩⟩, inferInstance, ?_, cardinal_point,
    projOf D, continuous_projOf D, fun t ↦ ⟨(⟨e.symm t, e.symm t, 0, le_rfl⟩ : Point), ?_⟩⟩
  · refine countablyCompactSpace_of_limitPointCompact fun s hs ↦ ?_
    obtain ⟨x, hx⟩ := exists_accPt he hg (u := fun n ↦ (hs.natEmbedding s n).val)
      (Subtype.val_injective.comp (hs.natEmbedding s).injective)
    refine ⟨x, hx.mono (principal_mono.2 ?_)⟩
    rintro _ ⟨n, rfl⟩
    exact (hs.natEmbedding s n).property
  · exact (he _).trans (e.apply_symm_apply t)

end Refinement

end TopologyByExample.OpenProblems.Resolved.ScatteredOnto

end
