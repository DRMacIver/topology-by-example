/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Sector

/-!
# Recovering the coordinates off the trunk

The scaled label weights determine valid raw coordinates by dividing
by the amplitude when it is positive. At height zero all such weights
vanish, so division by zero also gives a valid choice of labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.GateSpace.Sector

open Gate

variable {B : Type} [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B]
  (π : C(B, Parameters))

/-- The part of the radial space off the common trunk. -/
def region : Set (X π) := {x | 0 < radius x ∧ height x < 1}

/-- Coordinates before scaling by the radius. -/
def read (x : region π) : Model B :=
  (radius x.val, height x.val, base x.val, fun i ↦ weight i x.val)

/-- The coordinates of every point in this region are admissible. -/
theorem read_mem (x : region π) : read π x ∈ admissible π := by
  obtain ⟨hr, hh⟩ := x.property
  refine ⟨⟨hr, (radius_mem x.val).2⟩, ⟨(height_mem x.val).1, hh⟩, radius_bound x.val hh,
    fun i ↦ ?_, fun i hi ↦ ?_, fun i j h ↦ ?_, fun N hN ↦ ?_⟩
  · exact ⟨(weight_mem i x.val).1, mul_le_of_le_one_right (amp_bounds (height_mem x.val)).1
      ((raw x.val).wt i).2⟩
  · obtain ⟨h, h', h''⟩ := active_height x.val (i := i) hi
    exact (raw x.val).large h h' i h''
  · obtain ⟨hij, hi, hj⟩ := h
    obtain ⟨h, h', h''⟩ := active_height x.val (i := i) hi
    exact (raw x.val).pair h h' i j hij h'' (active_height x.val (i := j) hj).2.2
  · change 1 < radius x.val * N at hN
    have hN' : 0 < N := Nat.pos_of_ne_zero (by
      rintro rfl
      rw [Nat.cast_zero, mul_zero] at hN
      exact hN.not_ge zero_le_one)
    rcases (height_mem x.val).1.lt_or_eq with h | h
    · obtain ⟨i, hi⟩ := (raw x.val).full h hh
      have he : weight i x.val = amp (height x.val) := by rw [weight, hi, mul_one]
      have hb := active_bound x.val (i := i) (he.symm ▸ amp_pos.mpr ⟨h, hh⟩)
      have hiN : i < N := by
        by_contra! hn
        exact hN.not_ge ((mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hn) hr.le).trans hb)
      exact ⟨⟨i, hiN⟩, he⟩
    · refine ⟨⟨0, hN'⟩, ?_⟩
      change weight 0 x.val = amp (height x.val)
      rw [weight, ← h, amp_zero, zero_mul]

/-- Every admissible tuple is read from a point in the region. -/
theorem range_read : range (read π) = admissible π := by
  refine Subset.antisymm (range_subset_iff.mpr (read_mem π)) ?_
  rintro ⟨r, h, b, w⟩ ⟨hr, hh, hb, hw, hl, hp, hf⟩
  change r ∈ Ioc (0 : ℝ) 1 at hr
  change h ∈ Ico (0 : ℝ) 1 at hh
  change ∀ i, 0 ≤ w i ∧ w i ≤ amp h at hw
  have ha := (amp_bounds ⟨hh.1, hh.2.le⟩).1
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / r)
  have hN' : 1 < r * N := by rw [mul_comm]; exact (div_lt_iff₀ hr.1).mp hN
  obtain ⟨i, hi⟩ := hf N hN'
  change w i = amp h at hi
  have active (j : ℕ) (hj : 0 < w j / amp h) : 0 < w j :=
    lt_of_not_ge fun hn ↦ hj.not_ge (div_nonpos_of_nonpos_of_nonneg hn ha)
  let p : Raw π := {
    r := r
    h := h
    b := b
    w := fun j ↦ w j / amp h
    rad := ⟨hr.1.le, hr.2⟩
    ht := ⟨hh.1, hh.2.le⟩
    wt := fun j ↦ ⟨div_nonneg (hw j).1 ha, div_le_one_of_le₀ (hw j).2 ha⟩
    bound := fun _ ↦ hb
    full := fun h₀ h₁ ↦ ⟨i, by rw [hi, div_self (amp_pos.mpr ⟨h₀, h₁⟩).ne']⟩
    large := fun _ _ j hj ↦ hl j (active j hj)
    pair := fun _ _ j k hjk hj hk ↦ hp j k ⟨hjk, active j hj, active k hk⟩ }
  have he : radius (place p) = r := radius_place p
  have ht : height (place p) = h := height_place p hr.1
  have hc : base (place p) = b := base_place p hr.1 hh.2
  refine ⟨⟨place p, he.symm ▸ hr.1, ht.symm ▸ hh.2⟩, ?_⟩
  unfold read
  simp only [he, ht, hc, Prod.mk.injEq, true_and]
  funext j
  rw [weight_place j p hr.1]
  change amp h * (w j / amp h) = w j
  rcases ha.lt_or_eq with h' | h'
  · exact mul_div_cancel₀ _ h'.ne'
  · rw [← h', zero_mul]
    exact le_antisymm (hw j).1 ((hw j).2.trans h'.ge)

end TopologyByExample.GateSpace.Sector
