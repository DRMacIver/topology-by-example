/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.TurnOrder

/-!
# A hypothetical reversal forces a deep right excursion

Suppose a later walk reverses two positions where the adjusted walk
has a positive fork. Compatibility with the original lift implies that
the original right leg must descend at least as deep as the left one
at the indicated levels. This applies even when the right endpoint is
one of the changed values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

/-- A pair reversed by the next walk, forming a positive fork after
turning but compatible with the original lift. -/
structure Conflict (t u : ℤ → ℤ) (l r x y : ℕ) : Prop
    extends Plan t (left u) (right u) l r where
  /-- No original fork straddles the two positions. -/
  aligned : Compatible u x y
  /-- The turn on the left gives a first visit. -/
  freshL : Fresh (turn t (left u) (right u) (left u)) x
  /-- The turn on the right gives a first visit. -/
  freshR : Fresh (turn t (left u) (right u) (right u)) y
  /-- The two adjusted legs reach opposite extremes. -/
  opposite : Oppose (turn t (left u) (right u) (left u))
    (turn t (left u) (right u) (right u)) x y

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

theorem start : ¬ Mark P Q P J ∧ V x = P x :=
  h.negative h.first h.opposite.low

theorem high : J < W y := by
  obtain ⟨a, ha, he⟩ := h.first.peak_reached x
  rw [← he]
  exact (h.le_turn h.first a).trans_lt (h.opposite.below a ha)

theorem deep : 0 < K ∧ -V x ≤ K := by
  have he := h.start.2
  have hd : -P x ≤ K := h.first.le_depth le_rfl
  have := h.opposite.low
  omega

theorem left_pos : ∃ a, x ≤ a ∧ Fresh P a ∧ peak P a ≤ J ∧ -P a = K := by
  obtain ⟨a, hf, ha, he⟩ := h.first.depth_first (h.first.peak_nonneg x)
  refine ⟨a, ?_, hf, ha, he⟩
  by_contra! hlt
  have hna : ¬ Mark P Q P (peak P a) := by
    rintro ⟨b, hb, hb', hd, hk⟩
    apply h.start.1
    exact ⟨b, hb, hb'.trans ha, hd, he ▸ (h.first.le_depth le_rfl).trans hk⟩
  have hh := (h.turn_leg h.first).fresh_neg h.freshL h.opposite.low hlt
  have hv : V a = P a := turn_of_unmarked hna
  have := h.deep.2
  omega

/-- A right record above the left level must follow a descent to `-K`. -/
theorem already_deep {b : ℕ} (hb : b ≤ y) (hbf : Fresh Q b) (hh : J < Q b) :
    ∃ k ≤ b, Q k ≤ -K := by
  by_contra! hn
  obtain ⟨a, hx, hf, ha, he⟩ := h.left_pos
  have hlow := h.deep.1
  have hj := h.first.peak_nonneg x
  have hop : Oppose P Q a b := by
    refine ⟨by omega, by omega, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
    · exact ((h.first.le_peak hi).trans ha).trans_lt hh
    have := hn i hi
    omega
  rcases h.aligned a b (hop.fork hf hbf) with h' | h'
  · exact hx.not_gt h'.1
  · exact hb.not_gt h'.2

theorem same_right (he : W y = Q y) : Fresh Q y ∧ J < Q y := by
  refine ⟨fun i hi hi' ↦ ?_, he ▸ h.high⟩
  have hv := (h.turn_leg h.second).fresh_pos h.freshR h.opposite.high hi
  have hu := h.le_turn h.second i
  omega

private theorem deeper_of_change (he : W y ≠ Q y) : K ≤ M := by
  by_contra! hn
  obtain ⟨⟨b, hb, hh, hd, hk⟩, hv⟩ := h.changed h.second he
  have hmb : depth Q b = M := le_antisymm (h.second.depth_mono hb hh) hk
  obtain ⟨a, hf, ha, heq⟩ := h.second.depth_first hb
  obtain ⟨c, hc, hv'⟩ := h.right_reach hb hd ha heq
  rw [hmb] at hv'
  have hya : y ≤ a := by
    by_contra! hay
    have := (h.turn_leg h.second).fresh_pos h.freshR h.opposite.high (hc.trans_lt hay)
    omega
  have hbj : b < J := by
    by_contra! hle
    have := h.first.depth_mono (h.first.peak_nonneg x) hle
    omega
  obtain ⟨d, hdx, hed, hfd⟩ := h.first.reach_peak (show 0 ≤ b + 1 by omega) (by omega : b + 1 ≤ J)
  have hpn := h.first.depth_nonneg hb
  have hop : Oppose Q P a d := by
    refine ⟨by omega, by omega, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
    · have := (h.second.le_peak hi).trans ha
      omega
    rcases hi.eq_or_lt with rfl | hi
    · omega
    have hpk : peak P i ≤ b := by
      apply h.first.peak_le
      intro k hk
      have := h.first.fresh_pos hfd (by omega) (hk.trans_lt hi)
      omega
    have := h.first.le_depth hpk
    omega
  rcases h.aligned d a (hop.fork' hfd hf) with h' | h'
  · exact hya.not_gt h'.2
  · exact hdx.not_gt h'.1

theorem deeper : K ≤ M := by
  by_cases he : W y = Q y
  · obtain ⟨hf, hh⟩ := h.same_right he
    obtain ⟨i, hi, he'⟩ := h.already_deep le_rfl hf hh
    have := h.second.le_depth (h.second.peak_mono hi)
    omega
  exact h.deeper_of_change he

end Conflict

end TopologyByExample.Accessible
