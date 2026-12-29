/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Join
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reflection and the chain condition

Under GCH the squares supported below any given ordinal are at most ℵ₁ in
number. Reflect witnesses to a cut closed under countable subsets, then amalgamate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Triangle

open ZFSet TransitiveModel

open CoverRows (left right left_pair right_pair left_mem right_mem EqOn line line_mem mem_line
  prm K km pieces pieces_mem pieces_bound mem_pieces)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {d a p : ZFSet.{u}} {H : ZFSet.{u} → ZFSet.{u} → Prop}

theorem part_bound (hg : GCHIn M) (hd : d ∈ K M) :
    HasInjectionIn M (part M d) (prm M).W := by
  let c := prm M
  have hm := trans c.km hd
  have hs := hasInjectionIn_of_mem_cardSuccIn c.wm hd
  have hf := finSubsetsIn_mem hm
  have hb := bits_mem hm
  have hf' := hasInjectionIn_finSubsetsIn hm c.wm c.wr.1 c.wr.2.1 hs
  have hb' := hasInjectionIn_prod_of_bounds c.wm c.wr.1 c.wr.2.1 hm hm hs hs
  have hp := prod_mem hf hb
  have hp' := hasInjectionIn_prod_of_bounds c.wm c.wr.1 c.wr.2.1 hf hb hf' hb'
  exact hasInjectionIn_trans (part_mem hm) (prod_mem (pieces_mem hm) (pieces_mem hp)) c.wm
    (hasInjectionIn_of_subset (part_mem hm) sep_subset)
    (hasInjectionIn_prod_of_bounds c.wm c.wr.1 c.wr.2.1 (pieces_mem hm) (pieces_mem hp)
      (pieces_bound hg hm hs) (pieces_bound hg hp hp'))

/-- H has a witness supported in y. -/
def Within (M : Set ZFSet.{u}) [TransitiveModel M] (H : ZFSet.{u} → ZFSet.{u} → Prop)
    (p y : ZFSet.{u}) := ∃ q ∈ pool M, H p q ∧ labels q ⊆ y

theorem Within.mono {y z} (h : Within M H p y) (e : y ⊆ z) : Within M H p z := by
  obtain ⟨q, hq, hh, hp⟩ := h
  exact ⟨q, hq, hh, hp.trans e⟩

theorem within_def (h : Definable2 M H) : Definable2 M (Within M H) := by
  have hp := pool_mem M
  unfold Within labels left
  zfdef [h]

theorem reflect (hg : GCHIn M) (ha : a ∈ K M) (h : Definable2 M H) :
    ∃ d ∈ K M, a ∈ d ∧ aleph1In M ⊆ d ∧
      ∀ p ∈ pool M, labels p ⊆ d → Within M H p (K M) → Within M H p d := by
  let c := prm M
  have hk := km M
  have hw := c.wm
  have hp := pool_mem M
  have hm := trans hk ha
  have he := within_def h
  let P (x y : ZFSet.{u}) := a ∈ y ∧ c.W ∈ y ∧
    ∀ p ∈ pool M, labels p ⊆ x → Within M H p (K M) → Within M H p y
  have hdef : Definable2 M P := by unfold P labels left; zfdef [he]
  have step (x) (hx : x ∈ K M) : ∃ y ∈ K M, x ∈ y ∧ P x y := by
    have hx' := trans hk hx
    obtain ⟨b, hb, hh⟩ := MillerReflect.regular_bound c.km c.kr c.wk
      (part_mem hx') (part_bound hg hx)
      (P := fun p y ↦ Within M H p (K M) → Within M H p y) (by zfdef [he]) (by
        intro p _
        by_cases h' : Within M H p (K M)
        case neg => exact ⟨_, hx, fun e ↦ (h' e).elim⟩
        obtain ⟨q, hq, hu, _⟩ := h'
        obtain ⟨t, ht, hs⟩ := bound hq
        exact ⟨t, ht, fun _ ↦ ⟨q, hq, hu, hs⟩⟩)
    obtain ⟨z, hz, haz, hwz⟩ := c.above_two ha c.wk
    obtain ⟨t, ht, hxt, hbt⟩ := c.above_two hx hb
    obtain ⟨y, hy, hzy, hty⟩ := c.above_two hz ht
    have ez := (c.ord.mem hy).subset_of_mem hzy
    have et := (c.ord.mem hy).subset_of_mem hty
    refine ⟨y, hy, et hxt, ez haz, ez hwz, fun p hh' hs h' ↦ ?_⟩
    obtain ⟨w, hw', hw''⟩ := hh p (below hh' hs hx')
    exact (hw'' h').mono (((c.ord.mem hb).subset_of_mem hw').trans
      (((c.ord.mem ht).subset_of_mem hbt).trans et))
  obtain ⟨d, hd, hl, hb, he'⟩ := MillerReflect.exists_regular_closure c.wr c.dw c.km c.kr
    c.wm c.limW c.wk hdef step (by
      intro _ _ _ _ z hz ey hh
      have e := (c.ord.mem hz).subset_of_mem ey
      exact ⟨e hh.1, e hh.2.1, fun _ hu hs ht ↦ (hh.2.2 _ hu hs ht).mono e⟩)
  have hk' (p) (hp' : p ∈ pool M) (hs : labels p ⊆ d) :
      ∃ x ∈ d, labels p ⊆ x ∧ P x d := by
    obtain ⟨y, hy, ht⟩ := hb _ (lm hp') (small hp') hs
    obtain ⟨x, hx, hyx, hh⟩ := he' _ hy
    exact ⟨_, hx, ht.trans ((hl.1.mem hx).subset_of_mem hyx), hh⟩
  obtain ⟨_, _, _, ht⟩ := hk' top top_mem (by rw [top, lab_pair]; exact empty_subset _)
  refine ⟨d, hd, ht.1, hl.1.subset_of_mem ht.2.1, fun p hp' hs h' ↦ ?_⟩
  obtain ⟨x, _, hu, hh⟩ := hk' _ hp' hs
  exact hh.2.2 _ hp' hu h'

theorem chain_condition (hg : GCHIn M) : HasKappaCC M (poset M) (K M) := by
  intro T ht hanti
  let c := prm M
  let H (p q : ZFSet.{u}) := Extends M q p ∧ ∃ u ∈ T, Extends M q u
  have hh : Definable2 M H := by unfold H; zfdef [extends_def (M := M)]
  obtain ⟨d, hd, _, hw, h⟩ := reflect hg c.wk hh
  refine ⟨_, c.wk, hasInjectionIn_trans ht (part_mem (trans c.km hd)) c.wm
    (hasInjectionIn_of_subset ht ?_) (part_bound hg hd)⟩
  intro p hp
  have hp' := hanti.1 hp
  obtain ⟨r, hr, he⟩ := reduce hp' hd
  obtain ⟨q, hq, ⟨hq', u, hu, hu'⟩, hs⟩ := h r hr.mem_right
    (by rw [he]; exact fun _ e ↦ (mem_inter.mp e).2)
    ⟨p, hp', ⟨(le_iff.mp hr).2.2, p, hp, .refl _⟩, sub hp'⟩
  have hh' : Span M d p q r := ⟨hd, hw, hr, le_iff.mpr ⟨hq, hr.mem_right, hq'⟩, he, hs⟩
  obtain ⟨v, hv, hv', _⟩ := hh'.amalgam
  have e : p = u := by
    by_contra hn
    exact hanti.2 _ hp _ hu hn
      ⟨v, hv.mem_left, hv, hv'.trans (le_iff.mpr ⟨hq, hanti.1 hu, hu'⟩)⟩
  subst u
  exact below hp' (hu'.1.trans hs) (trans c.km hd)

end TopologyByExample.Forcing.Triangle
