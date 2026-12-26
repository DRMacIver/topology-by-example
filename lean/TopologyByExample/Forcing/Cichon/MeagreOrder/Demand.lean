/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.MeagreOrder.Blocks
public import TopologyByExample.Forcing.Cichon.MeagreOrder.Domination

/-!
# Length demands of a meagre code

For a fixed n we extend the first n+1 words into the nth dense open set,
after padding them with n ones. Whenever f(n) exceeds all of these lengths,
the chosen extension followed by one more 1 preserves safety.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.BooleanCategory.Order

open Point

/-- An extension of a padded stem into the nth open set. -/
def extend (c : Code) (n i : ℕ) : Word :=
  select fun t => (unpack Word i ++ List.replicate n 1) <+: t ∧ c n t

/-- A bound on the lengths of a finite list of possible extensions. -/
def demand (c : Code) (n : ℕ) : ℕ :=
  (Finset.range (n + 1)).sup fun i => (extend c n i).length

/-- Pick a sufficiently late usable open set whenever possible. -/
def jump (c : Code) (f : ℕ → ℕ) (k : ℕ) (s : Word) : ℕ :=
  first fun n => k ≤ n ∧ pack s ≤ n ∧ demand c n < f n

/-- Extend the stem into the chosen open set and add a final 1. -/
def step (c : Code) (f : ℕ → ℕ) (k : ℕ) (s : Word) : Word :=
  extend c (jump c f k s) (pack s) ++ [1]

variable {c : Code} {f : ℕ → ℕ}

theorem extend_spec (hc : c.Dense) (n : ℕ) (s : Word) :
    (s ++ List.replicate n 1) <+: extend c n (pack s) ∧ c n (extend c n (pack s)) := by
  have h := select_spec (hc n (unpack Word (pack s) ++ List.replicate n 1))
  change (unpack Word (pack s) ++ List.replicate n 1) <+: extend c n (pack s) ∧
    c n (extend c n (pack s)) at h
  rw [unpack_pack] at h
  exact h

theorem jump_spec (hf : ¬ Dom f (demand c)) (k : ℕ) (s : Word) :
    k ≤ jump c f k s ∧ pack s ≤ jump c f k s ∧
      demand c (jump c f k s) < f (jump c f k s) := by
  unfold Dom at hf
  push Not at hf
  obtain ⟨n, hn, h⟩ := hf (max k (pack s))
  exact first_spec (p := fun n => k ≤ n ∧ pack s ≤ n ∧ demand c n < f n)
    ⟨n, (max_le_iff.mp hn).1, (max_le_iff.mp hn).2, h⟩

theorem step_grows (hc : c.Dense) (f : ℕ → ℕ) (k : ℕ) (s : Word) :
    s <+: step c f k s ∧ s.length < (step c f k s).length := by
  have hp : s <+: extend c (jump c f k s) (pack s) :=
    (List.prefix_append _ _).trans (extend_spec hc _ s).1
  refine ⟨hp.trans (List.prefix_append _ _), ?_⟩
  simpa only [step, List.length_append, List.length_cons, List.length_nil] using
    Nat.lt_succ_of_le hp.length_le

theorem Safe.step (hc : c.Dense) (hf : ¬ Dom f (demand c)) {s : Word} (hs : Safe f s)
    (k : ℕ) : Safe f (step c f k s) := by
  let n := jump c f k s
  obtain ⟨_, hp, hd⟩ := jump_spec hf k s
  refine (hs.pad n).finish (extend_spec hc n s).1 ?_
  have h : (extend c n (pack s)).length ≤ demand c n :=
    Finset.le_sup (f := fun i => (extend c n i).length)
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hp))
  exact ((h.trans_lt hd).trans (lt_capacity f n)).trans_le
    ((capacity_mono f).monotone (by rw [List.length_append, List.length_replicate]; omega))

end TopologyByExample.Forcing.BooleanCategory.Order
