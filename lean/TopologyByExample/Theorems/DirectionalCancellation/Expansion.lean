/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DirectionalCancellation.Tube
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Radial
public import TopologyByExample.Theorems.FixedPointSupportedSpace
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Transverse expansion in a thin cylinder

Radial changes have profile bounded by the midpoint of the radius
and the room available up to the ends or sides. The cutoff grows
with time and gives a continuous family fixed outside one cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.DirectionalCancellation

open Cancellation
open scoped unitInterval

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  {ν : ℝ → ℝ} {R : ℝ}

/-- Available transverse radius, tapered towards each end. -/
def cap (R s : ℝ) : ℝ := min R (min (s + R) (1 + R - s))

theorem cap_eq {s : ℝ} (h : s ∈ Icc (0 : ℝ) 1) : cap R s = R :=
  min_eq_left (le_min (le_add_of_nonneg_left h.1) (by linarith only [h.2]))

omit [NormedSpace ℝ E] [ProperSpace E] in
private theorem cap_off {p : ℝ × E} {t : I} (hp : p ∉ tube E R) :
    (t : ℝ) * cap R p.1 ≤ ‖p.2‖ := by
  by_contra! h
  have hc : 0 < cap R p.1 := pos_of_mul_pos_right ((norm_nonneg _).trans_lt h) t.property.1
  have hh := h.trans_le (mul_le_of_le_one_left hc.le t.property.2)
  obtain ⟨ha, hb, hd⟩ := by simpa only [cap, lt_min_iff] using hh
  exact hp ⟨⟨by linarith [norm_nonneg p.2], by linarith [norm_nonneg p.2]⟩,
    mem_closedBall_zero_iff.mpr ha.le⟩

omit [ProperSpace E] in
private theorem expand_dist (h : Gauge ν) (hR : 0 < R) (p : ℝ × E) (t : I) :
    dist (h.expand ((t : ℝ) * cap R p.1) p.2) p.2 ≤ R + R := by
  by_cases hp : p ∈ tube E R
  · have hr : ‖p.2‖ ≤ R := mem_closedBall_zero_iff.mp hp.2
    have ht : (t : ℝ) * cap R p.1 ≤ R :=
      (mul_le_mul_of_nonneg_left (min_le_left _ _) t.property.1).trans
        (mul_le_of_le_one_left hR.le t.property.2)
    apply (dist_le_norm_add_norm _ _).trans
    rw [h.expand_norm, radius]
    exact add_le_add (max_le hr ((min_le_right _ _).trans (by linarith))) hr
  rw [h.expand_off (cap_off hp), dist_self]
  exact add_nonneg hR.le hR.le

/-- The radial expansion in a cylinder, leaving its axis fixed. -/
theorem transverse (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
    (h : Gauge ν) (hR : 0 < R) :
    ∃ A ∈ Isotopy.supportedIn (tube E R), ∀ p,
      (A.map 1 p).1 = p.1 ∧ ‖(A.map 1 p).2‖ = radius ν (cap R p.1) ‖p.2‖ := by
  let a (t : I) (s : ℝ) := (t : ℝ) * cap R s
  let g (t : I) (p : ℝ × E) := (p.1, h.expand (a t p.1) p.2)
  have hc : Continuous fun p : I × ℝ × E ↦ g p.1 p.2 := by
    refine continuous_snd.fst.prodMk (h.expand_continuous ?_ continuous_snd.snd)
    unfold a cap
    fun_prop
  have h₀ (p : ℝ × E) : g 0 p = p := by
    have hi : a 0 p.1 ≤ ‖p.2‖ := by simp [a]
    exact Prod.ext rfl (h.expand_off hi)
  have hb (t) : Function.Bijective (g t) := by
    constructor
    · rintro ⟨s, v⟩ ⟨u, w⟩ he
      obtain rfl : s = u := congrArg Prod.fst he
      exact Prod.ext rfl ((h.expand (a t s)).injective (congrArg Prod.snd he))
    rintro ⟨s, w⟩
    obtain ⟨v, hv⟩ := (h.expand (a t s)).surjective w
    exact ⟨(s, v), Prod.ext rfl hv⟩
  have hd (t p) : dist (g t p) p ≤ R + R := by
    rw [Prod.dist_eq]
    exact max_le ((dist_self _).trans_le (add_nonneg hR.le hR.le)) (expand_dist h hR p t)
  obtain ⟨A, he⟩ := Isotopy.exists_of_bounded g hc h₀ hb hd
  refine ⟨A, fun t p hp ↦ ?_, fun p ↦ ?_⟩
  · rw [he]
    exact Prod.ext rfl (h.expand_off (cap_off hp))
  rw [he]
  refine ⟨rfl, ?_⟩
  change ‖h.expand (a 1 p.1) p.2‖ = _
  unfold a
  rw [h.expand_norm, show ((1 : I) : ℝ) = 1 from rfl, one_mul]

end TopologyByExample.FixedPointIndex.DirectionalCancellation
