/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5SpikePositive

/-!
# Connectedness of the graph over connected Polish subsets

Suppose both colors approach an unmarked point of height zero. Nearby
points of the opposite color have height bounded away from zero.
Localize to one spike inside a ball with boundary at zero and restrict
that color to this spike. The resulting separation cannot have any
unmarked point of height zero common to the two color closures.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Metric Filter

namespace TopologyByExample.Conj5Spikes

variable {X ι : Type*} [MetricSpace X] {e : ι → X} {M A B : Set X} {g : X → J ι}
    [DecidableEq ι] {s : Schedule e}

private theorem Lift.height_zero (h : Lift s g) {x : X} (hx : x ∉ range e)
    (hz : ∀ i, s.value i x = 0) : height (g x) = 0 := by
  obtain ⟨i, a, ha, he⟩ := h.shape x
  have hc := h.off _ hx i
  rw [he, coord_axis _ _ _ ha, ite_eq_left rfl, hz] at hc
  rw [he, height_axis i a ha, hc]

private theorem Lift.local_division (h : Lift s g) (d : Division g M A B) {i : ι}
    {z : X} {r ε : ℝ} (hε : 0 < ε)
    (hsep : ∀ w ∈ closedBall z r, w ∈ A → ε ≤ height (g w))
    (hs : ∀ w ∈ sphere z r, height (g w) = 0)
    (hn : (A ∩ ball z r ∩ {w | 0 < coord i (g w)}).Nonempty) :
    ∃ C D : Set X, Division g M C D ∧ ∀ w ∈ C, ε ≤ coord i (g w) := by
  let C := A ∩ ball z r ∩ {w | 0 < coord i (g w)}
  have hc : C ⊆ M := fun _ hw ↦ d.left_sub hw.1.1
  have he (w : X) (hw : w ∈ C) : ε ≤ coord i (g w) := by
    have hpos : 0 < coord i (g w) := hw.2
    have ha := hsep w (ball_subset_closedBall hw.1.2) hw.1.1
    have hh : height (g w) = coord i (g w) := by
      calc
        _ = height (axis i (coord i (g w))) := congrArg _ (h.positive hpos)
        _ = _ := height_axis _ _ hpos.le
    exact ha.trans_eq hh
  have hb : B ⊆ M \ C := fun _ hw ↦
    ⟨d.symm.left_sub hw, fun hc ↦ disjoint_left.mp d.disj hc.1.1 hw⟩
  refine ⟨C, M \ C, ⟨hn, d.right.mono hb, ?_, disjoint_sdiff_right, ?_, ?_⟩, he⟩
  · ext w
    exact ⟨fun hw ↦ hw.elim (fun a ↦ hc a) (fun b ↦ b.1),
      fun hw ↦ or_iff_not_imp_left.mpr fun h ↦ ⟨hw, h⟩⟩
  · intro w hw
    obtain ⟨V, hv, hh⟩ := d.oa w hw.1.1
    have hpos : 0 < coord i (g w) := hw.2
    refine ⟨V ∩ coord i ⁻¹' Ioi 0, inter_mem hv
      ((continuous_coord i).continuousAt (lt_mem_nhds hpos)), ?_⟩
    filter_upwards [hh, isOpen_ball.mem_nhds hw.1.2] with y h₁ h₂ hm hV
    exact ⟨⟨h₁ hm hV.1, h₂⟩, hV.2⟩
  · intro w hw
    by_cases hbw : w ∈ B
    · obtain ⟨V, hv, hh⟩ := d.ob w hbw
      exact ⟨V, hv, hh.mono fun _ hy hm hv' ↦ hb (hy hm hv')⟩
    have haw := (d.eq.symm.subset hw.1).resolve_right hbw
    by_cases hwc : w ∈ closedBall z r
    · have hw' : w ∈ ball z r := lt_of_le_of_ne (mem_closedBall.mp hwc)
        (fun e ↦ (hsep w hwc haw).not_gt (by rw [hs w e]; exact hε))
      have hl : coord i (g w) < ε := lt_of_le_of_lt
        (le_of_not_gt (fun hp ↦ hw.2 ⟨⟨haw, hw'⟩, hp⟩)) hε
      refine ⟨coord i ⁻¹' Iio ε, (continuous_coord i).continuousAt (gt_mem_nhds hl), ?_⟩
      exact Eventually.of_forall fun y hy hy' ↦ ⟨hy, fun hcy ↦ (he y hcy).not_gt hy'⟩
    refine ⟨univ, univ_mem, ?_⟩
    filter_upwards [isClosed_closedBall.isOpen_compl.mem_nhds hwc] with y hy hmy _
    exact ⟨hmy, fun hcy ↦ hy (ball_subset_closedBall hcy.1.2)⟩

private theorem Lift.no_zero [PolishSpace X] [Countable ι] (h : Lift s g)
    (d : Division g M A B) (hc : IsPreconnected M) (hg : IsGδ M) {x : X}
    (hx : x ∈ mixed M A B \ range e) (hb : x ∈ B) (hz : ∀ i, s.value i x = 0) : False := by
  obtain ⟨V, hv, hloc⟩ := d.ob x hb
  obtain ⟨i, a, ha, he⟩ := h.shape x
  have he' := h.height_zero hx.2 hz
  rw [he, height_axis i a ha] at he'
  rw [he, he'] at hv
  obtain ⟨ε, hε, hsmall⟩ := small_height isOpen_interior (mem_interior_iff_mem_nhds.mpr hv)
  have hsep : ∀ᶠ y in 𝓝 x, y ∈ A → ε ≤ height (g y) := by
    filter_upwards [hloc] with y hy hya
    obtain ⟨j, b, hbj, hej⟩ := h.shape y
    rw [hej, height_axis j b hbj]
    by_contra! hl
    apply disjoint_left.mp d.disj hya
    apply hy (d.left_sub hya)
    rw [hej]
    exact interior_subset (hsmall j b hbj hl)
  obtain ⟨y, ⟨hya, hyu⟩, hy, hrise⟩ := ((h.approach d hc hx.1.2.1).and_eventually
    (hsep.and (s.rise_ball hx.2 hz hε hsep))).exists
  obtain ⟨j, b, hbj, hej⟩ := h.shape y
  have hco : coord j (g y) = height (g y) := by
    rw [hej, coord_axis j j b hbj, ite_eq_left rfl, height_axis j b hbj]
  have hyh := (hy hya).trans_eq hco.symm
  obtain ⟨z, r, hyb, hsub, hsp⟩ := hrise hyu j (by rwa [← h.off _ hyu j])
  obtain ⟨C, D, hd, hbound⟩ := h.local_division (i := j) d hε
    (fun w hw ↦ hsub hw) (fun w hw ↦ h.height_zero (hsp w hw).1 (hsp w hw).2)
    ⟨y, ⟨hya, hyb⟩, hε.trans_le hyh⟩
  obtain ⟨v, hv, hv0⟩ := h.exists_zero hd hc hg
  have hu := s.upper (i := j) (x := v) (fun e ↦ hv.2 ⟨j, e.symm⟩)
    (show s.value j v < ε by rwa [hv0])
  obtain ⟨w, ⟨hw, hwu⟩, hw'⟩ := ((h.approach hd hc hv.1.2.1).and_eventually hu).exists
  exact (hbound w hw).not_gt (by rwa [h.off _ hwu j])

/-- Lifting a connected Polish subspace to the graph preserves connectedness. -/
theorem Lift.preconnected [PolishSpace X] [Countable ι] (h : Lift s g)
    (hc : IsPreconnected M) (hg : IsGδ M) :
    IsPreconnected ((fun x ↦ (x, g x)) '' M) := by
  intro U V hu hv hcov hU hV
  by_contra hn
  let pull (W : Set (X × J ι)) := {x | x ∈ M ∧ (x, g x) ∈ W}
  have ho (W : Set (X × J ι)) (hw : IsOpen W) : OpenOn g M (pull W) := by
    intro x hx
    obtain ⟨P, hp, Q, hq, he⟩ := mem_nhds_prod_iff.mp
      (show W ∈ 𝓝 (x, g x) from hw.mem_nhds hx.2)
    refine ⟨Q, hq, ?_⟩
    filter_upwards [hp] with y hy hm hyq
    exact ⟨hm, he ⟨hy, hyq⟩⟩
  have d : Division g M (pull U) (pull V) := by
    refine ⟨?_, ?_, ?_, ?_, ho _ hu, ho _ hv⟩
    · obtain ⟨_, ⟨x, hx, rfl⟩, hxu⟩ := hU
      exact ⟨x, hx, hxu⟩
    · obtain ⟨_, ⟨x, hx, rfl⟩, hxv⟩ := hV
      exact ⟨x, hx, hxv⟩
    · ext x
      refine ⟨fun hx ↦ hx.elim And.left And.left, fun hx ↦ ?_⟩
      exact (hcov ⟨x, hx, rfl⟩).imp (fun he ↦ ⟨hx, he⟩) (fun he ↦ ⟨hx, he⟩)
    · exact disjoint_left.mpr fun x hx hy ↦ hn ⟨_, ⟨x, hx.1, rfl⟩, hx.2, hy.2⟩
  obtain ⟨x, hx, hz⟩ := h.exists_zero d hc hg
  rcases d.eq.symm.subset hx.1.1 with ha | hb
  · have hx' : x ∈ mixed M (pull V) (pull U) \ range e :=
      ⟨⟨hx.1.1, hx.1.2.2, hx.1.2.1⟩, hx.2⟩
    exact h.no_zero d.symm hc hg hx' ha hz
  · exact h.no_zero d hc hg hx hb hz

/-- Realize the coordinate limits simultaneously with the marked unit endpoints. -/
theorem Schedule.realize [Nonempty ι] (s : Schedule e) (he : Function.Injective e) :
    ∃ g : X → J ι, Lift s g := by
  classical
  let f (i : ι) (x : X) := if x ∈ range e then (0 : ℝ) else s.value i x
  have hn (i : ι) (x : X) : 0 ≤ f i x := by
    unfold f
    split
    · exact le_rfl
    · next h => exact (s.value_bounds fun he ↦ h ⟨i, he.symm⟩).1
  have hs (i j : ι) (x : X) (hi : 0 < f i x) (hj : 0 < f j x) : i = j := by
    by_cases hx : x ∈ range e
    · simp only [f, ite_eq_left hx, lt_self_iff_false] at hi
    simp only [f, ite_eq_right hx] at hi hj
    obtain ⟨n, hi', hj'⟩ := (((s.tends (fun h ↦ hx ⟨i, h.symm⟩)).eventually
      (lt_mem_nhds hi)).and ((s.tends (fun h ↦ hx ⟨j, h.symm⟩)).eventually
        (lt_mem_nhds hj))).exists
    exact s.sparse n i j x hi' hj'
  obtain ⟨g, h₁, h₂, h₃⟩ := exists_lift he f hn hs
  exact ⟨g, h₁, fun x hx i ↦ by simpa only [f, ite_eq_right hx] using h₂ x hx i, h₃⟩

/-- The whole graph is Polish, even though the height of the lift
as a function on the base need not be continuous. -/
theorem Lift.polish [PolishSpace X] [Countable ι] (h : Lift s g) :
    PolishSpace (Function.graph g) := by
  apply polish_graph h.mark (fun i n ↦ s.stage n i) (fun i n ↦ s.continuous_stage n i)
  intro x hx i
  rw [h.off _ hx]
  exact s.tends (fun he ↦ hx ⟨i, he.symm⟩)

end TopologyByExample.Conj5Spikes
