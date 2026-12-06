/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.2: Lusin sets are K-Lusin sets

The item states that every Lusin set in the Baire space is a K-Lusin set. Both notions are glossary
predicates on subsets of `ℕ → ℕ`: `IsLusinSet` (uncountable, and meeting every meagre set in a countable
set) and `IsKLusinSet` (uncountable, and meeting every compact set in a countable set). The statement is
a single implication between them.

The argument has two steps. First, every compact subset of the Baire space is meagre: a compact set is
closed, and it has empty interior, because a basic open set contains a sequence of points with no
convergent subsequence. A closed set with empty interior is nowhere dense, hence meagre. Second, the
defining property of Lusin sets applies to each compact set, which is meagre by the first step. The
uncountability clause carries over unchanged.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- A compact subset of the Baire space has empty interior. If it contained a nonempty open set, it would
contain a basic open set `O_s` around some point; the points that agree with that point up to the length of
`s` and then take an arbitrary value `n` at the next coordinate form a sequence in `O_s` with no convergent
subsequence. -/
private lemma interior_eq_empty_of_isBaireCompact {K : Set (ℕ → ℕ)} (hK : IsBaireCompact K) :
    interior K = ∅ := by
  by_contra hne
  obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.1 hne
  obtain ⟨s, hxs, hsub⟩ := exists_baireCylinder_subset isOpen_interior hx
  have hKc : IsCompact K := isCompact_of_isBaireCompact hK
  set N := s.length with hN
  -- the sequence: agree with `x` below `N`, and take the value `n` at coordinate `N`
  let g : ℕ → ℕ → ℕ := fun n i => if i < N then x i else if i = N then n else 0
  have hgK : ∀ n, g n ∈ K := by
    intro n
    apply interior_subset
    apply hsub
    intro i hi
    have hi' : i < N := by simpa [hN] using hi
    simp only [g, hi', ↓reduceIte]
    exact hxs i hi
  obtain ⟨a, -, φ, hφ, hT⟩ := hKc.tendsto_subseq hgK
  have hcoord : Filter.Tendsto (fun k => φ k) Filter.atTop (nhds (a N)) := by
    have h := (continuous_apply N).continuousAt.tendsto.comp hT
    refine h.congr fun k => ?_
    simp [g]
  have hev : ∀ᶠ k in Filter.atTop, φ k ∈ ({a N} : Set ℕ) :=
    hcoord.eventually ((isOpen_discrete _).mem_nhds (mem_singleton _))
  obtain ⟨k0, hk0⟩ := Filter.eventually_atTop.1 hev
  have h1 : φ k0 = a N := hk0 k0 le_rfl
  have h2 : φ (k0 + 1) = a N := hk0 (k0 + 1) (Nat.le_succ k0)
  exact absurd (h1.trans h2.symm) (hφ (Nat.lt_succ_self k0)).ne

/-- Every compact subset of the Baire space is meagre: it is closed with empty interior, hence nowhere
dense. -/
private lemma isMeagreSet_of_isBaireCompact {K : Set (ℕ → ℕ)} (hK : IsBaireCompact K) :
    IsMeagreSet K := by
  have hclosed : IsClosed K := (isCompact_of_isBaireCompact hK).isClosed
  have hnd : IsNowhereDense K := (hclosed.isNowhereDense_iff).2 (interior_eq_empty_of_isBaireCompact hK)
  exact (isMeagreSet_iff K).2 hnd.isMeagre

/-- Halbeisen 29.2. For a subset `X` of the Baire space, being Lusin implies being K-Lusin. -/
theorem lusinSet_isKLusinSet {X : Set (ℕ → ℕ)} (hX : IsLusinSet X) : IsKLusinSet X := by
  unfold IsLusinSet at hX
  unfold IsKLusinSet
  obtain ⟨huncount, hmeagre⟩ := hX
  exact ⟨huncount, fun K hK => hmeagre K (isMeagreSet_of_isBaireCompact hK)⟩

end Halbeisen
