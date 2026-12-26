/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceSeparation
public import TopologyByExample.Theorems.Develop

/-!
# A development by shrinking bands and tails

At a compact-column point only the bands in its own column can contribute
to its star. A sequence term eventually lies in no band or tail of the cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences.Data

open Set Topology TopologicalSpace Metric Space

variable {I : Type} (A : Data I)

/-- A compatible metric on each compact column for choosing the balls of the development. -/
local instance metric (n : ℕ) : MetricSpace (Cube n) := by
  have := metrizable_cube n
  exact metrizableSpaceMetric _

private def radius (k : ℕ) : ℝ := 1 / ((k : ℝ) + 1)

private theorem radius_pos (k : ℕ) : 0 < radius k := Nat.one_div_pos_of_nat

private def cell (k : ℕ) : A.Space → Set A.Space
  | .base n x => A.band n (ball x (radius k)) k
  | .tip i => A.tail i k
  | .term i n => {term i n}

private theorem cell_open (k : ℕ) (p : A.Space) : IsOpen (A.cell k p) ∧ p ∈ A.cell k p := by
  cases p with
  | base _ _ =>
    exact ⟨A.isOpen_band isOpen_ball k, base_mem_band.mpr (mem_ball_self (radius_pos k))⟩
  | tip i => exact ⟨A.isOpen_tail i k, tip_mem_tail.mpr rfl⟩
  | term i n => exact ⟨A.isOpen_term i n, rfl⟩

private theorem star_base (n : ℕ) (x : Cube n) {W : Set A.Space}
    (hw : IsOpen W) (hx : base n x ∈ W) :
    ∃ k, ∀ p, base n x ∈ A.cell k p → A.cell k p ⊆ W := by
  obtain ⟨U, hu, hy, l, hl⟩ := band_of_open hw hx
  obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.mp hu x hy
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt (half_pos hr)
  have hk : radius (max m l) < r / 2 :=
    (one_div_le_one_div_of_le (by positivity)
      (add_le_add_left (Nat.cast_le.mpr (le_max_left _ _)) _)).trans_lt hm
  refine ⟨max m l, ?_⟩
  rintro (⟨t, y⟩ | i | ⟨i, t⟩) hp
  · obtain rfl := column_of_base_mem hp
    refine (band_mono (fun z hz ↦ hb ?_) (le_max_right _ _)).trans hl
    have hxy := mem_ball.mp (base_mem_band.mp hp)
    rw [mem_ball] at hz ⊢
    linarith [dist_triangle_right z x y]
  · exact (base_notMem_tail hp).elim
  cases mem_singleton_iff.mp hp

private theorem star_tip (i : I) {W : Set A.Space} (hw : IsOpen W) (hi : tip i ∈ W) :
    ∃ k, ∀ p, tip i ∈ A.cell k p → A.cell k p ⊆ W := by
  obtain ⟨k, hk⟩ := tail_of_open hw hi
  refine ⟨k, ?_⟩
  rintro (⟨_, _⟩ | j | ⟨_, _⟩) hp
  · exact (tip_notMem_band hp).elim
  · obtain rfl := tip_mem_tail.mp hp
    exact hk
  cases mem_singleton_iff.mp hp

private theorem star_term (i : I) (n : ℕ) {W : Set A.Space} (hi : term i n ∈ W) :
    ∃ k, ∀ p, term i n ∈ A.cell k p → A.cell k p ⊆ W := by
  let k := max (n + 1) (A.height i n)
  refine ⟨k, ?_⟩
  rintro (⟨m, _⟩ | j | ⟨_, _⟩) hp
  · obtain rfl := column_of_term_mem hp
    exact ((term_mem_band.mp hp).2.not_ge (le_max_right _ _)).elim
  · exact ((Nat.lt_irrefl n) ((le_max_left _ _).trans (term_mem_tail.mp hp).2)).elim
  cases mem_singleton_iff.mp hp
  exact singleton_subset_iff.mpr hi

/-- The bands, tails and singletons give a development. -/
theorem developable : Develop.Developable A.Space := by
  refine ⟨A.cell, A.cell_open, fun p V hv ↦ ?_⟩
  obtain ⟨W, hs, hw, hp⟩ := mem_nhds_iff.mp hv
  suffices ∃ k, ∀ q, p ∈ A.cell k q → A.cell k q ⊆ W by
    obtain ⟨k, hk⟩ := this
    exact ⟨k, fun q h ↦ (hk q h).trans hs⟩
  cases p with
  | base n x => exact A.star_base n x hw hp
  | tip i => exact A.star_tip i hw hp
  | term i n => exact A.star_term i n hp

/-- All the column sequence spaces are Moore spaces. -/
theorem moore : Develop.Moore A.Space :=
  ⟨⟨inferInstance, A.t2⟩, A.developable⟩

/-- The stars give a countable neighbourhood basis. -/
theorem firstCountable : FirstCountableTopology A.Space := by
  have := A.developable
  exact Develop.first

end TopologyByExample.ColumnSequences.Data
