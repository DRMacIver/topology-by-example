/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Heading
public import TopologyByExample.Spaces.HoehnCopies.Radius
public import TopologyByExample.Spaces.HoehnCopies.Polar
import Mathlib.Tactic.Linarith

/-!
# Ordering successive turns

If two depths have the same direction then their unwrapped angles
either agree on the final half-turn or differ by a positive multiple
of three. In the first case the deeper point belongs to a higher
level. In both cases the ordering of radii is preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

variable {n : ℕ} {δ q r y z : ℝ}

private theorem order_last (h : q ≤ r) (hq : gate n ≤ q) (hr : r ≤ lead n) :
    radial q ≤ radial r := by
  rw [radial_last hq (h.trans hr), radial_last (hq.trans h) hr]
  linarith

private theorem order_same (hδ : 0 < δ) (hl : δ ≤ 1) (h : q < r) (hr : r ≤ lead n)
    (he : heading n δ r z = heading n δ q y) :
    y < z ∧ profile q (rise n y) ≤ profile r (rise n z) := by
  have hq : gate n ≤ q := by
    by_contra! hq
    have hh := heading_strict hδ hl n z h
    change heading n δ q z < heading n δ r z at hh
    rw [he, heading_front hq.le, heading_front hq.le] at hh
    exact lt_irrefl _ hh
  constructor
  · by_contra! hy
    have hh := heading_strict hδ hl n y h
    exact hh.not_ge ((heading_antitone hδ hl n r hy).trans_eq he)
  have ht : 2 ≤ q := by linarith [gate_bound n]
  rw [profile_full _ ht, profile_full _ (ht.trans h.le)]
  exact order_last h.le hq hr

private theorem order_later (hδ : 0 < δ) (hl : δ ≤ 1) (hq' : 0 ≤ q) (hr : r ≤ lead n)
    {k : ℤ} (hk : 0 < k) (he : heading n δ r z = heading n δ q y + 3 * k) :
    q + 2 ≤ r ∧ profile q (rise n y) ≤ profile r (rise n z) := by
  have hk' : 1 ≤ (k : ℝ) := by exact_mod_cast (show 1 ≤ k by omega)
  have h₁ := (heading_le hδ hl n r z).trans
    (((angle_strict hδ hl).monotone hr).trans_eq (angle_nat hδ hl _))
  have hq : q ≤ gate n := by
    by_contra! hq
    have hh := heading_gate hδ hl hq.le y
    unfold gate at hh
    linarith
  let j : ℤ := 3 * k
  have hj : (j : ℝ) = 3 * k := by simp [j]
  rw [heading_front hq, ← hj, ← angle_period] at he
  have hs := angle_strict hδ hl
  have hu : q + j ≤ r :=
    hs.le_iff_le.mp (he.ge.trans (heading_le hδ hl n r z))
  have hd : q + 2 ≤ r := by linarith
  refine ⟨hd, (profile_le _ (rise_le n y)).trans ?_⟩
  rw [profile_full _ (by linarith : 2 ≤ r), ← radial_period q j]
  rcases le_total r (gate n) with ht | ht
  · rw [heading_front ht] at he
    rw [hs.injective he]
  have hg := heading_gate hδ hl ht z
  rw [he, ← gate_angle n δ] at hg
  exact order_last hu (hs.le_iff_le.mp hg) hr

/-- Two distinct depths with the same angular direction are separated
by height or by a whole turn. Their radii are weakly ordered. -/
theorem winding_order (hδ : 0 < δ) (hl : δ ≤ 1) (hq : 0 ≤ q) (h : q < r)
    (hr : r ≤ lead n) (he : direction (heading n δ q y) = direction (heading n δ r z)) :
    (q + 2 ≤ r ∨ y < z) ∧ profile q (rise n y) ≤ profile r (rise n z) := by
  obtain ⟨k, hk⟩ := direction_inj he
  rcases lt_trichotomy k 0 with hneg | rfl | hpos
  · have hn : (k : ℝ) ≤ -1 := by exact_mod_cast (show k ≤ -1 by omega)
    linarith [heading_deficit hδ hl hr z, heading_le hδ hl n q y, angle_strict hδ hl h]
  · rw [Int.cast_zero, mul_zero, add_zero] at hk
    obtain ⟨h₁, h₂⟩ := order_same hδ hl h hr hk
    exact ⟨.inr h₁, h₂⟩
  obtain ⟨h₁, h₂⟩ := order_later hδ hl hq hr hpos hk
  exact ⟨.inl h₁, h₂⟩

end TopologyByExample.HoehnCopies
