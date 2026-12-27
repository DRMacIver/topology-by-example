/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Conflict

/-!
# Excluding reversals in all compatible refinements

A first right visit as deep as the left descent would have to occur
at a marked level. Compatibility forces this visit before the right
leg rises past the left level. The same witness would therefore mark
the left level, where the adjusted walk is still negative.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

namespace Conflict

variable {t u : ℤ → ℤ} {l r x y : ℕ} (h : Conflict t u l r x y)

local notation "P" => left u
local notation "Q" => right u
local notation "J" => peak P x
local notation "H" => peak Q y
local notation "K" => depth P J
local notation "M" => depth Q H
local notation "V" => turn t P Q P
local notation "W" => turn t P Q Q

include h

private theorem visit_before {a b : ℕ} (ha : Fresh Q a) (he : Q a = -K)
    (hb : b ≤ y) (hf : Fresh Q b) (hh : J < Q b) : a ≤ b := by
  obtain ⟨i, hi, hi'⟩ := h.already_deep hb hf hh
  have := h.deep.1
  exact (ha.le_of_seen (h.second.between (n := i) (by omega) (by omega))).trans hi

private theorem mark_visit {a : ℕ} (ha : Fresh Q a) (he : Q a = -K)
    (hh : peak Q a ≤ H) : Mark P Q Q (peak Q a) := by
  rcases le_or_gt a y with hay | hay
  · by_contra hn
    have := h.opposite.above a hay
    rw [turn_of_unmarked hn, he] at this
    have := h.deep.2
    omega
  have hc : W y ≠ Q y := by
    intro heq
    obtain ⟨hf, hv⟩ := h.same_right heq
    exact hay.not_ge (h.visit_before ha he le_rfl hf hv)
  rw [le_antisymm hh (h.second.peak_mono hay.le)]
  exact (h.changed h.second hc).1

/-- No original lift can have this type of compatible reversal. -/
theorem impossible : False := by
  obtain ⟨a, ha, hh, he⟩ := h.second.reach_depth (h.second.peak_nonneg y) h.deep.1.le h.deeper
  have hle : peak Q a ≤ J := by
    by_contra! hn
    have hj := h.first.peak_nonneg x
    obtain ⟨b, hb, hv, hf⟩ := h.second.reach_peak (show 0 ≤ J + 1 by omega) (by omega : J + 1 ≤ H)
    have hab := h.visit_before ha he hb hf (by omega)
    obtain ⟨i, hi, he'⟩ := h.second.peak_reached a
    have hib : i < b := hi.trans_lt (lt_of_le_of_ne hab (fun hab' ↦ by
      have := congrArg Q hab'
      have := h.deep.1
      omega))
    have := h.second.fresh_pos hf (by omega) hib
    omega
  obtain ⟨b, hb, hb', hd, hk⟩ := h.mark_visit ha he hh
  have hu : -Q a ≤ depth Q (peak Q a) := h.second.le_depth le_rfl
  exact h.start.1 ⟨b, hb, hb'.trans hle, hd, by omega⟩

end Conflict

/-- Turning both legs using the common marking rule. -/
def adjusted (t u : ℤ → ℤ) : ℤ → ℤ :=
  join (turn t (left u) (right u) (left u)) (turn t (left u) (right u) (right u))

variable {t u v : ℤ → ℤ} {l r : ℕ}

theorem Plan.oriented (h : Plan t (left u) (right u) l r) (hv : Walk v)
    (he : Parallel u (u ∘ v)) : Oriented (adjusted t u ∘ v) := by
  have hl : left (adjusted t u) = turn t (left u) (right u) (left u) :=
    left_join (h.turn_leg h.first) (h.turn_leg h.second)
  have hr : right (adjusted t u) = turn t (left u) (right u) (right u) :=
    right_join _ _
  refine oriented_comp ?_ hv ?_
  · unfold Oriented
    rw [hl, hr]
    exact h.no_negative
  intro x y hxy
  rw [hl, hr]
  exact fun h₁ h₂ ho ↦
    Conflict.impossible ⟨h, compatible_of_parallel hv he hxy, h₁, h₂, ho⟩

end TopologyByExample.Accessible
