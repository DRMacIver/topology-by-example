/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Braid
public import TopologyByExample.Theorems.TriangleGroups.Termination

/-!
# The unique terminal position of the triangle game

A terminal position is exactly one in the closed chamber. Well-founded
induction and the local braid give a common terminal position for any
two plays from the same starting point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Relation

namespace TopologyByExample.TriangleGroups

namespace Signature

variable (t : Signature)

/-- The closed chamber in the upper sheet. -/
@[expose] def chamber : Set Coord := {x | x ∈ t.sheet ∧ ∀ i, 0 ≤ x i}

/-- Finite legal play ending in the chamber. -/
@[expose] def Finishes (x y : t.Game) : Prop := ReflTransGen t.Step x y ∧ y.1 ∈ t.chamber

/-- Having a common terminal position, including the word label. -/
@[expose] def Agrees (x y : t.Game) : Prop := ∃ a, t.Finishes x a ∧ t.Finishes y a

variable {t} {x y z a b : t.Game}

theorem finish (h : x.1 ∈ t.sheet) : ∃ a, t.Finishes x a := by
  induction x using t.wellFounded.induction with
  | h x ih =>
    by_cases hx : ∀ i, 0 ≤ x.1 i
    · exact ⟨x, .refl, h, hx⟩
    push Not at hx
    obtain ⟨i, hi⟩ := hx
    have hs := start_step (x := x) h hi
    obtain ⟨a, ha, he⟩ := ih _ hs hs.mem
    exact ⟨a, ha.head hs, he⟩

theorem Finishes.of_mem (h : t.Finishes x a) (hx : x.1 ∈ t.chamber) : x = a := by
  rcases h.1.cases_head with he | ⟨_, ⟨_, i, hi, _⟩, _⟩
  · exact he
  exact (hi.not_ge (hx.2 i)).elim

theorem Finishes.unique (ha : t.Finishes x a) (hb : t.Finishes x b) : a = b := by
  induction x using t.wellFounded.induction generalizing a b with
  | h x ih =>
    rcases ha.1.cases_head with rfl | ⟨y, hy, hya⟩
    · exact hb.of_mem ha.2
    rcases hb.1.cases_head with rfl | ⟨z, hz, hzb⟩
    · exact (ha.of_mem hb.2).symm
    obtain ⟨w, h₁, h₂⟩ := diamond hy hz
    obtain ⟨c, hc, ht⟩ := finish (reaches_mem hy.mem h₁)
    exact (ih y hy ⟨hya, ha.2⟩ ⟨h₁.trans hc, ht⟩).trans
      (ih z hz ⟨h₂.trans hc, ht⟩ ⟨hzb, hb.2⟩)

theorem Agrees.symm (h : t.Agrees x y) : t.Agrees y x := by
  obtain ⟨a, hx, hy⟩ := h
  exact ⟨a, hy, hx⟩

theorem Agrees.trans (h : t.Agrees x y) (k : t.Agrees y z) : t.Agrees x z := by
  obtain ⟨a, hx, hy⟩ := h
  obtain ⟨b, hb, hz⟩ := k
  rw [hy.unique hb] at hx
  exact ⟨b, hx, hz⟩

theorem Step.agrees (h : t.Step x y) : t.Agrees x y := by
  obtain ⟨a, ha, he⟩ := finish h.mem
  exact ⟨a, ⟨ha.head h, he⟩, ha, he⟩

theorem push_agrees (hx : x.1 ∈ t.sheet) {i} (h : x.1 i ≠ 0) :
    t.Agrees x (t.push (t.s i) x) := by
  rcases h.lt_or_gt with hn | hp
  · exact (start_step hx hn).agrees
  have hy : (t.push (t.s i) x).1 ∈ t.sheet := t.act_mem _ hx
  have hn : (t.push (t.s i) x).1 i < 0 := by simp [hp]
  have he := (start_step hy hn).agrees.symm
  rwa [← push_mul, self, push_one] at he

theorem ends_at (h : ReflTransGen t.Step x y) : ∃ w, y = t.push w x := by
  induction h with
  | refl => exact ⟨1, (t.push_one _).symm⟩
  | tail _ hs ih =>
    obtain ⟨w, rfl⟩ := ih
    obtain ⟨_, i, _, rfl⟩ := hs
    exact ⟨_, (t.push_mul (t.s i) w x).symm⟩

/-- Some translate of each point belongs to the chamber. -/
theorem covers {p} (h : p ∈ t.sheet) : ∃ w, t.act w p ∈ t.chamber := by
  obtain ⟨y, hy, he⟩ := finish (x := (p, 1)) h
  obtain ⟨w, rfl⟩ := ends_at hy
  exact ⟨w, he⟩

end Signature

end TopologyByExample.TriangleGroups
