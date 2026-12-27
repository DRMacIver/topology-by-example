/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Nth
public import Mathlib.Data.Nat.Pairing
public import TopologyByExample.Forcing.Capture.Signs.Small.Arithmetic
public import TopologyByExample.Forcing.Capture.Signs.Small.Expressions

/-!
# Arithmetic renumbering

The nth entry of a sublist, allowing finite sublists and defaulting
to zero, can be found by counting the earlier entries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

variable {m : Language.{u}} {α β γ δ : Type*} [Codec m α] [Codec m β] [Codec m γ] [Codec m δ]

variable [Numerical m]

/-- Invert the natural pairing function by its graph. -/
theorem Fn.unpair : m.Fn (fun _ _ i ↦ Nat.unpair i) := by
  have h : m.Fn (fun _ _ (p : ℕ × ℕ) ↦ Nat.pair p.1 p.2) := by
    unfold Nat.pair
    apply Fn.ite <;> aform
  refine Arith.of_iff (Arith.eq (h.pull Simple.id.snd) Simple.id.fst.fn) ?_
  rintro _ _ _ _ ⟨i, a, b⟩
  exact ⟨fun h ↦ h ▸ Nat.unpair_pair a b, Nat.pair_eq_of_unpair_eq⟩

open Classical in
theorem nth_eq (P : ℕ → Prop) (n i : ℕ) :
    Nat.nth P n = i ↔ (P i ∧ Nat.count P i = n) ∨
      (¬ ∃ j, P j ∧ Nat.count P j = n) ∧ i = 0 := by
  constructor
  · rintro rfl
    by_cases h : ∀ hu : (Set.ofPred P).Finite, n < hu.toFinset.card
    · exact .inl ⟨Nat.nth_mem _ h, Nat.count_nth h⟩
    push Not at h
    obtain ⟨hu, hn⟩ := h
    refine .inr ⟨?_, Nat.nth_of_card_le hu hn⟩
    rintro ⟨j, hj, e⟩
    obtain ⟨k, hk, rfl⟩ := Nat.exists_lt_card_finite_nth_eq hu hj
    rw [Nat.count_nth_of_lt_card_finite hu hk] at e
    exact (e ▸ hk : n < hu.toFinset.card).not_ge hn
  rintro (⟨h, rfl⟩ | ⟨h, rfl⟩)
  · exact Nat.nth_count h
  by_cases hu : ∀ hu : (Set.ofPred P).Finite, n < hu.toFinset.card
  · exact (h ⟨_, Nat.nth_mem _ hu, Nat.count_nth hu⟩).elim
  push Not at hu
  exact Nat.nth_of_card_le hu.choose hu.choose_spec

open Classical in
theorem Fn.count {P : ZFSet.{u} → Oracle.{u} → α → ℕ → Prop}
    (hp : m.Arith fun t f (p : α × ℕ) ↦ P t f p.1 p.2) :
    m.Fn fun t f (p : α × ℕ) ↦ Nat.count (P t f p.1) p.2 := by
  let A t f (p : α × ℕ) := (Finset.range p.2).filter (P t f p.1)
  have ha : m.Fn A := by
    have h : m.Arith fun t f (p : (α × ℕ) × Finset ℕ) ↦
        ∀ j, j ∈ p.2 ↔ j < p.1.2 ∧ P t f p.1.1 j := by
      apply Arith.all
      apply Arith.iff
      · aform
      exact (Arith.lt Simple.id.snd.fn Simple.id.fst.fst.snd.fn).and
        (hp.pull (Simple.id.fst.fst.fst.pair Simple.id.snd))
    refine h.of_iff fun t _ f _ p ↦ ?_
    simp only [A, Finset.ext_iff, Finset.mem_filter, Finset.mem_range]
    exact forall_congr' fun _ ↦ Iff.comm
  simp_rw [Nat.count_eq_card_filter_range]
  exact ha.card

theorem Fn.nth {P : ZFSet.{u} → Oracle.{u} → α → ℕ → Prop}
    (hp : m.Arith fun t f (p : α × ℕ) ↦ P t f p.1 p.2) :
    m.Fn fun t f (p : α × ℕ) ↦ Nat.nth (P t f p.1) p.2 := by
  classical
  have hc := Fn.count hp
  have hh : m.Arith fun t f (p : (α × ℕ) × ℕ) ↦
      P t f p.1.1 p.2 ∧ Nat.count (P t f p.1.1) p.2 = p.1.2 := by
    have h := Simple.id.fst.fst.pair Simple.id.snd (m := m) (α := (α × ℕ) × ℕ)
    exact (hp.pull h).and (Arith.eq (hc.pull h) Simple.id.fst.snd.fn)
  unfold Fn
  simp_rw [nth_eq]
  apply Arith.or hh
  apply Arith.and _ (Arith.eq Simple.id.snd.fn (Fn.const 0))
  apply Arith.not
  apply Arith.ex
  exact hh.pull (Simple.id.fst.fst.pair Simple.id.snd)

end Language

end TopologyByExample.Forcing.CaptureSmall
