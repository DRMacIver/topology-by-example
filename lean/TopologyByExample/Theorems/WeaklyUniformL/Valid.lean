/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyUniformL.Rules

/-!
# Finite approximations to the rows

Rows record which basic open sets contain a given point. The requirements
on approximations only compare one or two labels at a time. In particular
they persist at limits of increasing sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof

namespace Rules

/-- Incidence sets for the points of the space. -/
abbrev Rows := Stage → Set Label

/-- The local compatibility conditions for a set of labels. -/
structure Valid (u : Rules) (r : Rows) (s : Set Label) : Prop where
  down : ∀ p ∈ s, ∀ k ≤ p.2, (p.1, k) ∈ s
  agree : ∀ p ∈ s, ∀ q ∈ u.test p, (q ∈ s ↔ q ∈ r p.1)
  permitted : ∀ p ∈ s, ∀ q ∈ s, q.1 < p.1 → q ∈ r p.1 ∪ u.allowed p.1

namespace Valid

variable {u : Rules} {r r' : Rows} {s : Set Label} {a : Stage}

theorem empty : u.Valid r ∅ := by
  constructor <;> simp

theorem changeRows (h : u.Valid r s) (he : ∀ p ∈ s, r p.1 = r' p.1) :
    u.Valid r' s := by
  refine ⟨h.down, fun p hp q hq ↦ ?_, fun p hp q hq hlt ↦ ?_⟩
  · rw [← he p hp]
    exact h.agree p hp q hq
  rw [← he p hp]
  exact h.permitted p hp q hq hlt

theorem cut (h : u.Valid r s) (a : Stage) : u.Valid r (s ∩ below a) := by
  refine ⟨fun p hp k hk ↦ ⟨h.down p hp.1 k hk, hp.2⟩, fun p hp q hq ↦ ?_,
    fun p hp q hq ↦ h.permitted p hp.1 q hq.1⟩
  rw [← h.agree p hp.1 q hq]
  exact ⟨fun hx ↦ hx.1, fun hx ↦ ⟨hx, lt_trans (show q.1 < p.1 from hq.1) hp.2⟩⟩

theorem limit {f : ℕ → Set Label} (hm : Monotone f) (h : ∀ n, u.Valid r (f n)) :
    u.Valid r (⋃ n, f n) := by
  constructor
  · intro p hp k hk
    obtain ⟨n, hn⟩ := mem_iUnion.mp hp
    exact mem_iUnion.mpr ⟨n, (h n).down p hn k hk⟩
  · intro p hp q hq
    obtain ⟨n, hn⟩ := mem_iUnion.mp hp
    constructor
    · intro hq'
      obtain ⟨m, hm'⟩ := mem_iUnion.mp hq'
      exact ((h (max n m)).agree p (hm (le_max_left _ _) hn) q hq).mp
        (hm (le_max_right _ _) hm')
    exact fun hx ↦ mem_iUnion.mpr ⟨n, ((h n).agree p hn q hq).mpr hx⟩
  intro p hp q hq hlt
  obtain ⟨n, hn⟩ := mem_iUnion.mp hp
  obtain ⟨m, hm'⟩ := mem_iUnion.mp hq
  exact (h (max n m)).permitted p (hm (le_max_left _ _) hn) q (hm (le_max_right _ _) hm') hlt

/-- Add an initial segment of the top level, provided the positive part
of the largest test has already been included. -/
theorem top (h : u.Valid r s) (hs : s ⊆ below a) (hr : s ⊆ r a)
    {n : ℕ} (ht : u.test (a, n) ∩ r a ⊆ s) :
    u.Valid r (s ∪ {p ∈ level a | p.2 ≤ n}) := by
  constructor
  · rintro p (hp | hp) k hk
    · exact Or.inl (h.down p hp k hk)
    exact Or.inr ⟨hp.1, le_trans hk hp.2⟩
  · rintro p (hp | hp) q hq
    · rw [← h.agree p hp q hq]
      refine ⟨fun hx ↦ hx.elim id fun hy ↦ ?_, Or.inl⟩
      exact False.elim ((lt_trans (show q.1 < p.1 from hq.1) (hs hp)).ne hy.1)
    have he : p.1 = a := hp.1
    have hl : q ∈ u.test (a, n) := by
      rw [← he]
      exact u.directed hp.2 hq
    rw [he]
    refine ⟨fun hx ↦ hx.elim (fun hy ↦ hr hy) fun hy ↦ ?_, fun hx ↦ Or.inl (ht ⟨hl, hx⟩)⟩
    exact False.elim ((show q.1 < a from hl.1).ne hy.1)
  rintro p (hp | hp) q (hq | hq) hlt
  · exact h.permitted p hp q hq hlt
  · exact False.elim ((lt_trans hlt (hs hp)).ne hq.1)
  · rw [show p.1 = a from hp.1]
    exact Or.inl (hr hq)
  exact False.elim (hlt.ne ((show q.1 = a from hq.1).trans (Eq.symm hp.1)))

end Valid

end Rules

end TopologyByExample.WeaklyUniformL
