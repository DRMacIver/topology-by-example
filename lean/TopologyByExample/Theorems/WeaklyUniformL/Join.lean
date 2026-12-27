/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyUniformL.Valid

/-!
# Joining compatible finite sets

A common row certifies all comparisons below a cut. At higher levels
it suffices to avoid finitely many exceptions in the sparse set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof

namespace Rules

variable {u : Rules} {r : Rows} {s t R : Set Label} {a : Stage}

/-- Labels from the sparse set that can interfere with a label at
or above the cut. -/
def conflict (u : Rules) (a : Stage) (p : Label) : Set Label :=
  u.test p ∪ ((u.guide a).extra \ u.allowed p.1)

theorem conflict_finite (u : Rules) (a : Stage) (p : Label) (h : a ≤ p.1) :
    (u.conflict a p).Finite :=
  (u.test_finite p).union (u.enough p.1 a h)

theorem Valid.join (hs : u.Valid r s) (ht : u.Valid r t) (hR : u.Valid r R)
    (hsub : s ∩ below a ⊆ R) (hinc : t ⊆ R) (hlo : t ⊆ below a)
    (hnew : t \ s ⊆ (u.guide a).extra)
    (hfree : ∀ p ∈ s, a ≤ p.1 → ∀ q ∈ t \ s, q ∉ u.conflict a p) :
    u.Valid r (s ∪ t) := by
  have incl : (s ∪ t) ∩ below a ⊆ R := by
    rintro p ⟨hp | hp, hl⟩
    · exact hsub ⟨hp, hl⟩
    exact hinc hp
  constructor
  · rintro p (hp | hp) k hk
    · exact Or.inl (hs.down p hp k hk)
    exact Or.inr (ht.down p hp k hk)
  · intro p hp q hq
    constructor
    · intro hx
      rcases lt_or_ge p.1 a with hl | hl
      · exact (hR.agree p (incl ⟨hp, hl⟩) q hq).mp
          (incl ⟨hx, lt_trans (show q.1 < p.1 from hq.1) hl⟩)
      have hy := hp.resolve_right fun hy ↦ hl.not_gt (hlo hy)
      apply (hs.agree p hy q hq).mp
      by_contra hn
      exact hfree p hy hl q ⟨hx.resolve_left hn, hn⟩ (Or.inl hq)
    intro hmem
    exact hp.elim (fun h ↦ Or.inl ((hs.agree p h q hq).mpr hmem))
      fun h ↦ Or.inr ((ht.agree p h q hq).mpr hmem)
  intro p hp q hq hlt
  rcases lt_or_ge p.1 a with hl | hl
  · exact hR.permitted p (incl ⟨hp, hl⟩) q (incl ⟨hq, lt_trans hlt hl⟩) hlt
  have hy := hp.resolve_right fun hy ↦ hl.not_gt (hlo hy)
  by_cases h : q ∈ s
  · exact hs.permitted p hy q h hlt
  have hn : q ∈ t \ s := ⟨hq.resolve_left h, h⟩
  exact Or.inr (by
    by_contra he
    exact hfree p hy hl q hn (Or.inr ⟨hnew hn, he⟩))

end Rules

end TopologyByExample.WeaklyUniformL
