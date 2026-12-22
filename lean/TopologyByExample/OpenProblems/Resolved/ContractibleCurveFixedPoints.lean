/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Theorems.PeanoRecognition
import TopologyByExample.Theorems.PathToArc
import all TopologyByExample.Theorems.LeafBundle001
import all TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37Part02

/-!
# Fixed points in contractible compacta of dimension at most one

A separation of the intersection of two subcontinua would give a circle map
on their union without a real lift. Dimension gives an extension to the whole
space and contractibility then gives a lift. The resulting dendroid has the
fixed-point property by the indecomposable subcontinuum criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Resolved.ContractibleCurveFixedPoints

variable {X : Type} [MetricSpace X] [CompactSpace X] [ContractibleSpace X]
    [DimAtMostOneSpace X]

omit [CompactSpace X] in
private theorem overlap {A B : Set X} (ha : IsCompact A) (hA : IsConnected A)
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

open Solutions.TbeOp0058

private theorem fixed : FixedPointProperty X := by
  refine ⟨fun f hf ↦ ?_⟩
  nontriviality X
  have hc : IsContinuum X := ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  have hu : IsHereditarilyUnicoherent X := ⟨hc, fun _ _ h k ↦ overlap h.1 h.2 k.1 k.2⟩
  have hd : IsDendroid X := ⟨⟨hc, inferInstance⟩,
    arcConnectedSpace_iff_injectivelyPathConnectedSpace.mpr
      injectivelyPathConnectedSpace_of_t2_pathPreconnected, hu⟩
  rcases Solutions.TbeOp0250.hit_or_fixed hu hf with hp | ⟨K, hk, hk', hi, -⟩
  · exact hp
  have : Nontrivial K := hi.1.1
  have : CompactSpace K := hi.1.2.1
  have : ConnectedSpace K := hi.1.2.2.1
  have hp (x y : K) : Joined x y := by
    by_cases he : x.val = y.val
    · rw [Subtype.ext he]
    obtain ⟨p, hp⟩ := hd.2.1.exists_arc x.val y.val he
    have hs := arc_subset (hereditary hd) hk hk' hp
      (p.source.symm ▸ x.property) (p.target.symm ▸ y.property)
    exact ⟨⟨⟨fun t ↦ ⟨p t, hs (mem_range_self t)⟩, p.continuous.subtype_mk _⟩,
      Subtype.ext p.source, Subtype.ext p.target⟩⟩
  exfalso
  apply not_indecomposable hp
  intro A B ha hA hb hB he
  by_contra! hn
  have hneA : A.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty.mp h, empty_union] at he
    exact hn.2 he
  have hneB : B.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty.mp h, union_empty] at he
    exact hn.1 he
  exact hi.2 ⟨hi.1, A, B, ha, ⟨hneA, hA⟩, hn.1, hb, ⟨hneB, hB⟩, hn.2, he⟩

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
  exact (Homeomorph.fixedPointProperty_iff e).mpr fixed

/-- No contractible compact Polish space of dimension at most one lacks fixed points. -/
public theorem disproved : ¬ FrontierMined.PolishObstructionRowMUA11622 := by
  rintro ⟨Y, _, _, _, _, _, hn, _⟩
  exact hn fixedPointProperty_of_contractible_dimAtMostOne

end TopologyByExample.OpenProblems.Resolved.ContractibleCurveFixedPoints
