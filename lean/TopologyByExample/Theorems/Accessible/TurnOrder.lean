/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Turning
public import TopologyByExample.Theorems.Accessible.Orientation

/-!
# Order after turning excursions

Every change on the left is bounded by a value already attained during
a witnessing excursion on the right. At a remaining negative value on
the right, a left descent at least as deep is also unchanged. This
excludes negatively oriented forks of the adjusted walk.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

namespace Plan

variable {t : ℤ → ℤ} {p q f : ℕ → ℤ} {l r i a b : ℕ} {j : ℤ}
variable (h : Plan t p q l r)
include h

theorem negative (hf : Band f l r) (hi : turn t p q f i < 0) :
    ¬ Mark p q f (peak f i) ∧ turn t p q f i = f i := by
  have hn : ¬ Mark p q f (peak f i) := fun hm ↦ hi.not_ge (h.turn_nonneg hf hm)
  exact ⟨hn, turn_of_unmarked hn⟩

theorem peak_before (hf : Band f l r) (i : ℕ) :
    peak f i ≤ peak (turn t p q f) i := by
  obtain ⟨j, hj, he⟩ := hf.peak_reached i
  rw [← he]
  exact (h.le_turn hf j).trans ((h.turn_leg hf).le_peak hj)

theorem turn_reach (hf : Band f l r) (hm : Mark p q f (peak f i))
    (hi : -f i = depth f (peak f i)) :
    ∃ a ≤ i, turn t p q f a = reach t (depth f (peak f i)) := by
  have hr := h.ready hf (hf.peak_nonneg _) hm
  obtain ⟨x, ⟨hx, hx'⟩, he⟩ := hr.available.last hr.size
  obtain ⟨a, ha, hp, hy, hs⟩ := hf.span_visit (i := i) (d := -x) (by omega) (by omega)
  rw [neg_neg] at hy
  refine ⟨a, ha, ?_⟩
  rw [turn_eq (show Mark p q f (peak f a) from hp.symm ▸ hm), hp, hy]
  exact hr.rolled_last (hf.span_nonneg _) (hp ▸ (hf.span_bounds a).2) hx' (by omega) he

theorem right_reach (_hj : 0 ≤ j) (hd : depth p j < depth q j)
    (hi : peak q i ≤ j) (he : -q i = depth q j) :
    ∃ a ≤ i, turn t p q q a = reach t (depth q j) := by
  have hk := h.second.peak_nonneg i
  have he' : depth q (peak q i) = depth q j :=
    le_antisymm (h.second.depth_mono hk hi) (he ▸ h.second.le_depth (le_refl (peak q i)))
  have hlt : depth p (peak q i) < depth q (peak q i) :=
    (h.first.depth_mono hk hi).trans_lt (hd.trans_eq he'.symm)
  rw [← he']
  exact h.turn_reach h.second (mark_of_deeper hk hlt) (he.trans he'.symm)

private theorem depth_witness (hj : 0 ≤ j) (hj' : j ≤ peak q i)
    (hd : depth p j < depth q j) (hn : ¬ Mark p q q (peak q i)) :
    (reach t (depth q j) : ℤ) ≤ peak (turn t p q q) i := by
  obtain ⟨a, ha, he⟩ := h.second.depth_reached hj
  obtain ⟨b, hb, hv⟩ := h.right_reach hj hd ha he
  have hji : j < peak q i := lt_of_le_of_ne hj' fun heq ↦
    hn ⟨j, hj, hj', hd, heq.symm ▸ le_rfl⟩
  have hai : a ≤ i := le_of_not_gt fun hh ↦
    hji.not_ge ((h.second.peak_mono hh.le).trans ha)
  rw [← hv]
  exact (h.turn_leg h.second).le_peak (hb.trans hai)

private theorem below_right (hn : ¬ Mark p q q (peak q i))
    (hj : peak p a ≤ peak q i) :
    turn t p q p a ≤ peak (turn t p q q) i := by
  by_cases he : turn t p q p a = p a
  · rw [he]
    exact (h.first.le_peak le_rfl).trans (hj.trans (h.peak_before h.second _))
  obtain ⟨⟨b, hb, hb', hd, hs⟩, hv⟩ := h.changed h.first he
  have ha := h.second.available h.traces hb (h.second.depth_nonneg hb) le_rfl
  exact hv.trans ((Int.ofNat_le.mpr (ha.reach_mono hs)).trans
    (h.depth_witness hb (hb'.trans hj) hd hn))

/-- A right descent cannot be coupled with an opposing left ascent. -/
theorem no_negative (a b : ℕ) : ¬ Oppose (turn t p q q) (turn t p q p) a b := by
  intro ho
  obtain ⟨hn, hev⟩ := h.negative h.second ho.low
  have ha := h.second.peak_nonneg a
  have hd : depth q (peak q a) ≤ depth p (peak q a) :=
    le_of_not_gt fun hh ↦ hn (mark_of_deeper ha hh)
  obtain ⟨c, hc, he⟩ := h.first.depth_reached ha
  have hnc : ¬ Mark p q p (peak p c) := by
    rintro ⟨k, hk, hka, hk', hh⟩
    exact hn ⟨k, hk, hka.trans hc, hk', hd.trans (he ▸ (h.first.le_depth le_rfl).trans hh)⟩
  have hcb : b < c := by
    by_contra! hh
    have := ho.above c hh
    rw [turn_of_unmarked hnc, hev] at this
    have := h.second.le_depth (le_refl (peak q a))
    omega
  obtain ⟨d, hd', he'⟩ := (h.turn_leg h.second).peak_reached a
  have := ho.below _ hd'
  rw [he'] at this
  exact this.not_ge (h.below_right hn ((h.first.peak_mono hcb.le).trans hc))

end Plan

end TopologyByExample.Accessible
