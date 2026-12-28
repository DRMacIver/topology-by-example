/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Mix
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Order.Compact

/-!
# Rays from the centre of a rectangle

Every point other than the centre is on a unique radial segment
ending at the relative boundary of a rectangle. This holds for
lower-dimensional rectangles in the same ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Panel

variable {m : ℕ} {A B C : Panel m} {x y z : V m}

variable {s t : ℝ}

theorem radial_lt (hx : x ∈ A.region) (hy : y ∉ A.core)
    (hs : 0 ≤ s) (ht : 0 < t)
    (he : mix s x A.ctr = mix t y A.ctr) : t ≤ s := by
  by_contra! h
  have hst : s / t ∈ Ico (0 : ℝ) 1 := ⟨div_nonneg hs ht.le, (div_lt_one ht).mpr h⟩
  apply hy
  have e : mix (s / t) x A.ctr = y := by
    apply mix_left (y := A.ctr) ht.ne'
    rw [mix_mul, mul_div_cancel₀ _ ht.ne', he]
  exact e ▸ mix_core hst hx A.ctr_core

theorem radial_unique (hx : x ∈ A.region) (hy : y ∈ A.region)
    (hxb : x ∉ A.core) (hyb : y ∉ A.core) (hs : 0 < s) (ht : 0 < t)
    (he : mix s x A.ctr = mix t y A.ctr) : s = t ∧ x = y := by
  have e := (radial_lt hy hxb ht.le hs he.symm).antisymm (radial_lt hx hyb hs.le ht he)
  subst t
  exact ⟨rfl, mix_left hs.ne' he⟩

theorem extend_ray (hx : x ∈ A.core) : ∃ t : ℝ, 1 < t ∧ mix t x A.ctr ∈ A.region := by
  have he : ∀ᶠ t : ℝ in 𝓝 1, ∀ i, A.lo i ≤ mix t x A.ctr i ∧
      mix t x A.ctr i ≤ A.hi i := by
    apply eventually_all.mpr
    intro i
    by_cases h : i ∈ A.axes
    · have hc : Continuous (fun t : ℝ ↦ mix t x A.ctr i) := by fun_prop
      have ho : mix 1 x A.ctr i ∈ Ioo (A.lo i) (A.hi i) := by simpa using hx.2 i h
      exact (hc.continuousAt.eventually (isOpen_Ioo.eventually_mem ho)).mono
        fun _ h' ↦ ⟨h'.1.le, h'.2.le⟩
    · exact Eventually.of_forall fun t ↦ by
        rw [mix_apply, pinned hx.1 h, pinned A.ctr_mem h, ← eq_of_inactive h]
        constructor <;> linarith
  obtain ⟨t, h, ht⟩ := ((he.filter_mono (nhdsWithin_le_nhds (s := Ioi 1))).and
    eventually_mem_nhdsWithin).exists
  exact ⟨t, ht, fun i ↦ (h i).1, fun i ↦ (h i).2⟩

end Panel

end TopologyByExample.FixedPointIndex.Sweep
