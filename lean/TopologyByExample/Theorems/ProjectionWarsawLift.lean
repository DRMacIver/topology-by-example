/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Spaces.SparseTwin005
public import Mathlib.Topology.Homotopy.Lifting
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.PolishSpacesAtlasV3
import all TopologyByExample.Theorems.LeafBundle001

/-!
# The Warsaw circle is not semilocally contractible

A lift through a covering map that is continuous on every path must be
continuous on any semilocally contractible domain. Apply homotopy lifting
to the contraction of each neighbourhood, starting at its constant end.

On the Warsaw circle, assign angle zero to the limit segment and a full
turn to the entire oscillating graph. Interpolate along the closing arc.
Exponentiating gives a continuous map. Every path misses some tail of the
graph, so the angle is continuous along every path, but it is discontinuous
at the limit segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.IndependentProjection

/-- A lift continuous along paths is continuous on a semilocally contractible space. -/
theorem continuous_of_pathwise_lift {X E Y : Type*} [TopologicalSpace X]
    [TopologicalSpace E] [TopologicalSpace Y] {p : E → Y} (hp : IsCoveringMap p)
    {f : X → E} (hf : Continuous (p ∘ f)) (hpath : ∀ γ : C(I, X), Continuous (f ∘ γ))
    (hx : LocalHomotopy.SemiContractible X) : Continuous f := by
  rw [continuous_iff_continuousAt]
  intro x
  obtain ⟨U, hu, c, ⟨H⟩⟩ := hx x
  let F : I × U → X := H.symm
  have hF : Continuous F := H.symm.continuous
  have hzero (u : U) : F (0, u) = c := H.symm.map_zero_left u
  have hone (u : U) : F (1, u) = u.val := H.symm.map_one_left u
  have hc : Continuous (f ∘ F) := by
    refine hp.isLocalHomeomorph.continuous_lift hp.isSeparatedMap
      ⟨(p ∘ f) ∘ F, hf.comp hF⟩ rfl ?_ fun u ↦ ?_
    · simp only [Function.comp_apply, hzero]
      exact continuous_const
    · exact hpath ⟨_, hF.comp (continuous_id.prodMk continuous_const)⟩
  have hU : ContinuousOn f U := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact (hc.comp (continuous_const.prodMk continuous_id)).congr
      (fun u ↦ congrArg f (hone u))
  exact hU.continuousAt hu

namespace WarsawLift

open SineCurves

private def angle (p : WarsawCircle) : ℝ := by
  classical
  exact if p.val ∈ SineCurves.graph then 2 * Real.pi else 2 * Real.pi * p.val.1

private theorem angle_graph {p : WarsawCircle} (hp : p.val ∈ SineCurves.graph) :
    angle p = 2 * Real.pi := by simp [angle, hp]

private theorem angle_arc {p : WarsawCircle} (hp : p.val ∈ warsawArc) :
    angle p = 2 * Real.pi * p.val.1 := by
  by_cases hg : p.val ∈ SineCurves.graph
  · rw [angle_graph hg]
    obtain ⟨⟨hx, _⟩, hy⟩ := of_mem_graph hg
    rcases hp with (⟨h, _⟩ | ⟨_, h⟩) | ⟨h, _⟩
    · exact (hx.ne' h).elim
    · have hh : p.val.2 = -2 := h
      linarith [Real.neg_one_le_sin p.val.1⁻¹]
    · rw [show p.val.1 = 1 from h, mul_one]
  simp [angle, hg]

private theorem arc_closed : IsClosed warsawArc :=
  ((isClosed_singleton.prod isClosed_Icc).union
    (isClosed_Icc.prod isClosed_singleton)).union (isClosed_singleton.prod isClosed_Icc)

private theorem exp_closed {p : WarsawCircle} (hp : p.val ∈ closedSineCurve) :
    Circle.exp (angle p) = 1 := by
  rcases hp with hg | ⟨h, hy⟩
  · rw [angle_graph hg, Circle.exp_two_pi]
  have ha : p.val ∈ warsawArc := Or.inl (Or.inl ⟨h, by linarith [hy.1], hy.2⟩)
  rw [angle_arc ha, show p.val.1 = 0 from h, mul_zero, Circle.exp_zero]

private theorem continuous_exp : Continuous (Circle.exp ∘ angle) := by
  have he : Subtype.val ⁻¹' closedSineCurve ∪ Subtype.val ⁻¹' warsawArc =
      (univ : Set WarsawCircle) := eq_univ_of_forall fun p ↦ p.property
  rw [← continuousOn_univ, ← he, continuousOn_union_iff_of_isClosed
    (isClosed_closedSineCurve.preimage continuous_subtypeVal)
    (arc_closed.preimage continuous_subtypeVal)]
  refine ⟨continuousOn_const.congr fun _ h ↦ exp_closed h, ?_⟩
  exact (Circle.exp.continuous.comp
    (continuous_const.mul (continuous_fst.comp continuous_subtypeVal))).continuousOn.congr
      fun _ h ↦ congrArg Circle.exp (angle_arc h)

private theorem on_path (γ : C(I, WarsawCircle)) : Continuous (angle ∘ γ) := by
  obtain ⟨d, hd, _, htail⟩ := PolishSpaces.warsawCircle_path_misses_tail γ
  let z (t : I) := (γ t).val
  have hz : Continuous z := continuous_subtypeVal.comp γ.continuous
  let A := z ⁻¹' warsawArc
  let B := z ⁻¹' closedSineCurve ∩ {t | d ≤ (z t).1}
  have ha : IsClosed A := arc_closed.preimage hz
  have hb : IsClosed B := (isClosed_closedSineCurve.preimage hz).inter
    (isClosed_le continuous_const hz.fst)
  have he : A ∪ B = univ := by
    refine eq_univ_of_forall fun t ↦ ?_
    have h : z t ∈ SineCurves.graph ∪ warsawArc :=
      WarsawCircle.warsawCircle_eq ▸ (γ t).property
    rcases h with hg | harc
    · obtain ⟨⟨hx, _⟩, hy⟩ := of_mem_graph hg
      have hy' : -3 / 2 < (z t).2 := by rw [hy]; linarith [Real.neg_one_le_sin (z t).1⁻¹]
      exact Or.inr ⟨Or.inl hg, le_of_not_gt fun hlt ↦ htail t ⟨hx, hlt, hy'⟩⟩
    exact Or.inl harc
  rw [← continuousOn_univ, ← he, continuousOn_union_iff_of_isClosed ha hb]
  refine ⟨(continuous_const.mul hz.fst).continuousOn.congr fun _ h ↦ angle_arc h, ?_⟩
  exact continuousOn_const.congr fun _ h ↦ angle_graph
    (h.1.resolve_right fun h0 ↦ (hd.trans_le h.2).ne' h0.1)

private theorem not_continuous : ¬ Continuous angle := by
  intro h
  let S : Set WarsawCircle := Subtype.val ⁻¹' closedSineCurve
  have hs : IsPreconnected S := by
    rw [← IsInducing.subtypeVal.isPreconnected_image]
    have he : Subtype.val '' S = closedSineCurve :=
      image_preimage_eq_of_subset (by
        rw [Subtype.range_val]
        exact subset_union_left)
    rw [he]
    exact ClosedTopologistsSineCurve.isConnected_closedSineCurve.isPreconnected
  let a : WarsawCircle := ⟨(0, 0), Or.inl (Or.inr zero_mem_limitSegment)⟩
  let b : WarsawCircle := ⟨(1, Real.sin 1⁻¹), Or.inl (Or.inl (mk_mem_graph ⟨one_pos, le_rfl⟩))⟩
  have ha : a ∈ S := Or.inr zero_mem_limitSegment
  have hb : b ∈ S := Or.inl (mk_mem_graph ⟨one_pos, le_rfl⟩)
  have he := SatW1Warsaw.const_of_exp_eq_one hs angle h (fun _ hp ↦ exp_closed hp) ha hb
  have hac : a.val ∈ warsawArc := Or.inl (Or.inl ⟨rfl, by norm_num, by norm_num⟩)
  have hbg : b.val ∈ SineCurves.graph := mk_mem_graph ⟨one_pos, le_rfl⟩
  rw [angle_arc hac, angle_graph hbg, show a.val.1 = 0 from rfl, mul_zero] at he
  linarith [Real.pi_pos]

/-- The Warsaw circle fails semilocal contractibility. -/
theorem not_semiContractible : ¬ LocalHomotopy.SemiContractible WarsawCircle :=
  fun h ↦ not_continuous (continuous_of_pathwise_lift Circle.isCoveringMap_exp
    continuous_exp on_path h)

end WarsawLift

end TopologyByExample.IndependentProjection
