/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5SpikeDrop
public import TopologyByExample.Wip.Conj5SpikeBaire
public import TopologyByExample.Wip.Conj5SpikeGraph
public import TopologyByExample.Wip.Conj5MixedSet

/-!
# Eliminating a separation supported at positive height

A separation of the graph over M would give two colors whose closures
relative to the original subspace M meet. Small spheres copy the colors of marked points,
so the unmarked part of this intersection is dense in the intersection.
At a relative continuity point with a positive limiting coordinate,
an opposite color can be trapped inside a ball with a boundary of
prescribed height. This contradicts connectedness in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Metric Filter

namespace TopologyByExample.Conj5Spikes

variable {X ι : Type*} [MetricSpace X] {e : ι → X} {M A B : Set X} {g : X → J ι}

/-- Relative openness of a set of base points in the graph topology on M. -/
def OpenOn (g : X → J ι) (M A : Set X) : Prop :=
  ∀ x ∈ A, ∃ V ∈ 𝓝 (g x), ∀ᶠ y in 𝓝 x, y ∈ M → g y ∈ V → y ∈ A

/-- A proposed separation of the graph over M. -/
structure Division (g : X → J ι) (M A B : Set X) : Prop where
  left : A.Nonempty
  right : B.Nonempty
  eq : A ∪ B = M
  disj : Disjoint A B
  oa : OpenOn g M A
  ob : OpenOn g M B

theorem Division.symm (d : Division g M A B) : Division g M B A :=
  ⟨d.right, d.left, (union_comm B A).trans d.eq, d.disj.symm, d.ob, d.oa⟩

theorem Division.left_sub (d : Division g M A B) : A ⊆ M :=
  subset_union_left.trans d.eq.subset

theorem Division.nontrivial (d : Division g M A B) : M.Nontrivial := by
  obtain ⟨x, hx⟩ := d.left
  obtain ⟨y, hy⟩ := d.right
  exact ⟨x, d.left_sub hx, y, d.symm.left_sub hy, fun he ↦ disjoint_left.mp d.disj hx (he ▸ hy)⟩

variable [DecidableEq ι] {s : Schedule e}

/-- The graph takes the prescribed unit endpoints on the marked set
and the limiting coordinates elsewhere. -/
structure Lift (s : Schedule e) (g : X → J ι) : Prop where
  mark : ∀ i, g (e i) = axis i 1
  off : ∀ x ∉ range e, ∀ i, coord i (g x) = s.value i x
  shape : ∀ x, ∃ i a, 0 ≤ a ∧ g x = axis i a

theorem Lift.positive (h : Lift s g) {i : ι} {x : X} (hx : 0 < coord i (g x)) :
    g x = axis i (coord i (g x)) := by
  obtain ⟨j, a, ha, he⟩ := h.shape x
  rw [he, coord_axis i j a ha] at hx ⊢
  split at hx
  · subst j
    simp
  · exact (lt_irrefl _ hx).elim

theorem Lift.spheres (h : Lift s g) (ha : OpenOn g M A) {t : X} (ht : t ∈ range e)
    (hta : t ∈ A) {ε : ℝ} (hε : 0 < ε) :
    ∃ r : ℝ, 0 < r ∧ r < ε ∧ ∀ x ∈ M, dist x t = r → x ∈ A ∧ x ∉ range e := by
  obtain ⟨i, rfl⟩ := ht
  obtain ⟨V, hv, hev⟩ := ha _ hta
  obtain ⟨δ, hd, hδ⟩ := Metric.mem_nhds_iff.mp hev
  obtain ⟨r, hr, hlt, hs⟩ := s.marked_sphere i (lt_min hε hd)
  refine ⟨r, hr, (lt_min_iff.mp hlt).1, fun x hx he ↦ ?_⟩
  obtain ⟨hm, hh⟩ := hs x he
  have hg : g x = g (e i) := by
    apply coord_ext
    intro j
    rw [h.off _ hm, hh, h.mark, coord_axis _ _ _ zero_le_one]
  exact ⟨hδ (show x ∈ ball (e i) δ from he.trans_lt (lt_min_iff.mp hlt).2) hx
    (hg.symm ▸ mem_of_mem_nhds hv), hm⟩

theorem Lift.dense_mixed [PolishSpace X] [Countable ι] (h : Lift s g)
    (d : Division g M A B) (hc : IsPreconnected M) (hg : IsGδ M) :
    (mixed M A B \ range e).Nonempty ∧
      mixed M A B ⊆ closure (mixed M A B \ range e) := by
  apply mixed_dense hc hg d.left d.right d.eq d.disj (countable_range e)
  rintro t ⟨ht, htm⟩ ε hε
  rcases d.eq.symm.subset htm with ha | hb
  · obtain ⟨r, hr, hl, hs⟩ := h.spheres d.oa ht ha hε
    exact ⟨r, hr, hl, fun x hx he ↦ iff_of_true (hs x hx he).1 ha⟩
  · obtain ⟨r, hr, hl, hs⟩ := h.spheres d.ob ht hb hε
    exact ⟨r, hr, hl, fun x hx he ↦ iff_of_false
      (disjoint_right.mp d.disj (hs x hx he).1) (disjoint_right.mp d.disj hb)⟩

theorem Lift.approach (h : Lift s g) (d : Division g M A B)
    (hc : IsPreconnected M) {x : X} (hx : x ∈ closure A) :
    ∃ᶠ y in 𝓝 x, y ∈ A \ range e := by
  have ha : A ⊆ closure (A \ range e) :=
    color_dense hc d.nontrivial d.left_sub (fun _ ht _ hε ↦ h.spheres d.oa ht.1 ht.2 hε)
  exact mem_closure_iff_frequently.mp (closure_minimal ha isClosed_closure hx)

private theorem Lift.no_positive [PolishSpace X] [Countable ι] (h : Lift s g)
    (d : Division g M A B) (hc : IsPreconnected M) (hg : IsGδ M) {i : ι} {x : X}
    (hx : x ∈ mixed M A B \ range e) (hb : x ∈ B) (hp : 0 < s.value i x)
    (hct : ContinuousWithinAt (s.value i) (mixed M A B \ range e) x) : False := by
  have hxe : x ≠ e i := fun he ↦ hx.2 ⟨i, he.symm⟩
  obtain ⟨V, hv, hloc⟩ := d.ob _ hb
  have hv' : axis i ⁻¹' V ∈ 𝓝 (s.value i x) := by
    have he : g x = axis i (s.value i x) := by
      rw [← h.off _ hx.2 i]
      exact h.positive (by rwa [h.off _ hx.2 i])
    apply (continuous_axis i).continuousAt
    rwa [← he]
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.mp hv'
  obtain ⟨k, hkl, hku⟩ := s.dense (max 0 (s.value i x - δ)) (s.value i x)
    (le_max_left ..) (max_lt hp (by linarith)) (s.value_bounds hxe).2
  have hV {y : X} (hy : y ∉ range e) (h₁ : s.q k ≤ s.value i y)
      (h₂ : s.value i y < s.value i x + δ) : g y ∈ V := by
    have hpos := (s.qpos k).trans_le h₁
    have he := h.positive (x := y) (i := i) (by rwa [h.off _ hy i])
    rw [he, h.off _ hy i]
    apply hball
    rw [mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [(max_lt_iff.mp hkl).2]
  obtain ⟨U, hu, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp
    (hct.preimage_mem_nhdsWithin (lt_mem_nhds hku))
  have hev : ∀ᶠ y in 𝓝 x, y ∈ U ∧ s.value i y < s.value i x + δ ∧
      (y ∈ M → g y ∈ V → y ∈ B) :=
    (show ∀ᶠ y in 𝓝 x, y ∈ U from hu).and ((s.upper hxe (by linarith)).and hloc)
  obtain ⟨y, ⟨hya, hyu⟩, ⟨_, hyhi, hym⟩, hdrop⟩ :=
    ((h.approach d hc hx.1.2.1).and_eventually
      (hev.and (s.drop_ball hxe hku hev))).exists
  have hyq : s.value i y < s.q k := by
    by_contra! hylo
    exact disjoint_left.mp d.disj hya (hym (d.left_sub hya) (hV hyu hylo hyhi))
  obtain ⟨z, r, hyb, hsub, hle, hsp⟩ := hdrop hyu hyq
  have hdis : Disjoint (ball z r) (mixed M A B) := by
    refine disjoint_left.mpr ?_
    intro v hv hvm
    obtain ⟨w, hwb, hwm, hwu⟩ := mem_closure_iff.mp
      ((h.dense_mixed d hc hg).2 hvm) _ isOpen_ball hv
    have hw := ball_subset_closedBall hwb
    exact (hle w hw hwu).not_gt (hs ⟨(hsub hw).1, hwm, hwu⟩)
  apply trap hc d.eq d.disj isOpen_ball ⟨y, hyb, hya⟩ d.right hdis
  apply disjoint_left.mpr
  intro v hv hvm
  have hvs : v ∈ sphere z r := frontier_ball_subset_sphere (by
    rwa [frontier, isOpen_ball.interior_eq])
  obtain ⟨hvu, heq⟩ := hsp v hvs
  have hvb := (hsub (sphere_subset_closedBall hvs)).2
  have hcolor := hvb.2 hvm.1 (hV hvu heq.ge hvb.1)
  have hvmix : v ∈ mixed M A B := ⟨hvm.1, hvm.2, subset_closure hcolor⟩
  exact heq.not_gt (hs ⟨(hsub (sphere_subset_closedBall hvs)).1, hvmix, hvu⟩)

/-- Every separation has an unmarked point in the intersection of the two
color closures at which all the limiting coordinates vanish. -/
theorem Lift.exists_zero [PolishSpace X] [Countable ι] (h : Lift s g)
    (d : Division g M A B) (hc : IsPreconnected M) (hg : IsGδ M) :
    ∃ x ∈ mixed M A B \ range e, ∀ i, s.value i x = 0 := by
  have hG : IsGδ (mixed M A B \ range e) :=
    (hg.inter (isClosed_closure.inter isClosed_closure).isGδ).inter
      (countable_range e).isGδ_compl
  obtain ⟨x, hx, hct⟩ := exists_continuousWithinAt hG (h.dense_mixed d hc hg).1
    (u := fun i n ↦ s.stage n i) (f := s.value) (fun i n ↦ s.continuous_stage n i)
    (fun _ hy i ↦ s.tends fun he ↦ hy.2 ⟨i, he.symm⟩)
  refine ⟨x, hx, fun i ↦ le_antisymm ?_ (s.value_bounds (fun he ↦ hx.2 ⟨i, he.symm⟩)).1⟩
  by_contra! hp
  rcases d.eq.symm.subset hx.1.1 with ha | hb
  · rw [show mixed M A B = mixed M B A by unfold mixed; rw [inter_comm (closure A)]] at hx hct
    exact h.no_positive d.symm hc hg hx ha hp (hct i)
  · exact h.no_positive d hc hg hx hb hp (hct i)

end TopologyByExample.Conj5Spikes
