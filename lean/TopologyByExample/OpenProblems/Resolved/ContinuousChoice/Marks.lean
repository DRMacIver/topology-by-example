/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContinuousChoice.Control

/-!
# Cuts of a monotone advance

Start at each cut closed under earlier bounds and include its finite
iterates. At a mark without an immediate predecessor, the earlier marks
are cofinal. This treats countable and uncountable cofinality together.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ContinuousChoice

open RecentProgress3Part2


namespace Advance

variable {I : Type} [LinearOrder I] {i : I} (t : Advance i)

/-- An endpoint below which the bounds stay strictly below that endpoint. -/
def Cut (d : I) := ∀ j < d, t.f j < d

/-- Mark the cuts and the finite iterations starting at them. -/
def Mark (d : I) := d ≤ i ∧ ∃ c, t.Cut c ∧ ∃ n : ℕ, t.f^[n] c = d

/-- A mark approached from below by nonempty earlier marks having no last
member. -/
def Acc (d : I) := (∃ j, j < d) ∧ ∀ b < d, t.Mark b → ∃ c < d, t.Mark c ∧ b < c

theorem cut_mark {d : I} (hd : d ≤ i) (h : t.Cut d) : t.Mark d :=
  ⟨hd, d, h, 0, rfl⟩

theorem last : t.Mark i := t.cut_mark le_rfl fun j hj => (t.step j hj).2

theorem next {d : I} (h : t.Mark d) (hd : d < i) : t.Mark (t.f d) := by
  obtain ⟨-, c, hc, n, rfl⟩ := h
  exact ⟨(t.step _ hd).2.le, c, hc, n+1, Function.iterate_succ_apply' _ _ _⟩

private theorem separated_aux {c d : I} (hc : t.Cut c) (hd : t.Cut d) (m n : ℕ)
    (h : t.f^[m] c < t.f^[n] d) : t.f (t.f^[m] c) ≤ t.f^[n] d := by
  induction m generalizing n with
  | zero =>
    cases n with
    | zero => exact (hd _ h).le
    | succ n =>
      rw [Function.iterate_succ_apply'] at h ⊢
      exact t.mono (le_of_not_gt fun he => h.asymm (hc _ he))
  | succ m ih =>
    cases n with
    | zero => exact (hd _ h).le
    | succ n =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply'] at h ⊢
      exact t.mono (ih n (lt_of_not_ge fun he => h.not_ge (t.mono he)))

theorem separated {b d : I} (hb : t.Mark b) (hd : t.Mark d) (h : b < d) : t.f b ≤ d := by
  obtain ⟨-, c, hc, m, rfl⟩ := hb
  obtain ⟨-, e, he, n, rfl⟩ := hd
  exact t.separated_aux hc he m n h

theorem acc_last (hi : ∃ j, j < i) : t.Acc i :=
  ⟨hi, fun j hj h => ⟨t.f j, (t.step j hj).2, t.next h hj, (t.step j hj).1⟩⟩

variable [WellFoundedLT I]

theorem cofinal {d : I} (hd : t.Mark d) (ha : t.Acc d) (j : I) (hj : j < d) :
    ∃ k < d, t.Mark k ∧ j < k := by
  by_contra! h
  let U := {b | ∀ k < d, t.Mark k → k ≤ b}
  obtain ⟨u, hu, hm⟩ := wellFounded_lt.has_min U ⟨j, h⟩
  have hju : u ≤ j := le_of_not_gt (hm j h)
  have hud := hju.trans_lt hj
  have cut : t.Cut u := by
    intro b hb
    have hn := show b ∉ U from fun he => hm b he hb
    change ¬ ∀ k < d, t.Mark k → k ≤ b at hn
    push Not at hn
    obtain ⟨k, hk, he, hbk⟩ := hn
    obtain ⟨l, hl, hml, hkl⟩ := ha.2 k hk he
    obtain ⟨v, hv, hmv, hlv⟩ := ha.2 l hl hml
    exact ((t.mono hbk.le).trans (t.separated he hml hkl)).trans_lt
      (hlv.trans_le (hu v hv hmv))
  obtain ⟨v, hv, he, huv⟩ := ha.2 u hud (t.cut_mark (hud.le.trans hd.1) cut)
  exact huv.not_ge (hu v hv he)

theorem cut_of_acc {d : I} (hd : t.Mark d) (ha : t.Acc d) : t.Cut d := by
  intro j hj
  obtain ⟨k, hk, he, hjk⟩ := t.cofinal hd ha j hj
  obtain ⟨v, hv, he', hkv⟩ := ha.2 _ hk he
  exact ((t.mono hjk.le).trans (t.separated he he' hkv)).trans_lt hv

/-- Assign the first mark at or above a given rank, using the endpoint as a
default outside the part of interest. -/
theorem labels : ∃ l : I → I, ∀ b ≤ i,
    t.Mark (l b) ∧ b ≤ l b ∧ ∀ d, t.Mark d → b ≤ d → l b ≤ d := by
  have h (b : I) : ∃ c, b ≤ i →
      t.Mark c ∧ b ≤ c ∧ ∀ d, t.Mark d → b ≤ d → c ≤ d := by
    by_cases hb : b ≤ i
    · obtain ⟨c, hc, hm⟩ := wellFounded_lt.has_min {d | t.Mark d ∧ b ≤ d} ⟨i, t.last, hb⟩
      exact ⟨c, fun _ => ⟨hc.1, hc.2, fun d hd he => le_of_not_gt (hm d ⟨hd, he⟩)⟩⟩
    exact ⟨i, fun he => (hb he).elim⟩
  exact Classical.skolem.mp h

end Advance

end TopologyByExample.OpenProblems.Resolved.ContinuousChoice
