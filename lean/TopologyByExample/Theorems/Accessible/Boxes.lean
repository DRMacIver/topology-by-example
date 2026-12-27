/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Slide
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Tactic.Linarith

/-!
# Pointed chains of planar rectangles

Images of equal rectangles under a plane chart form a chain with
controlled overlap. We use the same horizontal radius at every
stage and vary the vertical radius.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Accessible

variable {i j : ℤ} {m : ℕ} {ρ ε : ℝ} {E : Chart} {z : Plane}

theorem int_bound_iff : |(i : ℝ)| ≤ m ↔ i.natAbs ≤ m := by
  rw [← Int.cast_abs, ← Int.natCast_natAbs, Int.cast_natCast, Nat.cast_le]

theorem int_dist_iff : |(i : ℝ) - j| ≤ m ↔ (i - j).natAbs ≤ m := by
  rw [← Int.cast_sub, int_bound_iff]

/-- A closed rectangle about the label `i`. -/
def box (ρ : ℝ) (i : ℤ) : Set Plane :=
  Icc ((i : ℝ) - 4) ((i : ℝ) + 4) ×ˢ Icc (-ρ) ρ

theorem mem_box : z ∈ box ρ i ↔ |z.1 - (i : ℝ)| ≤ 4 ∧ |z.2| ≤ ρ := by
  simp only [box, mem_prod, mem_Icc, abs_le]
  constructor
  · rintro ⟨⟨hl, hr⟩, h⟩
    exact ⟨⟨by linarith, by linarith⟩, h⟩
  rintro ⟨⟨hl, hr⟩, h⟩
  exact ⟨⟨by linarith, by linarith⟩, h⟩

/-- The corresponding link in a plane chart. -/
def strip (E : Chart) (ρ : ℝ) (i : ℤ) : Set Plane := E.fn '' box ρ i

theorem compact_strip (E : Chart) (ρ : ℝ) (i : ℤ) : IsCompact (strip E ρ i) :=
  (isCompact_Icc.prod isCompact_Icc).image E.cont

theorem strip_center (hρ : 0 < ρ) (E : Chart) (i : ℤ) : E.fn (i, 0) ∈ strip E ρ i :=
  mem_image_of_mem E.fn (mem_box.mpr (by simp [hρ.le]))

theorem strip_overlap (hρ : 0 < ρ) (E : Chart) (hh : (i - j).natAbs ≤ 4) :
    (strip E ρ i ∩ strip E ρ j).Nonempty := by
  have h := (int_dist_iff (m := 4)).mpr hh
  exact ⟨_, strip_center hρ E i, mem_image_of_mem E.fn
    (mem_box.mpr ⟨by simpa using h, by simpa using hρ.le⟩)⟩

theorem strip_separation (hi : z ∈ strip E ρ i) (hj : z ∈ strip E ρ j) :
    (i - j).natAbs ≤ 8 := by
  obtain ⟨x, hx, rfl⟩ := hi
  obtain ⟨y, hy, he⟩ := hj
  have := E.inj he
  subst y
  obtain ⟨ha, hb⟩ := abs_le.mp (mem_box.mp hx).1
  obtain ⟨hc, hd⟩ := abs_le.mp (mem_box.mp hy).1
  apply int_dist_iff.mp
  norm_num
  rw [abs_le]
  constructor <;> linarith

theorem strip_zero (hρ : 0 < ρ) (E : Chart) : (0, 0) ∈ strip E ρ 0 := by
  simpa [E.fix 0 le_rfl] using strip_center hρ E 0

theorem strip_on_ray {y : ℝ} (hρ : 0 < ρ) (hy : 0 ≤ y)
    (hz : (0, y) ∈ strip E ρ i) : (0, 0) ∈ strip E ρ i := by
  obtain ⟨z, hz, he⟩ := hz
  have := E.inj (he.trans (E.fix y hy).symm)
  subst z
  exact ⟨(0,0), mem_box.mpr ⟨(mem_box.mp hz).1, by simpa using hρ.le⟩, E.fix 0 le_rfl⟩

/-- Uniform control on all rectangles with labels in a bounded interval. -/
theorem Chart.control (E : Chart) (ρ : ℝ) (m : ℕ) (hε : 0 < ε) :
    ∃ δ > 0, ∀ i : ℤ, i.natAbs ≤ m → ∀ z ∈ box ρ i, ∀ w ∈ box ρ i,
      dist z w < δ → dist (E.fn z) (E.fn w) < ε := by
  let K : Set Plane := Icc (-(m : ℝ) - 4) ((m : ℝ) + 4) ×ˢ Icc (-ρ) ρ
  have hk : IsCompact K := isCompact_Icc.prod isCompact_Icc
  obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuousOn_iff.mp
    (hk.uniformContinuousOn_of_continuous E.cont.continuousOn) ε hε
  refine ⟨δ, hδ, fun i hi ↦ ?_⟩
  have hm := abs_le.mp (int_bound_iff.mpr hi)
  have hh : box ρ i ⊆ K := by
    rintro a ⟨⟨hl, hr⟩, hy⟩
    exact ⟨⟨by linarith [hm.1], by linarith [hm.2]⟩, hy⟩
  exact fun z hz w hw ↦ hd z (hh hz) w (hh hw)

end TopologyByExample.Accessible
