/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.PseudoArc
import all TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37Part02
import TopologyByExample.Theorems.LocalGroupDimension
import TopologyByExample.Theorems.MapFibres
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.OpenProblems.Resolved.SmallInd
import TopologyByExample.OpenProblems.Resolved.Frames

/-!
# An open map of the pseudo-arc with nondegenerate connected fibres

The subcontinua of the pseudo-arc of a fixed intermediate Whitney size form a continuous
decomposition. The quotient map is an open map of the pseudo-arc onto a nondegenerate metrizable
continuum, all its fibres are nondegenerate continua, and the quotient has maps to the interval
with arbitrarily small fibres.

The decomposition into the members of a Whitney level is classical; the existence of Whitney sizes
and the maps of the quotient to the interval are taken from the library.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.WhitneyLevel

/-- The pseudo-arc. -/
abbrev Arc : Type := PseudoArcConstruction.Space

/-- A space all of whose points can be told apart up to `ε` by maps to the interval. -/
def SmallMaps (X : Type) [MetricSpace X] : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ r : X → unitInterval, Continuous r ∧ ∀ x y, r x = r y → dist x y < ε

theorem smallMaps_arc : SmallMaps Arc := by
  intro ε hε
  obtain ⟨f, -, hf⟩ := PseudoArcConstruction.arc_like ε hε
  exact ⟨f, f.continuous, hf⟩

theorem isChainableContinuum_arc : IsChainableContinuum Arc := by
  refine ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    fun ε hε ↦ ?_⟩
  obtain ⟨f, hs, hf⟩ := PseudoArcConstruction.arc_like ε hε
  exact ⟨f, f.continuous, hs, fun y a b ha hb ↦ hf a b (ha.trans hb.symm)⟩

theorem exists_open_map : ∃ (K : Type) (_ : MetricSpace K) (l : Arc → K), CompactSpace K ∧
    ConnectedSpace K ∧ Nontrivial K ∧ SmallMaps K ∧ Continuous l ∧ IsOpenMap l ∧
    Function.Surjective l ∧ ∀ k, IsPreconnected (l ⁻¹' {k}) ∧ (l ⁻¹' {k}).Nontrivial := by
  have hnest := PseudoArcConstruction.hasNestedSubcontinua
  obtain ⟨w, hw, hw0, -, hwm⟩ := Solutions.TbeOp0932.exists_whitney_size Arc
  obtain ⟨a, b, hab⟩ := exists_pair_ne Arc
  have htop : 0 < w ⊤ := by
    rw [← hw0 a]
    refine hwm (lt_of_le_not_ge (fun x _ ↦ mem_univ x) fun h ↦ hab ?_)
    exact (mem_singleton_iff.1 (h (mem_univ b))).symm
  obtain ⟨t, ht0, ht1⟩ := exists_between htop
  obtain ⟨q, hq, hqp⟩ := Solutions.TbeOp0932.exists_continuous_level hnest w hw hwm hw0 ht0 ht1
  have hqe : ∀ x z, z ∈ q x → q z = q x := fun x z hz ↦
    Solutions.TbeOp0932.level_unique hnest hwm (hqp z).2.1 (hqp x).2.1 ⟨z, (hqp z).1, hz⟩
      ((hqp z).2.2.trans (hqp x).2.2.symm)
  have hfib : ∀ x z, q z = q x ↔ z ∈ q x := fun x z ↦
    ⟨fun h ↦ h ▸ (hqp z).1, hqe x z⟩
  let l : Arc → range q := rangeFactorization q
  have hl : Continuous l := hq.subtype_mk _
  have hls : Function.Surjective l := rangeFactorization_surjective
  have hle : ∀ x z, l z = l x ↔ z ∈ q x := fun x z ↦ by
    rw [← hfib x z]
    exact Subtype.ext_iff
  have hcpt : CompactSpace (range q) := isCompact_iff_compactSpace.1 (isCompact_range hq)
  have hpre : ∀ k : range q, ∃ x, l ⁻¹' {k} = q x := by
    intro k
    obtain ⟨x, rfl⟩ := hls k
    exact ⟨x, by ext z; exact hle x z⟩
  have hlopen : IsOpenMap l := by
    intro O hO
    rw [isOpen_iff_mem_nhds]
    rintro _ ⟨x, hx, rfl⟩
    have h1 : {N : NonemptyCompacts Arc | ((N : Set Arc) ∩ O).Nonempty} ∈ 𝓝 (q x) :=
      (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hO).mem_nhds ⟨x, (hqp x).1, hx⟩
    filter_upwards [continuous_subtypeVal.continuousAt.preimage_mem_nhds h1] with k hk
    obtain ⟨y, rfl⟩ := hls k
    obtain ⟨z, hz, hzO⟩ := hk
    exact ⟨z, hzO, (hle y z).2 hz⟩
  have hconn : ConnectedSpace (range q) := hls.connectedSpace hl
  have hnt : Nontrivial (range q) := by
    obtain ⟨y, hy⟩ : ∃ y, y ∉ q a := by
      by_contra! h
      have : q a = ⊤ := le_antisymm (fun x _ ↦ mem_univ x) fun x _ ↦ h x
      exact ht1.ne (by rw [← this, (hqp a).2.2])
    exact ⟨l y, l a, fun h ↦ hy ((hle a y).1 h)⟩
  have hnestK : HasNestedSubcontinua (range q) := by
    intro A B hA hAp hB hBp ⟨k, hkA, hkB⟩
    have hp : ∀ S : Set (range q), IsPreconnected S → IsPreconnected (l ⁻¹' S) := fun S hS ↦
      MapFibres.isPreconnected_preimage_of_isOpenMap hlopen (fun k ↦ by
        obtain ⟨x, hx⟩ := hpre k
        rw [hx]
        exact (hqp x).2.1) hS
    obtain ⟨x, rfl⟩ := hls k
    rcases hnest (l ⁻¹' A) (l ⁻¹' B) (hA.isClosed.preimage hl).isCompact (hp A hAp)
      (hB.isClosed.preimage hl).isCompact (hp B hBp) ⟨x, hkA, hkB⟩ with h | h
    · exact .inl ((preimage_subset_preimage_iff (by rw [hls.range_eq]; exact subset_univ _)).1 h)
    · exact .inr ((preimage_subset_preimage_iff (by rw [hls.range_eq]; exact subset_univ _)).1 h)
  refine ⟨range q, inferInstance, l, hcpt, hconn, hnt, fun ε hε ↦
    TierS.Op0088.small_fibers hnestK isChainableContinuum_arc hl hls hε, hl, hlopen, hls,
    fun k ↦ ?_⟩
  obtain ⟨x, hx⟩ := hpre k
  rw [hx]
  refine ⟨(hqp x).2.1.isPreconnected, ?_⟩
  by_contra h
  have h1 : q x = {x} := by
    refine le_antisymm (fun z hz ↦ ?_) fun z hz ↦ ?_
    · exact mem_singleton_iff.2 (not_nontrivial_iff.1 h hz (hqp x).1)
    · rw [mem_singleton_iff.1 hz]
      exact (hqp x).1
  exact ht0.ne' (by rw [← (hqp x).2.2, h1, hw0])

/-- The product of a compact zero-dimensional metrizable space and a space with small maps to the
interval has covering dimension at most one. -/
theorem coveringDimLe_prod {S X : Type} [TopologicalSpace S] [CompactSpace S] [MetrizableSpace S]
    (hS : SmallInductiveDimLe 0 S) [MetricSpace X] [CompactSpace X] (hX : SmallMaps X) :
    TopologyByExample.CoveringDimLe (S × X) 1 := by
  let _ : MetricSpace S := metrizableSpaceMetric S
  have h1 : TopologyByExample.CoveringDimLe (S × unitInterval) 1 :=
    Frames.coveringDimLe_one_of_small (SmallInd.prod_of_zero hS Frames.small_interval)
  refine MonotoneLight.coveringDimLe_of_small_fibres h1 fun m U hU hUc ↦ ?_
  obtain ⟨δ, hδ, hδU⟩ := lebesgue_number_lemma_of_metric (isCompact_univ (X := S × X)) hU hUc.ge
  obtain ⟨r, hr, hrs⟩ := hX δ hδ
  refine ⟨⟨fun z ↦ (z.1, r z.2), by fun_prop⟩, fun x T _ _ hT ↦ ?_⟩
  obtain ⟨i, hi⟩ := hδU x (mem_univ x)
  refine ⟨i, fun y hy ↦ hi ?_⟩
  have h := hT y hy
  simp only [ContinuousMap.coe_mk, Prod.mk.injEq] at h
  rw [Metric.mem_ball, Prod.dist_eq, h.1, dist_self]
  exact max_lt hδ (hrs _ _ h.2)

theorem coveringDimLe_arc : TopologyByExample.CoveringDimLe Arc 1 := by
  have h : SmallInductiveDimLe 0 Unit := fun x U hU hx ↦ ⟨univ, isOpen_univ, mem_univ _,
    fun y _ ↦ by rwa [Subsingleton.elim y x], frontier_univ⟩
  exact TopologyByExample.Homeomorph.coveringDimLe_of_homeomorph (Homeomorph.uniqueProd Unit Arc)
    (coveringDimLe_prod h smallMaps_arc)

end TopologyByExample.OpenProblems.Resolved.WhitneyLevel
