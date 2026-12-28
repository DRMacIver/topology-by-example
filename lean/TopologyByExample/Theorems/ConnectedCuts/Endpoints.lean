/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Schedule

/-!
# Endpoints of the matching

On the old side a tail of the sequence records the row, side and column.
On the new side a single nonzero coordinate records the side and column.
In particular no endpoint is used twice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts.Fan

open Filter

/-- A side of the fan and a column. -/
abbrev Index := Bool × ℕ

/-- The first coordinate past both prefixes in this row. -/
def length (n : ℕ) : ℕ := max (schedule n false).2.1 (schedule n true).2.1

theorem length_bound (n : ℕ) (i : Bool) : (schedule n i).2.1 ≤ length n := by
  cases i
  · exact le_max_left _ _
  · exact le_max_right _ _

/-- A permanent tag distinguishing all old endpoints. -/
def tag (n : ℕ) (j : Index) : ℕ := (exists_injective_nat (ℕ × Index)).choose (n, j) + 1

theorem tag_inj {n m : ℕ} {j k : Index} (h : tag n j = tag m k) : n = m ∧ j = k :=
  Prod.mk.inj ((exists_injective_nat (ℕ × Index)).choose_spec (Nat.add_right_cancel h))

theorem tag_ne_zero (n : ℕ) (j : Index) : tag n j ≠ 0 := Nat.succ_ne_zero _

/-- Complete a prescribed prefix by a constant tail. -/
def completePrefix (P : Prefix) (t : ℕ) : Source :=
  (P.1, fun k ↦ if h : k < P.2.1 then P.2.2 ⟨k, h⟩ else t)

/-- The old endpoint in the prescribed cylinder. -/
def old (n : ℕ) (j : Index) : Source :=
  completePrefix (schedule n j.1) (tag n j)

/-- The fresh endpoint in the component indexed by the row. -/
def young (n : ℕ) (j : Index) : Source :=
  (n + 1, fun k ↦ if k = j.2 then j.1.toNat + 1 else 0)

/-- The common limit of the two new sequences. -/
def root (n : ℕ) : Source := (n + 1, fun _ ↦ 0)

variable {n m k : ℕ} {i j : Index}

theorem old_first (n : ℕ) (j : Index) : (old n j).1 ≤ n := schedule_le n j.1

theorem old_tail (j : Index) (h : length n ≤ k) : (old n j).2 k = tag n j := by
  simp only [old, completePrefix, dite_eq_right (not_lt.mpr ((length_bound n j.1).trans h))]

theorem old_inj (h : old n i = old m j) : n = m ∧ i = j := by
  apply tag_inj
  rw [← old_tail i (le_max_left (length n) (length m)),
    ← old_tail j (le_max_right (length n) (length m)), h]

theorem old_ne_young (n m : ℕ) (i j : Index) : old n i ≠ young m j := by
  intro h
  let k := max (length n) (j.2 + 1)
  have h' : j.2 < k := Nat.lt_of_succ_le (le_max_right _ _)
  have he := old_tail i (show length n ≤ k from le_max_left _ _)
  simp only [h, young, ite_eq_right h'.ne'] at he
  exact tag_ne_zero n i he.symm

theorem old_ne_root (n m : ℕ) (i : Index) : old n i ≠ root m := by
  intro h
  have he := old_tail i (le_refl (length n))
  rw [h] at he
  exact tag_ne_zero n i he.symm

theorem young_ne_root (n m : ℕ) (i : Index) : young n i ≠ root m := by
  intro h
  have he := congrArg (fun p : Source ↦ p.2 i.2) h
  simp [young, root] at he

theorem young_tendsto (n : ℕ) (b : Bool) :
    Tendsto (fun m ↦ young n (b, m)) atTop (𝓝 (root n)) := by
  refine tendsto_const_nhds.prodMk_nhds (tendsto_pi_nhds.mpr fun k ↦ ?_)
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop k] with m hm
  simp [hm.ne]

theorem reserve_mem {r : Request} {x : Source} {k : ℕ} {b : Bool}
    (h : r b = prefixOf x k) (m : ℕ) : old (reserve r) (b, m) ∈ cylinder x k := by
  change completePrefix (schedule (reserve r) b) (tag (reserve r) (b, m)) ∈ cylinder x k
  rw [schedule_reserve, h]
  simp only [prefixOf, completePrefix]
  refine ⟨rfl, PiNat.mem_cylinder_iff.mpr ?_⟩
  exact fun t ht ↦ by simp [ht]

end TopologyByExample.ConnectedCuts.Fan
