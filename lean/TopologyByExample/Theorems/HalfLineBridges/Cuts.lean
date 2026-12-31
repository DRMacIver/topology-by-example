/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Circles
import Mathlib.Tactic.Linarith

/-!
# Disjoint ports in each block

The cuts along a half block have coordinates between two and three. An
incoming track changes charts on a short strip below its corresponding cut.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Circles

variable {D : Type} [Countable D]

/-- The point at which to leave the block. -/
def cut (i : D) : ℝ := 3 - Route.step (number i)

/-- The beginning of a change of charts. -/
def lower (i : D) : ℝ := 3 - Route.step (number i + 1)

theorem lower_gt (i : D) : 2 < lower i := by
  unfold lower
  linarith [Route.step_lt_one (number i + 1)]

theorem lower_lt (i : D) : lower i < cut i :=
  sub_lt_sub_left (Route.step_lt _) _

theorem cut_le (i : D) : cut i ≤ 3 := sub_le_self _ (Route.step_nonneg _)

theorem cut_gt (i : D) : 1 < cut i := (show (1 : ℝ) < 2 by norm_num).trans
  ((lower_gt i).trans (lower_lt i))

theorem cuts_ordered {i j : D} (h : number i < number j) : cut j ≤ lower i :=
  sub_le_sub_left (Route.step_mono.monotone h) _

/-- Coordinates along the last strip, parametrized by the interval from minus one to zero. -/
def switch (i : D) : ℝ ≃o ℝ := (OrderIso.addLeft 1).trans (stretch (lower_lt i))

@[simp] theorem switch_zero (i : D) : switch i 0 = cut i := by simp [switch]

@[simp] theorem switch_neg_one (i : D) : switch i (-1) = lower i := by simp [switch]

theorem switch_range (i : D) {t : ℝ} (ht : t ∈ Ioo (-1 : ℝ) 0) :
    switch i t ∈ Ioo (lower i) (cut i) :=
  ⟨(switch_neg_one _).symm.trans_lt ((switch i).strictMono ht.1),
    ((switch i).strictMono ht.2).trans_eq (switch_zero _)⟩

theorem switch_small (i : D) {t : ℝ} (ht : t ∈ Ioo (-1 : ℝ) 0) :
    switch i t ∈ Ioo (-2 : ℝ) 5 := by
  have hu := switch_range i ht
  exact ⟨by linarith [hu.1, lower_gt i], by linarith [hu.2, cut_le i]⟩

theorem switch_eq {i j : D} {s t : ℝ} (hs : s ∈ Ioo (-1 : ℝ) 0)
    (ht : t ∈ Ioo (-1 : ℝ) 0) (he : switch i s = switch j t) :
    i = j ∧ s = t := by
  have hu := switch_range i hs
  have hv := switch_range j ht
  rcases lt_trichotomy (number i) (number j) with h | h | h
  · exact (hu.1.not_ge (he.trans_le (hv.2.le.trans (cuts_ordered h)))).elim
  · cases number_injective h
    exact ⟨rfl, (switch _).injective he⟩
  exact (hv.1.not_ge (he.symm.trans_le (hu.2.le.trans (cuts_ordered h)))).elim

/-- The whole portion from the mark up to the cut. -/
def travel (i : D) := stretch (cut_gt i)

@[simp] theorem travel_zero (i : D) : travel i 0 = 1 := stretch_start _
@[simp] theorem travel_one (i : D) : travel i 1 = cut i := stretch_end _

theorem travel_range (i : D) {t : ℝ} (ht : t ∈ Ico (0 : ℝ) 1) :
    travel i t ∈ Ico (1 : ℝ) 4 := by
  have hu := ((travel i).strictMono ht.2).trans_eq (travel_one i)
  exact ⟨(travel_zero i).symm.trans_le ((travel i).monotone ht.1),
    by linarith [cut_le i]⟩

/-- Change from the full block coordinate to the last strip coordinate. -/
def change (i : D) := (travel i).trans (switch i).symm

@[simp] theorem change_one (i : D) : change i 1 = 0 := by
  simp only [change, OrderIso.trans_apply, travel_one, ← switch_zero]
  exact (switch i).symm_apply_apply _

theorem switch_change (i : D) (t : ℝ) : switch i (change i t) = travel i t :=
  (switch i).apply_symm_apply _

end Circles

end TopologyByExample.HalfLineBridges
