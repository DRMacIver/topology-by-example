/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Read
public import TopologyByExample.Forcing.Cichon.Category.Search
public import TopologyByExample.Forcing.Cichon.Category.Words
import Mathlib.Logic.Function.Iterate

/-!
# A common sequence of cutoffs

An agreement predictor f gives increasing cutoffs h above f. To obtain
arbitrarily late intervals large enough for a monotone demand F, request
agreement with F iterated n times starting at n. If every interval after
N were too short then h(N+n) would be bounded by this request for all
sufficiently large n.

This is the growth argument used in the reduction of §522S(b)(iii) of
D. H. Fremlin, *Measure Theory* 5.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory

open Point

/-- Index budget for a Baire stem at stage n. -/
def capacity (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => pack ([] : Word) + f 0 + 1
  | n + 1 => capacity f n + f (n + 1) + 1

theorem capacity_mono (f : ℕ → ℕ) : StrictMono (capacity f) :=
  strictMono_nat_of_lt_succ fun n => by rw [capacity]; omega

theorem lt_capacity (f : ℕ → ℕ) (n : ℕ) : f n < capacity f n := by
  cases n <;> rw [capacity] <;> omega

/-- The agreement challenge encoding a monotone growth demand. -/
def growth (F : ℕ → ℕ) (n : ℕ) : ℕ := F^[n] n

theorem room {f F : ℕ → ℕ} (hF : Monotone F) (h : Agrees f (growth F)) :
    ∀ N, ∃ k ≥ N, F (capacity f k) ≤ capacity f (k + 1) := by
  intro N
  by_contra! hn
  obtain ⟨n, hcap, he⟩ := h (capacity f N)
  have hbound (m : ℕ) : capacity f (N + m) ≤ F^[m] n := by
    induction m with
    | zero => exact hcap
    | succ m ih =>
      rw [← Nat.add_assoc, Function.iterate_succ_apply']
      exact (hn _ (Nat.le_add_right _ _)).le.trans (hF ih)
  have hl : capacity f n ≤ growth F n :=
    ((capacity_mono f).monotone (Nat.le_add_left n N)).trans (hbound n)
  exact (lt_capacity f n).not_ge (hl.trans_eq he.symm)

variable {B : Type u} [CompleteBooleanAlgebra B] {f : Point B → ℕ → ℕ}

theorem readable_capacity (hf : ∀ i, Readable (fun w => f w i)) (n : ℕ) :
    Readable (fun w => capacity (f w) n) := by
  induction n with
  | zero =>
    simp only [capacity]
    exact (hf 0).map fun i => pack ([] : Word) + i + 1
  | succ n ih =>
    simp only [capacity]
    exact ih.map₂ (hf (n + 1)) fun a b => a + b + 1

theorem readable_growth (hf : ∀ i, Readable (fun w => f w i)) (n : ℕ) :
    Readable (fun w => growth (f w) n) := by
  suffices ∀ m : ℕ, Readable (fun w => (f w)^[m] n) from this n
  intro m
  induction m with
  | zero => exact Readable.const _
  | succ m ih =>
    simp only [Function.iterate_succ_apply']
    exact ih.bind (fun i w => f w i) hf

end TopologyByExample.Forcing.BooleanCategory
