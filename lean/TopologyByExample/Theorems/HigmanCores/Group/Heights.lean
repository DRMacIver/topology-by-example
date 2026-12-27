/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Tree
public import TopologyByExample.Slices.FiniteT0.BundlePart02

/-!
# A single upper-height table for all forty cores

For every old vertex retained in a core, all its upper bounds
in the ambient diagram are retained. Thus we can use the same heights
for old vertices in every contraction and check the principal upper
sets of new minima separately.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

open MapSearch Arc FiniteT0

/-- The part of the weight table carrying value one. -/
def positive : ℕ := pack 256 [
    0xfffffff00000000000c00000000030000fffffffffffffffffffff0000000000, 0x3fffffc0ff0000000f00f]

/-- Proposed upper heights. Each new minimum has height two, and
each wedge vertex has height minus seven. -/
def weight (x : ℕ) : ℤ :=
  if Nat.blt x 40 then 2
  else if Nat.beq x 308 || Nat.beq x 309 then -7
  else if MapSearch.bit positive x then 1 else -1

/-- Sum an integer-valued function over a range. -/
def sumTo (f : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | n + 1 => Int.add (sumTo f n) (f n)

theorem sumTo_eq (f : ℕ → ℤ) (n : ℕ) : sumTo f n = ∑ j ∈ Finset.range n, f j := by
  induction n with
  | zero => simp [sumTo]
  | succ n ih =>
    rw [Finset.sum_range_succ, ← ih]
    rfl

/-- Sum using the mask of retained vertices. -/
def total (j : ℕ) (f : ℕ → ℤ) : ℤ :=
  sumTo (fun y ↦ if MapSearch.bit (keep j) y then f y else 0) ambient.n

theorem sum_core (i : Fin 40) [Fintype (Core i)] (f : ℕ → ℤ) :
    ∑ x : Core i, f (idx x) = total i.val f := by
  rw [total, sumTo_eq, ← Finset.sum_filter]
  refine Finset.sum_bij' (fun x _ ↦ idx x) (fun y _ ↦ point i y)
    (fun x _ ↦ ?_) (fun _ _ ↦ Finset.mem_univ _) (fun x _ ↦ point_idx i x)
    (fun y hy ↦ ?_) (fun _ _ ↦ rfl)
  · rw [Finset.mem_filter, Finset.mem_range, MapSearch.bit_eq]
    exact node_iff.mp (node_idx i x)
  rw [Finset.mem_filter, Finset.mem_range, MapSearch.bit_eq] at hy
  exact idx_point i (node_iff.mpr hy)

/-- Weight contributed by y to the principal upper set of x. -/
def contribution (x y : ℕ) : ℤ :=
  if MapSearch.bit (ambient.row y) x then weight y else 0

/-- Sum over the upper set of an old vertex, or over the upper set
of a new minimum in the one core containing it. -/
def column (x : ℕ) : ℤ :=
  if Nat.blt x 40 then total x (contribution x) else sumTo (contribution x) ambient.n

private def closed (j y : ℕ) : Bool :=
  MapSearch.bit (keep j) y ||
    Nat.beq (Nat.shiftRight (Nat.land (ambient.row y) (keep j)) 40) 0

set_option maxRecDepth 6000 in
-- Removing a triple of old vertices leaves an upper set among the old points.
private theorem old_upper : natAll (fun j ↦ natAll (closed j) ambient.n) 40 = true :=
  by decide +kernel

variable (i : Fin 40)

theorem keep_above {x : Core i} (hx : 40 ≤ idx x) {y : ℕ} (hy : y < ambient.n)
    (h : (ambient.row y).testBit (idx x) = true) : MapSearch.bit (keep i.val) y = true := by
  have t := natAll_sound (natAll_sound old_upper i.val i.isLt) y hy
  rw [closed, Bool.or_eq_true, Nat.beq_eq] at t
  refine t.resolve_right fun e ↦ ?_
  have hm : ((ambient.row y &&& keep i.val) >>> 40).testBit (idx x - 40) = true := by
    rw [Nat.testBit_shiftRight, Nat.add_sub_of_le hx, Nat.testBit_and, h, Bool.true_and]
    exact x.property
  rw [show (ambient.row y &&& keep i.val) >>> 40 = 0 from e, Nat.zero_testBit] at hm
  exact Bool.false_ne_true hm

theorem total_column (x : Core i) :
    total i.val (contribution (idx x)) = column (idx x) := by
  unfold column
  split
  · rename_i h
    obtain h | h := old_or_merged i x
    · exact (Nat.not_lt.mpr h (Nat.blt_eq.mp ‹_›)).elim
    rw [show idx x = i.val from congrArg Code.Space.val h]
  rename_i hn
  have hx : 40 ≤ idx x := Nat.le_of_not_gt (mt Nat.blt_eq.mpr hn)
  rw [total, sumTo_eq, sumTo_eq]
  refine Finset.sum_congr rfl fun y hy ↦ ?_
  by_cases he : (ambient.row y).testBit (idx x) = true
  · rw [ite_eq_left (keep_above i hx (Finset.mem_range.mp hy) he)]
  simp only [contribution, MapSearch.bit_eq, ite_eq_right he, ite_self]

theorem height_recurrence [Fintype (Core i)] [DecidableLE (Core i)] (x : Core i) :
    (∑ y : Core i, if x ≤ y then weight (idx y) else 0) = column (idx x) := by
  rw [← total_column i, ← sum_core]
  refine Finset.sum_congr rfl fun y _ ↦ ?_
  unfold contribution
  have h : x ≤ y ↔ MapSearch.bit (ambient.row (idx y)) (idx x) = true := by
    rw [MapSearch.bit_eq]
    exact Code.le_iff_testBit
  exact if_congr h rfl rfl

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
