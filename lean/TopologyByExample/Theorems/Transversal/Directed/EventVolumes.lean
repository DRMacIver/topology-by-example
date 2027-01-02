/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import TopologyByExample.Theorems.Transversal.Directed.EventCodes

/-!
# Shrinking finite unions of intervals

There is a primitive recursive sequence of events of vanishing cost
containing each real infinitely often. For any sequence of vanishing
cost the reals covered eventually along a fixed infinite set form a null set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Alpha.Transversal.DirectedIdeals.Events

open Filter MeasureTheory Set Forcing.PartitionTight
open scoped ENNReal

variable {D : Set (Set ℕ)}

/-- The interval of index `j` at mesh `1/(k+1)`, starting the grid at `-(k+1)`. -/
noncomputable def cell (p : ℕ × ℕ) : Set ℝ :=
  Ico (p.2 / (p.1 + 1 : ℝ) - (p.1 + 1)) ((p.2 + 1 : ℝ) / (p.1 + 1) - (p.1 + 1))

/-- The event coded by a list. -/
noncomputable def event (e : Code) : Set ℝ := {z | ∃ p ∈ e, z ∈ cell p}

/-- Entrywise inclusion entails inclusion of events. -/
theorem event_mono {e f : Code} (h : e ⊆ f) : event e ⊆ event f := by
  rintro z ⟨p, hp, hz⟩
  exact ⟨p, h hp, hz⟩

private theorem volume_cell (p : ℕ × ℕ) :
    volume (cell p) = ENNReal.ofReal (p.1 + 1 : ℝ)⁻¹ := by
  rw [cell, Real.volume_Ico, sub_sub_sub_cancel_right, ← sub_div, add_sub_cancel_left, one_div]

/-- The cost bounds the measure, even when the intervals overlap. -/
theorem volume_event_le (e : Code) : volume (event e) ≤ ENNReal.ofReal (cost e) := by
  induction e with
  | nil =>
    have h : event [] = ∅ := eq_empty_of_forall_notMem fun _ ⟨_, h, _⟩ ↦ List.not_mem_nil h
    rw [h, measure_empty]
    exact zero_le
  | cons p e ih =>
    have hs : event (p :: e) ⊆ cell p ∪ event e := by
      rintro z ⟨a, ha, hz⟩
      rcases List.mem_cons.mp ha with rfl | hm
      · exact Or.inl hz
      · exact Or.inr ⟨a, hm, hz⟩
    refine (measure_mono hs).trans ((measure_union_le _ _).trans ?_)
    rw [volume_cell, show cost (p :: e) = (p.1 + 1 : ℝ)⁻¹ + cost e from rfl,
      ENNReal.ofReal_add (by positivity) (cost_nonneg e)]
    exact add_le_add le_rfl ih

/-- Eventual coverage along an infinite set is a null condition on the real. -/
theorem Shrinking.null {u : ℕ → Code} (hu : Shrinking D u) {E : Set ℕ} (hE : E.Infinite) :
    volume {z | ∀ᶠ n in atTop, n ∈ E → z ∈ event (u n)} = 0 := by
  let F (m : ℕ) := {z | ∀ n ≥ m, n ∈ E → z ∈ event (u n)}
  have hF (m : ℕ) : volume (F m) = 0 := by
    by_contra hn
    obtain ⟨q, hq⟩ := ENNReal.exists_inv_nat_lt hn
    obtain ⟨b, hb⟩ := eventually_atTop.mp (hu.small (q + 1))
    obtain ⟨n, he, hn'⟩ := hE.exists_gt (max m b)
    have hs : F m ⊆ event (u n) := fun _ hz ↦ hz n ((le_max_left _ _).trans hn'.le) he
    have hc : cost (u n) ≤ (↑(q + 1) : ℝ)⁻¹ := by
      rw [← one_div, le_div_iff₀ (by positivity)]
      exact hb n ((le_max_right _ _).trans hn'.le)
    exact hq.not_ge <| calc
      volume (F m) ≤ volume (event (u n)) := measure_mono hs
      _ ≤ ENNReal.ofReal (cost (u n)) := volume_event_le _
      _ ≤ ENNReal.ofReal (↑(q + 1) : ℝ)⁻¹ := ENNReal.ofReal_le_ofReal hc
      _ ≤ (q : ℝ≥0∞)⁻¹ := by
        rw [ENNReal.ofReal_inv_of_pos (by positivity), ENNReal.ofReal_natCast]
        exact ENNReal.inv_le_inv.mpr (Nat.cast_le.mpr (Nat.le_succ _))
  exact measure_mono_null (fun _ hz ↦ mem_iUnion.mpr (eventually_atTop.mp hz))
    (measure_iUnion_null hF)

/-- At each mesh, list the intervals covering a growing bounded part of the line. -/
def grid (n : ℕ) : Code :=
  if n.unpair.2 ≤ 2 * (n.unpair.1 + 1) * (n.unpair.1 + 1) then [n.unpair] else []

private theorem primrec_grid : Primrec grid := by
  have hd := Primrec.succ.comp (Primrec.fst.comp Primrec.unpair)
  exact Primrec.ite
    (Primrec.nat_le.comp (Primrec.snd.comp Primrec.unpair)
      (Primrec.nat_mul.comp (Primrec.nat_mul.comp (.const 2) hd) hd))
    (Primrec.list_cons.comp Primrec.unpair (.const [])) (.const [])

/-- Only finitely many nonempty entries occur at any given mesh. -/
theorem shrinking_grid (h : ArithClosed D) : Shrinking D grid := by
  refine ⟨Ar.eq h (primrec_grid.comp .fst) .snd, fun q ↦ ?_⟩
  filter_upwards [eventually_gt_atTop (Nat.pair q (2 * q * q))] with n hn
  unfold grid
  split
  · rename_i hj
    have hq : q ≤ n.unpair.1 + 1 := by
      by_contra! hlt
      have hm : StrictMono (Nat.pair q) := fun _ _ ↦ Nat.pair_lt_pair_right q
      have hj' := hj.trans (Nat.mul_le_mul (Nat.mul_le_mul_left 2 hlt.le) hlt.le)
      have hl := Nat.pair_lt_pair_left n.unpair.2 (Nat.lt_of_succ_lt hlt)
      rw [Nat.pair_unpair] at hl
      exact hn.not_ge (hl.le.trans (hm.monotone hj'))
    apply Cheap.mono (q := n.unpair.1 + 1) _ hq
    change ((n.unpair.1 + 1 : ℝ)⁻¹ + 0) * ↑(n.unpair.1 + 1) ≤ 1
    rw [add_zero, Nat.cast_succ, inv_mul_cancel₀ (by positivity)]
  · exact cheap_nil _

/-- Every real lies in a grid entry arbitrarily far out. -/
theorem grid_hits (z : ℝ) (m : ℕ) : ∃ n > m, z ∈ event (grid n) := by
  obtain ⟨a, ha⟩ := exists_nat_gt |z|
  let k := max a (m + 1)
  have hk : |z| < k + 1 := ha.trans_le <| (Nat.cast_le.mpr (le_max_left _ _)).trans
    (le_add_of_nonneg_right zero_le_one)
  let d : ℝ := k + 1
  have hd : 0 < d := by unfold d; positivity
  have hpos : 0 ≤ (z + d) * d :=
    mul_nonneg (neg_le_iff_add_nonneg.mp (abs_lt.mp hk).1.le) hd.le
  let j := ⌊(z + d) * d⌋₊
  have hj : j ≤ 2 * (k + 1) * (k + 1) := by
    apply Nat.floor_le_of_le
    push_cast
    refine mul_le_mul_of_nonneg_right ?_ hd.le
    rw [two_mul]
    exact add_le_add (abs_lt.mp hk).2.le le_rfl
  refine ⟨Nat.pair k j, (le_max_right _ _).trans (Nat.left_le_pair _ _), ?_⟩
  rw [grid, Nat.unpair_pair, ite_eq_left hj]
  refine ⟨(k, j), List.mem_singleton_self _, ?_⟩
  change (j : ℝ) / d - d ≤ z ∧ z < (j + 1 : ℝ) / d - d
  rw [sub_le_iff_le_add, div_le_iff₀ hd, lt_sub_iff_add_lt, lt_div_iff₀ hd]
  exact ⟨Nat.floor_le hpos, Nat.lt_floor_add_one _⟩

end TopologyByExample.Alpha.Transversal.DirectedIdeals.Events
