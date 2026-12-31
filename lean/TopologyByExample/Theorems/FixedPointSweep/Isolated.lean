/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Event
public import TopologyByExample.Theorems.FixedPointSweep.DualOverlap
import Mathlib.Tactic.Linarith

/-!
# Isolation of a critical event

The constant end collars are free of encounters by finiteness.
Another dual block at least as high in primal dimension cannot
meet the same rectangle at that time. A coincidence would be
a higher event on the common part of the two blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}

theorem event_time (h : Positioned R P Q) {a : ℝ}
    (hl : ∀ x t, t ≤ a → (R.e (x, t)).1 = (R.e (x, 0)).1)
    (hr : ∀ x t, 1 - a ≤ t → (R.e (x, t)).1 = (R.e (x, 1)).1)
    (hz : z ∈ events R P Q (m + 1)) : a < z.2 ∧ z.2 < 1 - a := by
  obtain ⟨l, hlo⟩ := (h.finite.image Prod.snd).bddBelow
  obtain ⟨u, hup⟩ := (h.finite.image Prod.snd).bddAbove
  have bounds (t : ℝ) (ht : ∀ x, (R.e (x, t)).1 = (R.e (x, z.2)).1) : l ≤ t ∧ t ≤ u := by
    obtain ⟨A, ha, B, hb, hd, hc⟩ := hz
    have hw : R.e ((R.e.symm z).1, t) ∈ events R P Q (m + 1) := by
      refine ⟨_, ha, _, hb, hd, hit_iff.mpr ⟨hc.1, ?_⟩⟩
      rw [ht, ← R.symm_level z, Prod.mk.eta, Homeomorph.apply_symm_apply]
      exact hc.2
    have hm := mem_image_of_mem Prod.snd hw
    rw [R.level] at hm
    exact ⟨hlo hm, hup hm⟩
  constructor
  · by_contra! hle
    have h₁ := min_le_left l a
    have h₂ := min_le_right l a
    have h₃ := bounds (min l a - 1) fun x ↦
      (hl x _ (by linarith)).trans (hl x _ hle).symm
    linarith [h₃.1]
  · by_contra! hle
    have h₁ := le_max_left u (1 - a)
    have h₂ := le_max_right u (1 - a)
    have h₃ := bounds (max u (1 - a) + 1) fun x ↦
      (hr x _ (by linarith)).trans (hr x _ hle).symm
    linarith [h₃.2]

theorem isolated (h : Regular R P Q) (ha : A ∈ P.faces) (hb : B ∈ Q.faces)
    (hd : A.dim + B.dim = m + 1) (hz : Hit R P A B z)
    (hc : C ∈ P.faces) (hne : A ≠ C) (hle : A.dim ≤ C.dim)
    (hw : w ∈ B.target ×ˢ {z.2}) : (R.e.symm w).1 ∉ P.dual C := by
  intro hs
  have hw' : Hit R P C B w := ⟨hs, hw.1⟩
  have he : A.dim = C.dim := by have := h.le hc hb hw'; omega
  have e : w = z := h.separate ⟨_, hc, _, hb, by omega, hw'⟩ ⟨_, ha, _, hb, hd.ge, hz⟩ hw.2
  subst w
  obtain ⟨D, hd', hlt, hD⟩ := Tiling.dual_overlap hz.1 hs he hne
  have := h.le hd' hb (show Hit R P D B z from ⟨hD, hz.2⟩)
  omega

end TopologyByExample.FixedPointIndex.Sweep
