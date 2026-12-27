/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Tree
public import Mathlib.Data.Set.Card

/-!
# Length bounds below the ceiling

The positions with only finitely many places remaining form a countable final segment
of the allowed lengths. A length below every one of them still has infinitely much room.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

/-- A common interpolant for two separated sets in a linear order. -/
def Fills {X : Type u} [LinearOrder X] (L U : Set X) : Prop :=
  ∃ x, (∀ l ∈ L, l ≤ x) ∧ ∀ b ∈ U, x ≤ b

/-- Interpolation for two sets of size strictly less than κ. -/
def Below (X : Type u) [LinearOrder X] (κ : Cardinal.{u}) : Prop :=
  ∀ L U : Set X, #L < κ → #U < κ → (∀ l ∈ L, ∀ b ∈ U, l ≤ b) → Fills L U

namespace Tree

variable {B X : Type u} [LinearOrder B] [BoundedOrder B] [LinearOrder X]
  (T : Tree B X)

/-- Positions at finite distance from the length ceiling. -/
def terminal : Set B := {b | b ≤ T.d ∧ (Icc b T.d).Finite}

/-- There is space for arbitrarily many further letters. -/
def Room (w : Word B X) : Prop := (Icc w.len T.d).Infinite

theorem terminal_small : #T.terminal ≤ ℵ₀ := by
  have h : StrictAnti (fun b : T.terminal ↦ (Icc b.val T.d).ncard) := by
    intro a b hab
    apply ncard_lt_ncard _ a.property.2
    refine ⟨Icc_subset_Icc (show a.val < b.val from hab).le le_rfl, ?_⟩
    exact fun e ↦ (show a.val < b.val from hab).not_ge (e ⟨le_rfl, a.property.1⟩).1
  exact mk_le_aleph0_iff.2 ((_root_.countable_iff_exists_injective _).2 ⟨_, h.injective⟩)

variable {T} {w z : Word B X}

theorem root_room (T : Tree B X) (h : w.len = ⊥) : T.Room w := by
  simpa [Room, h] using T.infinite

theorem Room.before (h : T.Room w) {b} (hb : b ∈ T.terminal) : w.len ≤ b := by
  by_contra! he
  exact h (hb.2.subset (Icc_subset_Icc he.le le_rfl))

theorem Room.lt (h : T.Room w) : w.len < T.d := by
  by_contra! he
  apply h
  exact (finite_singleton T.d).subset fun _ hx ↦ mem_singleton_iff.2 (hx.2.antisymm (he.trans hx.1))

theorem Room.step (h : T.Room w) (hs : ∀ b > w.len, z.len ≤ b) : T.Room z := by
  intro hz
  apply h
  refine (hz.insert w.len).subset fun b hb ↦ ?_
  rcases hb.1.eq_or_lt with rfl | hlt
  · exact mem_insert _ _
  exact mem_insert_of_mem _ ⟨hs b hlt, hb.2⟩

theorem room_of_before (hw : w.len ≤ T.d) (h : ∀ b ∈ T.terminal, w.len ≤ b) : T.Room w := by
  intro hf
  have hn : ⊥ < w.len := by
    by_contra! he
    exact T.root_room (bot_unique he) hf
  obtain ⟨a, ha, hg⟩ := T.pred w.len hn
  refine ha.not_ge (h a ⟨ha.le.trans hw, (hf.insert a).subset ?_⟩)
  intro b hb
  rcases lt_or_ge b w.len with hl | hl
  · exact mem_insert_iff.2 (Or.inl ((hg b hl).antisymm hb.1))
  exact mem_insert_of_mem _ ⟨hl, hb.2⟩

end Tree

end TopologyByExample.CofinalitySpectrum
