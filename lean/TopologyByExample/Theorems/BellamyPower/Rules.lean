/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BellamyPower.Targets

/-!
# Free coordinates and the prescribed prefixes

Every target satisfies all earlier rules. Over each possible free
coordinate the targets include all rational angles. Thus countably
many turns suffice to detect variation in any coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

theorem fill_congr {c d : Stream} {j : ℕ} (h : ∀ i ≤ j, c i = d i) : fill c j = fill d j := by
  induction j using Nat.strong_induction_on with
  | ind j ih =>
    cases j with
    | zero => exact h 0 le_rfl
    | succ n =>
      have he : gap n (fill c) = gap n (fill d) := gap_congr fun i hi ↦
        ih i (Nat.lt_succ_of_le hi) (fun k hk ↦ h k (hk.trans (Nat.le_succ_of_le hi)))
      rw [fill_succ, fill_succ, he, h _ le_rfl]

theorem target_prefix {n i : ℕ} (h : i ≤ n) : target n i = fill (driver n) i :=
  state_eq _ h

theorem target_before {i j : ℕ} (h : i < j) (k : ℕ) :
    target (Nat.pair j k) i = target (j - 1) i := by
  rw [target_prefix (h.le.trans (Nat.left_le_pair _ _)), target_prefix (by omega)]
  exact fill_congr fun m hm ↦ driver_before (hm.trans_lt h) _

theorem target_at (j k : ℕ) : target (Nat.pair j k) j = Circle.exp (angles k) := by
  rw [target_prefix (Nat.left_le_pair _ _), ← driver_at j k]
  cases j with
  | zero => rfl
  | succ j =>
    have h : gap j (fill (driver (Nat.pair (j + 1) k))) = 0 := by
      apply gap_zero.mpr
      intro i hi
      rw [← target_prefix (hi.trans ((Nat.le_succ _).trans (Nat.left_le_pair (j + 1) k))),
        target_before (Nat.lt_succ_of_le hi), Nat.succ_sub_one]
    rw [fill_succ, ite_eq_left h]

/-- A new circle is inserted over the target prefix. Everywhere else
the next coordinate winds with the reciprocal squared distance. -/
def rule (n : ℕ) (z : Stream) : Prop :=
  gap n z ≠ 0 → z (n + 1) = Circle.exp (gap n z)⁻¹

theorem rule_congr {n : ℕ} {z w : Stream} (h : ∀ i ≤ n + 1, z i = w i) :
    rule n z ↔ rule n w := by
  unfold rule
  rw [h _ le_rfl, gap_congr (fun _ hi ↦ h _ (Nat.le_succ_of_le hi))]

theorem rule_fill (n : ℕ) (c : Stream) : rule n (fill c) := by
  intro h
  rw [fill_succ, ite_eq_right h]

theorem rule_target {i n : ℕ} (h : i < n) : rule i (target n) :=
  (rule_congr (fun _ hj ↦ target_prefix (hj.trans h))).mpr (rule_fill _ _)

/-- The first `n` constraints, with later coordinates unrestricted. -/
def stage (n : ℕ) : Set Stream := {z | ∀ i < n, rule i z}

/-- The compactum obtained by all stages of the construction. -/
def tower : Set Stream := {z | ∀ i, rule i z}

/-- Points in the tower. -/
abbrev Tower := ↥tower

theorem fill_mem (c : Stream) : fill c ∈ tower := fun i ↦ rule_fill i c

instance : Nontrivial Tower := by
  let x : Circle := -1
  let y : Circle := 1
  have h : x ≠ y := Circle.neg_ne_self _
  exact ⟨⟨_, fill_mem (fun _ ↦ x)⟩, ⟨_, fill_mem (fun _ ↦ y)⟩,
    fun he ↦ h (congrArg (fun z : Tower ↦ z.val 0) he)⟩

theorem tower_eq : tower = ⋂ n, stage n := by
  ext z
  rw [mem_iInter]
  exact ⟨fun hz _ i _ ↦ hz i, fun hz i ↦ hz (i + 1) i i.lt_succ_self⟩

end TopologyByExample.BellamyPower
