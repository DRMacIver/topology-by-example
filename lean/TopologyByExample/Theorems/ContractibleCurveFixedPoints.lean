/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SubcontinuumMaps
public import TopologyByExample.Theorems.PeanoRecognition
import TopologyByExample.Theorems.PathToArc
import all TopologyByExample.Theorems.LeafBundle001

/-!
# Fixed points in contractible compacta of dimension at most one

A separation of the intersection of two subcontinua would give a circle map
on their union without a real lift. Dimension gives an extension to the whole
space and contractibility then gives a lift. The resulting dendroid has the
fixed-point property by the indecomposable subcontinuum criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster
and moved into the library by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace unitInterval
namespace TopologyByExample

/-- A nondegenerate compact connected metric space in which any two points are joined by a path is
decomposable. -/
public theorem not_indecomposableSpace_of_joined {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] (hpath : ∀ x y : X, Joined x y) :
    ¬ IndecomposableSpace X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨B, hb, hne, hbase⟩ := exists_countable_basis X
  let : Countable B := hb
  let K (b : B) := connectedComponentIn (b.val)ᶜ x
  have hc (b : B) : IsClosed (K b) := by
    by_cases hx : x ∈ b.valᶜ
    · rw [show K b = _ from connectedComponentIn_eq_image hx]
      exact (hbase.isOpen b.property).isClosed_compl.isClosedMap_subtypeVal _
        isClosed_connectedComponent
    · rw [show K b = ∅ from connectedComponentIn_eq_empty hx]
      exact isClosed_empty
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hcov : ⋃ b, K b = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨p⟩ := hpath x y
    have hp := h.not_surjective_of_locallyConnected p.continuous
    unfold Function.Surjective at hp
    push Not at hp
    obtain ⟨z, hz⟩ := hp
    obtain ⟨U, hu, _, hus⟩ := hbase.exists_subset_of_mem_open
      (show z ∈ (range p)ᶜ from fun ⟨t, e⟩ ↦ hz t e)
      (isCompact_range p.continuous).isClosed.isOpen_compl
    exact mem_iUnion.mpr ⟨⟨U, hu⟩, (isPreconnected_range p.continuous).subset_connectedComponentIn
      p.source_mem_range (show range p ⊆ Uᶜ from fun _ hy e ↦ hus e hy) p.target_mem_range⟩
  obtain ⟨b, hi⟩ := nonempty_interior_of_iUnion_of_closed hc hcov
  have hn : K b ≠ univ := by
    intro e
    have hem : b.val = ∅ := eq_empty_iff_forall_notMem.mpr fun y hy ↦
      connectedComponentIn_subset (b.val)ᶜ x (show y ∈ K b by rw [e]; trivial) hy
    exact hne (hem ▸ b.property)
  exact hi.ne_empty (h.interior_eq_empty (hc b).isCompact isPreconnected_connectedComponentIn hn)

namespace ContractibleCurveFixedPoints

variable {X : Type} [MetricSpace X] [CompactSpace X] [ContractibleSpace X]
    [DimAtMostOneSpace X]

omit [CompactSpace X] in
/-- Two subcontinua of a contractible metric space of dimension at most one have
preconnected intersection. -/
public theorem overlap {A B : Set X} (ha : IsCompact A) (hA : IsConnected A)
    (hb : IsCompact B) (hB : IsConnected B) : IsPreconnected (A ∩ B) := by
  classical
  by_contra hn
  rw [isPreconnected_closed_iff] at hn
  push Not at hn
  obtain ⟨U, V, hu, hv, hs, ⟨x, hx, hxu⟩, ⟨y, hy, hyv⟩, he⟩ := hn
  have hc := ha.isClosed.inter hb.isClosed
  have hd : Disjoint (A ∩ B ∩ U) (A ∩ B ∩ V) := by
    exact disjoint_left.mpr fun z hz hw ↦
      not_nonempty_iff_eq_empty.mpr he ⟨z, hz.1, hz.2, hw.2⟩
  obtain ⟨u, hu₀, hu₁, -⟩ :=
    exists_continuous_zero_one_of_isClosed (hc.inter hu) (hc.inter hv) hd
  let v : X → ℝ := fun z ↦ 2 * Real.pi * u z
  have hv' : Continuous v := by unfold v; fun_prop
  let f : X → Circle := fun z ↦ if z ∈ A then Circle.exp (v z) else 1
  have hfa : EqOn f (fun z ↦ Circle.exp (v z)) A := fun z hz ↦ ite_eq_left hz
  have hfb : EqOn f (fun _ ↦ 1) B := by
    intro z hz
    by_cases h : z ∈ A
    · rw [hfa h]
      rcases hs ⟨h, hz⟩ with h' | h'
      · simp [v, hu₀ (show z ∈ A ∩ B ∩ U from ⟨⟨h, hz⟩, h'⟩)]
      · simp [v, hu₁ (show z ∈ A ∩ B ∩ V from ⟨⟨h, hz⟩, h'⟩)]
    exact ite_eq_right h
  have hfc : ContinuousOn f (A ∪ B) :=
    ((Circle.exp.continuous.comp hv').continuousOn.congr hfa).union_of_isClosed
      (continuousOn_const.congr hfb) ha.isClosed hb.isClosed
  obtain ⟨F, hF⟩ := PolishSpaces.circle_extension
    (ha.isClosed.union hb.isClosed).isClosedEmbedding_subtypeVal
    ⟨(A ∪ B).domRestrict f, continuousOn_iff_continuous_domRestrict.mp hfc⟩
  obtain ⟨G, hG⟩ := SatW1Warsaw.exists_lift_circle_of_contractible F
  have hl (z : X) (hz : z ∈ A ∪ B) : Circle.exp (G z) = f z :=
    (hG z).trans (hF ⟨z, hz⟩)
  have eA := SatW1Warsaw.const_of_exp_eq_one hA.isPreconnected
    (fun z ↦ G z - v z) (G.continuous.sub hv') (fun z hz ↦ by
      rw [Circle.exp_sub, hl z (Or.inl hz), hfa hz, div_self']) hx.1 hy.1
  have eB := SatW1Warsaw.const_of_exp_eq_one hB.isPreconnected G G.continuous
    (fun z hz ↦ (hl z (Or.inr hz)).trans (hfb hz)) hx.2 hy.2
  simp only [v, hu₀ (show x ∈ A ∩ B ∩ U from ⟨hx, hxu⟩),
    hu₁ (show y ∈ A ∩ B ∩ V from ⟨hy, hyv⟩), Pi.zero_apply, Pi.one_apply,
    mul_zero, mul_one] at eA
  linarith [Real.pi_pos]

private theorem fixed : FixedPointProperty X := by
  refine ⟨fun f hf ↦ ?_⟩
  have hu : HereditarilyUnicoherentSpace X := by
    intro A B ha hca hb hcb
    rcases A.eq_empty_or_nonempty with rfl | hA
    · simpa using isPreconnected_empty
    rcases B.eq_empty_or_nonempty with rfl | hB
    · simpa using isPreconnected_empty
    exact overlap ha ⟨hA, hca⟩ hb ⟨hB, hcb⟩
  rcases SubcontinuumMaps.exists_fixed_or_indecomposable hu hf with hp | ⟨K, hk, hk', hn, hi, -⟩
  · exact hp
  have : Nontrivial K := hn.coe_sort
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : ConnectedSpace K := isConnected_iff_connectedSpace.mp hk'
  have : Nontrivial X := ⟨let ⟨x, _, y, _, h⟩ := hn; ⟨x, y, h⟩⟩
  have harc : ArcConnectedSpace X := arcConnectedSpace_iff_injectivelyPathConnectedSpace.mpr
    injectivelyPathConnectedSpace_of_t2_pathPreconnected
  have hp (x y : K) : Joined x y := by
    by_cases he : x.val = y.val
    · rw [Subtype.ext he]
    obtain ⟨p, hp⟩ := harc.exists_arc x.val y.val he
    have h : IsPreconnected (p ⁻¹' K) := hp.isInducing.isPreconnected_image.mp (by
      rw [image_preimage_eq_inter_range]
      exact hu _ _ hk hk'.isPreconnected (isCompact_range hp.continuous)
        (isPreconnected_range hp.continuous))
    have h₀ : (0 : I) ∈ p ⁻¹' K := by rw [mem_preimage, p.source]; exact x.property
    have h₁ : (1 : I) ∈ p ⁻¹' K := by rw [mem_preimage, p.target]; exact y.property
    have hs (t : I) : p t ∈ K := h.ordConnected.out h₀ h₁ ⟨bot_le, le_top⟩
    exact ⟨⟨⟨fun t ↦ ⟨p t, hs t⟩, p.continuous.subtype_mk _⟩,
      Subtype.ext p.source, Subtype.ext p.target⟩⟩
  exact absurd hi (not_indecomposableSpace_of_joined hp)

end ContractibleCurveFixedPoints

/-- Contractible compact metrizable spaces of dimension at most one have the fixed-point
property. -/
public theorem fixedPointProperty_of_contractible_dimAtMostOne {Y : Type*} [TopologicalSpace Y]
    [CompactSpace Y] [MetrizableSpace Y] [ContractibleSpace Y] [DimAtMostOneSpace Y] :
    FixedPointProperty Y := by
  obtain ⟨g, hg⟩ := exists_embedding_l_infty Y
  let e : Y ≃ₜ range g := hg.toHomeomorph
  have : CompactSpace (range g) := e.compactSpace
  have : ContractibleSpace (range g) := (Homeomorph.contractibleSpace_iff e).mp ‹_›
  have : DimAtMostOneSpace (range g) := (Homeomorph.dimAtMostOneSpace_iff e).mp ‹_›
  exact (Homeomorph.fixedPointProperty_iff e).mpr ContractibleCurveFixedPoints.fixed

end TopologyByExample
