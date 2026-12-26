/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SouslinDowker.Blocks

/-!
# Separation during the construction

The neighbourhood choices on any initial segment give pairwise separation of
centres. They also make every basic set clopen there. A sufficiently small tail of the
basic set misses a neighbourhood of any other point, and the part that remains is
assembled from finitely many earlier sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.SouslinDowker

namespace Point

variable {T : Tree} {p q : Point T} {f : Blocks T}

/-- The initial segments of the construction considered here may include a whole
level or only some of its points. -/
structure Built (f : Blocks T) (s : Set (Point T)) : Prop where
  /-- All earlier points have already been treated. -/
  down : ∀ {p q}, q.Before p → p ∈ s → q ∈ s
  /-- The assigned blocks meet the construction requirements. -/
  valid : ∀ p ∈ s, Admissible f p (f p)

variable {s : Set (Point T)}

private theorem separate_tie (hp : Admissible f p (f p)) (hq : Admissible f q (f q))
    (he : p.ht = q.ht) (hr : p.rank = q.rank) (hne : p ≠ q) :
    ∃ n m, Disjoint (tail p (f p) n) (tail q (f q) m) := by
  by_cases hl : IsSuccLimit p.ht
  · have hn : p.node ≠ q.node := fun h ↦ hne (Point.ext h hr)
    obtain ⟨x, hxp, hlt, hxq⟩ := T.separate hl he hn
    obtain ⟨y, hy, hyq⟩ := T.initial q.node _ (hlt.le.trans he.le)
    obtain ⟨n, hpn⟩ := hp.narrow x ⟨hxp, hlt⟩
    obtain ⟨m, hqm⟩ := hq.narrow y ⟨hyq, hy.trans_lt (hlt.trans_eq he)⟩
    refine ⟨n, m, disjoint_left.mpr fun r hrp hrq ↦ hxq ?_⟩
    exact T.trans (T.compare (hpn hrp).1 (hqm hrq).1 hy.ge) hyq
  · refine ⟨0, 0, ?_⟩
    rw [hp.isolated hl, hq.isolated (he ▸ hl), disjoint_singleton]
    exact hne

/-- Distinct points already have disjoint basic sets at any stage containing them. -/
theorem Built.separate (h : Built f s) (hp : p ∈ s) (hq : q ∈ s) (hne : p ≠ q) :
    ∃ n m, Disjoint (tail p (f p) n) (tail q (f q) m) := by
  by_cases hb : q.Before p
  · obtain ⟨n, hn⟩ := (h.valid p hp).avoid q hb
    exact ⟨n, 0, hn⟩
  by_cases hb' : p.Before q
  · obtain ⟨m, hm⟩ := (h.valid q hq).avoid p hb'
    exact ⟨0, m, hm.symm⟩
  have he : p.ht = q.ht :=
    le_antisymm (le_of_not_gt fun e ↦ hb (.inl e)) (le_of_not_gt fun e ↦ hb' (.inl e))
  have hr : p.rank = q.rank := le_antisymm
    (le_of_not_gt fun e ↦ hb (.inr ⟨he.symm, e⟩)) (le_of_not_gt fun e ↦ hb' (.inr ⟨he, e⟩))
  exact separate_tie (h.valid p hp) (h.valid q hq) he hr hne

/-- One basic neighbourhood is wholly inside the given set or wholly outside it. -/
def Decides (p : Point T) (b : ℕ → Set (Point T)) (u : Set (Point T)) : Prop :=
  (∃ n, tail p b n ⊆ u) ∨ ∃ n, Disjoint (tail p b n) u

private theorem Decides.union {b : ℕ → Set (Point T)} {u v : Set (Point T)}
    (hu : Decides p b u) (hv : Decides p b v) : Decides p b (u ∪ v) := by
  rcases hu with ⟨n, hn⟩ | ⟨n, hn⟩
  · exact .inl ⟨n, hn.trans subset_union_left⟩
  rcases hv with ⟨m, hm⟩ | ⟨m, hm⟩
  · exact .inl ⟨m, hm.trans subset_union_right⟩
  exact .inr ⟨max n m, disjoint_union_right.mpr
    ⟨hn.mono_left (tail_mono _ _ (le_max_left _ _)),
      hm.mono_left (tail_mono _ _ (le_max_right _ _))⟩⟩

/-- Every basic set is clopen with respect to the choices made up to this stage. -/
theorem Built.decides (h : Built f s) (hp : p ∈ s) (hq : q ∈ s) (m : ℕ) :
    Decides p (f p) (tail q (f q) m) := by
  induction q using before_wf.induction generalizing m with
  | h q ih =>
    by_cases he : p = q
    · subst q
      exact .inl ⟨m, Subset.rfl⟩
    obtain ⟨k, l, hkl⟩ := h.separate hp hq he
    have hd (i) : Decides p (f p) (f q i) := by
      have aux : ∀ u, Piece f q u → Decides p (f p) u := by
        intro u hu
        induction hu with
        | empty => exact .inr ⟨0, disjoint_empty _⟩
        | @single r hr j => exact ih r hr (h.down hr hq) j
        | union _ _ ha hb => exact ha.union hb
      exact aux _ ((h.valid _ hq).piece i)
    have aux (n m : ℕ) (hm : l ≤ m + n) : Decides p (f p) (tail q (f q) m) := by
      induction n generalizing m with
      | zero => exact .inr ⟨k, hkl.mono_right (tail_mono _ _ hm)⟩
      | succ n ih =>
        rw [tail_eq]
        exact (hd _).union (ih _ (by omega))
    exact aux l m (Nat.le_add_left _ _)

/-- Each point outside an earlier basic set has a basic neighbourhood avoiding it. -/
theorem Built.avoid (h : Built f s) (hp : p ∈ s) (hq : q ∈ s)
    {m : ℕ} (he : p ∉ tail q (f q) m) : ∃ n, Disjoint (tail p (f p) n) (tail q (f q) m) := by
  rcases h.decides hp hq m with ⟨n, hn⟩ | hn
  · exact (he (hn (mem_tail _ _ _))).elim
  · exact hn

end Point

end TopologyByExample.SouslinDowker
