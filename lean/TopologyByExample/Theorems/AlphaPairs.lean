/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Defs.Filter
public import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic.Choose
import Mathlib.Tactic.TypeStar

/-!
# Paired diagonals of a matrix

List an infinite subset of the natural numbers in increasing order, and
group consecutive entries two at a time. These pairs select a sequence
from a matrix. Convergence of all such sequences on an infinite set is
exactly convergence of the upper triangle there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

/-- Pack arbitrarily far out pairs in M into the consecutive pairs
of one increasing enumeration. The auxiliary index also increases. -/
theorem pack_pairs {M : Set ℕ} {Q : ℕ → ℕ → ℕ → Prop}
    (h : ∀ n, ∃ i ∈ M, ∃ j ∈ M, n ≤ i ∧ i < j ∧ Q n i j) :
    ∃ t : ℕ → ℕ, StrictMono t ∧ range t ⊆ M ∧ ∃ r : ℕ → ℕ, StrictMono r ∧
      ∀ n, Q (r n) (t (2 * n)) (t (2 * n + 1)) := by
  choose i hi j hj hle hlt hQ using h
  let r : ℕ → ℕ := Nat.rec 0 fun _ m ↦ j m + 1
  have hr : StrictMono r :=
    strictMono_nat_of_lt_succ fun n ↦ ((hle (r n)).trans_lt (hlt _)).trans (Nat.lt_succ_self _)
  let t (m : ℕ) := if m % 2 = 0 then i (r (m / 2)) else j (r (m / 2))
  have he (n : ℕ) : t (2 * n) = i (r n) := by
    rw [show t (2 * n) = i (r (2 * n / 2)) from ite_eq_left (by omega)]
    rw [show 2 * n / 2 = n by omega]
  have ho (n : ℕ) : t (2 * n + 1) = j (r n) := by
    rw [show t (2 * n + 1) = j (r ((2 * n + 1) / 2)) from ite_eq_right (by omega)]
    rw [show (2 * n + 1) / 2 = n by omega]
  refine ⟨t, strictMono_nat_of_lt_succ ?_, ?_, r, hr, fun n ↦ ?_⟩
  · intro m
    obtain ⟨n, rfl | rfl⟩ := Nat.even_or_odd' m
    · rw [he, ho]
      exact hlt _
    rw [ho, show 2 * n + 1 + 1 = 2 * (n + 1) by omega, he]
    exact Nat.lt_of_succ_le (hle (r (n + 1)))
  · rintro _ ⟨m, rfl⟩
    obtain ⟨n, rfl | rfl⟩ := Nat.even_or_odd' m
    · rw [he]
      exact hi _
    rw [ho]
    exact hj _
  rw [he, ho]
  exact hQ _

variable {X : Type*}

/-- The sequence indexed by successive disjoint pairs. -/
def paired (s : ℕ → ℕ → X) (t : ℕ → ℕ) (n : ℕ) := s (t (2 * n)) (t (2 * n + 1))

variable [TopologicalSpace X] {x : X} {s : ℕ → ℕ → X} {M : Set ℕ}

/-- The upper triangle converges when the smaller of the two indices
is required to be sufficiently large. -/
def Triangle (x : X) (s : ℕ → ℕ → X) (M : Set ℕ) : Prop :=
  ∀ U ∈ 𝓝 x, ∃ k : ℕ, ∀ i ∈ M, ∀ j ∈ M, k < i → i < j → s i j ∈ U

/-- Failure of the triangular limit yields a paired diagonal
entirely outside a fixed neighbourhood. -/
theorem bad_pairs (hn : ¬ Triangle x s M) :
    ∃ t : ℕ → ℕ, StrictMono t ∧ range t ⊆ M ∧ ¬ Tendsto (paired s t) atTop (𝓝 x) := by
  unfold Triangle at hn
  push Not at hn
  obtain ⟨U, hu, h⟩ := hn
  obtain ⟨t, ht, hm, r, -, he⟩ := pack_pairs (M := M) (Q := fun _ i j ↦ s i j ∉ U) (by
    intro n
    obtain ⟨i, hi, j, hj, hl, hij, h⟩ := h n
    exact ⟨i, hi, j, hj, hl.le, hij, h⟩)
  refine ⟨t, ht, hm, fun h ↦ ?_⟩
  obtain ⟨n, hn⟩ := (h.eventually hu).exists
  exact he n hn

/-- The triangular limit is equivalent to testing every paired diagonal. -/
theorem triangle_iff_paired :
    Triangle x s M ↔ ∀ t : ℕ → ℕ, StrictMono t → range t ⊆ M →
      Tendsto (paired s t) atTop (𝓝 x) := by
  constructor
  · intro h t ht hm
    refine tendsto_def.mpr fun U hu ↦ ?_
    obtain ⟨k, hk⟩ := h U hu
    filter_upwards [eventually_gt_atTop k] with n hn
    exact hk _ (hm (mem_range_self _)) _ (hm (mem_range_self _))
      ((show k < 2 * n by omega).trans_le (ht.id_le _)) (ht (Nat.lt_succ_self _))
  intro h
  by_contra hn
  obtain ⟨t, ht, hm, hb⟩ := bad_pairs hn
  exact hb (h t ht hm)

end TopologyByExample.Alpha
