/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Relabel
public import TopologyByExample.Theorems.FixedPointSweep.PositionAvoid
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Regular sweeps with prescribed disjointness

First use general position for finiteness, then change the time
label. The compact spatial bound on every encounter allows the
new label to agree with a linear shear there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}

theorem regularize (h : Positioned R P Q) {L : Set (Panel m × Panel m)}
    (av : Avoid R P L) : ∃ S : Route m δ, Regular S P Q ∧ Avoid S P L := by
  obtain ⟨K, hK⟩ := R.rules.lipschitz R.e.continuous
  obtain ⟨r, hr, hl, he⟩ := R.ends
  let a := r / 2
  have ha : 0 < a := half_pos hr
  have hsum : a + a = r := add_halves r
  obtain ⟨b, hb, hinj⟩ := separating_row h.finite
    (η := min a (1 / 2 / ((K : ℝ) + 1))) (by positivity)
  obtain ⟨hb₁, hb₂⟩ := lt_min_iff.mp hb
  have hb₃ : ‖b‖ * K ≤ 1 / 2 :=
    (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right zero_le_one)
      (norm_nonneg b)).trans ((lt_div_iff₀ (by positivity)).mp hb₂).le
  obtain ⟨e, he'⟩ := input_shift hK hb₃ a
  let d (x : V m) := limitTime a (b x)
  have hd : Continuous d := by unfold d limitTime; fun_prop
  obtain ⟨S, hs⟩ := relabel_route (R := R) (d := d) ha (hsum ▸ hl : ∀ x t, t ≤ a + a →
    (R.e (x, t)).1 = (R.e (x, 0)).1) (by rwa [hsum]) (fun x ↦ limitTime_bound ha _)
    hd (limitTime_rules a b) he'
  have hsur : Surjective (relabel d) := (timeShear hd).surjective
  have hit (A B : Panel m) (w : E m) : Hit S P A B (relabel d w) ↔ Hit R P A B w := by
    simp only [Hit, hs]; rfl
  have evt (k) (w) : relabel d w ∈ events S P Q k ↔ w ∈ events R P Q k := by
    simp only [events, mem_ofPred_eq, hit]
  have eq (w) (hw : w ∈ events R P Q (m + 1)) : relabel d w = relabel b w := by
    simp only [relabel, d, limitTime_eq ha hb₁ (event_bound hw)]
  refine ⟨S, ⟨⟨?_, ?_⟩, ?_⟩, ?_⟩
  · apply (h.finite.image (relabel d)).subset
    intro z hz
    obtain ⟨w, rfl⟩ := hsur z
    exact ⟨_, (evt _ w).mp hz, rfl⟩
  · intro z hz
    obtain ⟨w, rfl⟩ := hsur z
    exact h.upper w ((evt _ w).mp hz)
  · intro z hz w hw hzw
    obtain ⟨x, rfl⟩ := hsur z
    obtain ⟨y, rfl⟩ := hsur w
    have hx := (evt _ x).mp hz
    have hy := (evt _ y).mp hw
    rw [eq x hx, eq y hy] at hzw
    exact congrArg _ (hinj hx hy hzw)
  · intro p hp z hz
    obtain ⟨w, rfl⟩ := hsur z
    exact av p hp _ ((hit _ _ _).mp hz)

theorem regular_avoid (hm : 0 < m) (Q : Tiling m) {L : Set (Panel m × Panel m)}
    (hl : L.Finite) (h : Avoid R P L) :
    ∃ S : Route m δ, Regular S P Q ∧ Avoid S P L := by
  obtain ⟨_, hp, hsv⟩ := position_avoid hm Q hl h
  exact regularize hp hsv

end TopologyByExample.FixedPointIndex.Sweep
