/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Rays
import Mathlib.Topology.Order.Compact
import Mathlib.Tactic.Linarith

/-!
# Decomposition into an inner rectangle and a radial collar

On each ray choose the least possible radial parameter for
a representation with endpoint in the rectangle. The endpoint
then lies on the relative boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Panel

variable {m : ℕ} {A B C : Panel m} {x y z : V m}

theorem boundary_ray (hx : x ∈ A.region) (hne : x ≠ A.ctr) :
    ∃ t ∈ Ioc (0 : ℝ) 1, ∃ y ∈ A.region, y ∉ A.core ∧ mix t y A.ctr = x := by
  let S : Set (ℝ × V m) := (Icc (0 : ℝ) 1 ×ˢ A.region) ∩
    {p | mix p.1 p.2 A.ctr = x}
  have hs : IsCompact S := (isCompact_Icc.prod A.region_compact).inter_right
    (isClosed_eq (by fun_prop) continuous_const)
  have hn : S.Nonempty := ⟨(1, x), ⟨right_mem_Icc.mpr zero_le_one, hx⟩, mix_one _ _⟩
  obtain ⟨⟨t, y⟩, ⟨⟨ht, hy⟩, he⟩, hmin⟩ := hs.exists_isMinOn hn continuous_fst.continuousOn
  change mix t y A.ctr = x at he
  change t ∈ Icc (0 : ℝ) 1 at ht
  have hpos : 0 < t := ht.1.lt_of_ne fun e ↦ hne (by rw [← he, ← e, mix_zero])
  refine ⟨t, ⟨hpos, ht.2⟩, y, hy, ?_, he⟩
  intro h
  obtain ⟨r, hr, hz⟩ := extend_ray h
  have hr' : 0 < r := zero_lt_one.trans hr
  have hlt := div_lt_self hpos hr
  have hm : (t / r, mix r y A.ctr) ∈ S :=
    ⟨⟨⟨(div_pos hpos hr').le, hlt.le.trans ht.2⟩, hz⟩,
      by change mix (t / r) (mix r y A.ctr) _ = _; rw [mix_mul, div_mul_cancel₀ _ hr'.ne', he]⟩
  exact hlt.not_ge ((isMinOn_iff.mp hmin) _ hm)

theorem collar {t : ℝ} (hx : x ∈ A.region) (ht : 0 < t) :
    (∃ y ∈ A.region, mix t y A.ctr = x) ∨
    ∃ r ∈ Ioc t 1, ∃ y ∈ A.region, y ∉ A.core ∧ mix r y A.ctr = x := by
  by_cases he : x = A.ctr
  · exact Or.inl ⟨_, A.ctr_mem, (mix_self _ _).trans he.symm⟩
  obtain ⟨r, hr, y, hy, h, e⟩ := boundary_ray hx he
  rcases lt_or_ge t r with htr | htr
  · exact Or.inr ⟨r, ⟨htr, hr.2⟩, y, hy, h, e⟩
  left
  have hrt : r / t ∈ Icc (0 : ℝ) 1 :=
    ⟨(div_pos hr.1 ht).le, (div_le_one ht).mpr htr⟩
  refine ⟨_, mix_mem hrt hy A.ctr_mem, ?_⟩
  rw [mix_mul, mul_div_cancel₀ _ ht.ne', e]

end Panel

end TopologyByExample.FixedPointIndex.Sweep
