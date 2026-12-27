/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArcFibres.Shake

/-!
# Small folds with local lifting and reversal

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval

variable {d r : ℝ} {v : C(I, I)}

/-- Local folding and the two approximation properties needed in the inverse limit. -/
structure Fold (d r : ℝ) (f : C(I, I)) : Prop where
  /-- Displacement bound. -/
  close : ∀ x, dist (f x) x ≤ d
  /-- A small window at the next level covers a large window at this level. -/
  lift : ∀ t a : I, dist a t ≤ d / 2 → ∃ b, dist b t ≤ r / 2 ∧ f b = a
  /-- An arbitrary input can be moved near a chosen point with controlled output. -/
  slide : ∀ a t : I, ∃ b, dist b t ≤ r / 2 ∧ dist (f b) (f a) ≤ dist a t + r / 2
  /-- On short intervals the map nearly reverses endpoints. -/
  turn : ∀ a b : I, dist a b ≤ 4 * r → ∃ x y, x ∈ uIcc a b ∧ y ∈ uIcc x b ∧
    dist (f x) (f b) < 6 * r ∧ dist (f y) (f a) < 6 * r

theorem shake_lift (h : r ≤ d) (hv : ∀ t y : I, ∃ b, dist b t ≤ r / 2 ∧ v b = y)
    (t a : I) (ha : dist a t ≤ d / 2) :
    ∃ b, dist b t ≤ r / 2 ∧ shake d v b = a := by
  obtain ⟨x, hx, hvx⟩ := hv t 0
  obtain ⟨y, hy, hvy⟩ := hv t 1
  have hl : shake d v x ≤ a := by
    change max 0 (min 1 (x.val + d * (2 * (v x).val - 1))) ≤ a.val
    rw [hvx]
    refine max_le a.property.1 (min_le_of_right_le ?_)
    rw [Subtype.dist_eq, Real.dist_eq, abs_le] at hx ha
    rw [show (0 : I).val = 0 by rfl]
    linarith
  have hr : a ≤ shake d v y := by
    change a.val ≤ max 0 (min 1 (y.val + d * (2 * (v y).val - 1)))
    rw [hvy]
    refine le_max_of_le_right (le_min a.property.2 ?_)
    rw [Subtype.dist_eq, Real.dist_eq, abs_le] at hy ha
    rw [show (1 : I).val = 1 by rfl]
    linarith
  obtain ⟨b, hb, he⟩ := intermediate_value_uIcc
    (shake d v).continuous.continuousOn (mem_uIcc.mpr (Or.inl ⟨hl, hr⟩))
  exact ⟨b, dist_between hb hx hy, he⟩

theorem exists_fold (hd : 0 < d) (hd' : d ≤ 1) (hr : 0 < r) (h : r ≤ d) :
    ∃ f : C(I, I), Fold d r f := by
  obtain ⟨v, hc, hv⟩ := exists_oscillation hr (h.trans hd')
  refine ⟨shake d v, shake_close hd v, shake_lift h hv, ?_, ?_⟩
  · intro a t
    obtain ⟨b, hb, he⟩ := hv t (v a)
    refine ⟨b, hb, (shake_shift he).trans ?_⟩
    exact (dist_triangle_right _ _ t).trans (by linarith)
  · intro a b hab
    have hba := (dist_comm b a).trans_le hab
    have close {x} (hx : x ∈ uIcc a b) (hvx : dist (v x) (v b) < r) :=
      shake_bound hd hd' hr (dist_between hx hab (by rw [dist_self]; positivity)) hvx
    have close' {y} (hy : y ∈ uIcc a b) (hvy : dist (v y) (v a) < r) :=
      shake_bound hd hd' hr (dist_between hy (by rw [dist_self]; positivity) hba) hvy
    rcases le_total a b with h | h
    · obtain ⟨x, y, hx, hxy, hy, hx', hy'⟩ := hc _ _ h
      have hx'' := mem_uIcc.mpr (Or.inl ⟨hx, hxy.trans hy⟩)
      exact ⟨x, y, hx'', mem_uIcc.mpr (.inl ⟨hxy, hy⟩), close hx'' hx',
        close' (mem_uIcc.mpr (.inl ⟨hx.trans hxy, hy⟩)) hy'⟩
    · obtain ⟨y, x, hy, hyx, hx, hy', hx'⟩ := hc _ _ h
      have hx'' : x ∈ uIcc a b := mem_uIcc.mpr (.inr ⟨hy.trans hyx, hx⟩)
      exact ⟨x, y, hx'', mem_uIcc.mpr (.inr ⟨hy, hyx⟩), close hx'' hx',
        close' (mem_uIcc.mpr (.inr ⟨hy, hyx.trans hx⟩)) hy'⟩

end TopologyByExample.ArcFibres
