/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerFans
public import Mathlib.Order.RelClasses

/-!
# The split order

Compare the Cantor bases before comparing the two sides. A strict
inequality can be detected either on the bases or by a split bit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open OpenProblems.Solutions.TbeOp0149

variable {Y : Set Cantor}

/-- Lexicographic order with the left point first at each split. -/
def Before (p q : Space Y) : Prop :=
  LexLt (base p) (base q) ∨ base p = base q ∧ side p = false ∧ side q = true

theorem before_order : IsStrictTotalOrder (Space Y) Before where
  trichotomous p q hp hq := by
    rcases lexLt_trichotomy (base p) (base q) with he | h | h
    · have hs : side p = side q := by
        cases ep : side p <;> cases eq : side q
        · rfl
        · exact (hp (.inr ⟨he, ep, eq⟩)).elim
        · exact (hq (.inr ⟨he.symm, eq, ep⟩)).elim
        · rfl
      rw [← mk_base_side p, ← mk_base_side q, hs, he]
    · exact (hp (.inl h)).elim
    exact (hq (.inl h)).elim
  irrefl p := by
    rintro (h | ⟨_, h, h'⟩)
    · exact lexLt_irrefl _ h
    exact Bool.false_ne_true (h.symm.trans h')
  trans p q r hp hq := by
    rcases hp with h | ⟨he, _, h⟩ <;> rcases hq with h' | ⟨he', h', _⟩
    · exact .inl (lexLt_trans h h')
    · exact .inl (he' ▸ h)
    · exact .inl (he.symm ▸ h')
    exact (Bool.false_ne_true (h'.symm.trans h)).elim

theorem before_iff {p q : Space Y} :
    Before p q ↔ LexLt (base p) (base q) ∨ ∃ v, coord p v = false ∧ coord q v = true := by
  constructor
  · rintro (h | ⟨he, hp, hq⟩)
    · exact Or.inl h
    have hm : base p ∈ Y := by
      by_contra h
      simp [side, h] at hp
    exact Or.inr ⟨⟨_, hm⟩, (coord_self_eq_side rfl).trans hp, (coord_self_eq_side he).trans hq⟩
  rintro (h | ⟨v, hp, hq⟩)
  · exact Or.inl h
  have hl : ¬LexLt v.val (base p) :=
    fun h ↦ Bool.false_ne_true (hp.symm.trans ((p.property v).1 h))
  have hr : ¬LexLt (base q) v.val :=
    fun h ↦ Bool.false_ne_true (((q.property v).2 h).symm.trans hq)
  rcases lexLt_trichotomy v.val (base p) with he | h | h
  · rcases lexLt_trichotomy (base q) v.val with he' | h' | h'
    · exact Or.inr ⟨(he'.trans he).symm, (coord_self_eq_side he).symm.trans hp,
        (coord_self_eq_side he'.symm).symm.trans hq⟩
    · exact (hr h').elim
    exact Or.inl (he ▸ h')
  · exact (hl h).elim
  rcases lexLt_trichotomy (base q) v.val with he' | h' | h'
  · exact Or.inl (he'.symm ▸ h)
  · exact (hr h').elim
  exact Or.inl (lexLt_trans h h')

end TopologyByExample.SplitPower
