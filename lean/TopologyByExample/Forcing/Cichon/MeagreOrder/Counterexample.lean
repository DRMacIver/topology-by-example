/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.MeagreOrder.Demand

/-!
# A real witnessing failed inclusion

When f is not dominated by the length demand of the code C,
one can build a real meeting arbitrarily late open sets of C while
avoiding every long block of zeroes prescribed by f.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.BooleanCategory.Order

/-- The growing safe stems for f, meeting open sets from c. -/
def walk (c : Code) (f : ℕ → ℕ) : ℕ → Word
  | 0 => []
  | k + 1 => step c f k (walk c f k)

/-- Read the ith coordinate as soon as its value is guaranteed. -/
def counter (c : Code) (f : ℕ → ℕ) (i : ℕ) : ℕ :=
  (walk c f (i + 1)).getD i 0

variable {c : Code} {f : ℕ → ℕ}

theorem walk_prefix (hc : c.Dense) (f : ℕ → ℕ) {m n : ℕ} (h : m ≤ n) :
    walk c f m <+: walk c f n := by
  induction n, h using Nat.le_induction with
  | base => exact List.prefix_refl _
  | succ n _ ih => exact ih.trans (step_grows hc f n _).1

theorem walk_length (hc : c.Dense) (f : ℕ → ℕ) (n : ℕ) : n ≤ (walk c f n).length := by
  induction n with
  | zero => exact Nat.zero_le _
  | succ n ih => exact ih.trans_lt (step_grows hc f n _).2

theorem walk_safe (hc : c.Dense) (hf : ¬ Dom f (demand c)) (n : ℕ) : Safe f (walk c f n) := by
  induction n with
  | zero => exact fun _ hi => False.elim (Nat.not_lt_zero _ hi)
  | succ n ih => exact ih.step hc hf n

theorem begins_walk (hc : c.Dense) (f : ℕ → ℕ) (n : ℕ) :
    Begins (counter c f) (walk c f n) := by
  intro i hi
  have h : i < (walk c f (i + 1)).length := walk_length hc f (i + 1)
  rw [counter, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h, Option.getD_some]
  rcases le_total (i + 1) n with hn | hn
  · exact (walk_prefix hc f hn).getElem h
  · exact ((walk_prefix hc f hn).getElem hi).symm

theorem counter_in_blocks (hc : c.Dense) (hf : ¬ Dom f (demand c)) :
    (blocks f).Misses (counter c f) :=
  misses_blocks fun i => ⟨walk c f (i + 1), walk_length hc f (i + 1),
    walk_safe hc hf _, begins_walk hc f _⟩

theorem counter_outside (hc : c.Dense) (hf : ¬ Dom f (demand c)) :
    ¬ c.Misses (counter c f) := by
  rintro ⟨k, hk⟩
  let s := walk c f k
  let n := jump c f k s
  refine hk n (jump_spec hf k s).1 ⟨_, (extend_spec hc n s).2, ?_⟩
  exact (begins_walk hc f (k + 1)).of_prefix (List.prefix_append _ _)

end TopologyByExample.Forcing.BooleanCategory.Order
