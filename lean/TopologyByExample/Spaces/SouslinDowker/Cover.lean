/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SouslinDowker.Targets

/-!
# Finite covers for the blocks

Cover each required vertical segment by finitely many earlier basic sets. A set
at the top covers a final interval, so induction on the height of the top suffices.
A horizontal requirement needs at most one more set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.SouslinDowker

namespace Point

variable {T : Tree} {f : Blocks T} {p q : Point T}

/-- Points preceding the present stage. -/
def prior (p : Point T) := {q : Point T | q.Before p}

private theorem cover_segment (h : Built f (prior p)) (u : Set (Point T)) (a d : OmegaOne)
    (hd : d < p.ht)
    (hu : ∀ q ∈ segment p a d, ∃ k, tail q (f q) k ⊆ u) :
    ∃ v, Piece f p v ∧ segment p a d ⊆ v ∧ v ⊆ u := by
  induction d using (wellFounded_lt (α := OmegaOne)).induction with
  | h d ih =>
    by_cases had : a < d
    · obtain ⟨y, hy, hyp⟩ := T.initial p.node d hd.le
      let q : Point T := ⟨y, p.rank⟩
      have hq : q ∈ segment p a d := ⟨rfl, hyp, had.trans_eq hy.symm, hy.le⟩
      have hqp : q.Before p := Or.inl (hy.trans_lt hd)
      obtain ⟨k, hk⟩ := hu q hq
      obtain ⟨e, he, hev⟩ := (h.valid q hqp).vertical k a hq.2.2.1
      have hed : e < d := he.trans_eq hy
      have hsub : segment p a e ⊆ segment p a d := fun _ hx ↦
        ⟨hx.1, hx.2.1, hx.2.2.1, hx.2.2.2.trans hed.le⟩
      obtain ⟨v, hv, hvc, hvu⟩ := ih e hed (hed.trans hd) (fun r hr ↦ hu r (hsub hr))
      refine ⟨v ∪ tail q (f q) k, .union hv (.single hqp _), ?_, union_subset hvu hk⟩
      intro r hr
      rcases le_or_gt r.ht e with hre | hre
      · exact Or.inl (hvc ⟨hr.1, hr.2.1, hr.2.2.1, hre⟩)
      · have hpre : T.Prefix r.node q.node :=
          T.compare hr.2.1 hyp (hr.2.2.2.trans hy.ge)
        have heq : r = ⟨r.node, p.rank⟩ := Point.ext rfl hr.1
        exact Or.inr (heq.symm ▸ hev _ hpre hre)
    · exact ⟨∅, .empty, fun _ hx ↦ (had (hx.2.2.1.trans_le hx.2.2.2)).elim, empty_subset _⟩

private theorem cover_target (h : Built f (prior p)) (P : Plan p) (i : ℕ)
    (u : Set (Point T)) (hu : ∀ q ∈ P.target i, ∃ k, tail q (f q) k ⊆ u) :
    ∃ v, Piece f p v ∧ P.target i ⊆ v ∧ v ⊆ u := by
  obtain ⟨v, hv, hvc, hvu⟩ := cover_segment h u (P.a i) _ (P.bound (i + 1))
    (fun q hq ↦ hu q (Or.inl hq))
  by_cases he : ∃ q : Point T, q.node = P.side i ∧ q.rank + 1 = p.rank
  · obtain ⟨q, hq⟩ := he
    have ht : q ∈ P.target i := Or.inr hq
    obtain ⟨k, hk⟩ := hu q ht
    refine ⟨v ∪ tail q (f q) k, .union hv (.single (P.earlier ht).1 k), ?_,
      union_subset hvu hk⟩
    rintro r (hr | ⟨hn, hr⟩)
    · exact Or.inl (hvc hr)
    have heq : r = q := Point.ext (hn.trans hq.1.symm) (Nat.succ.inj (hr.trans hq.2.symm))
    subst r
    exact Or.inr (mem_tail _ _ _)
  · refine ⟨v, hv, ?_, hvu⟩
    rintro r (hr | hr)
    · exact hvc hr
    · exact (he ⟨r, hr⟩).elim

private theorem avoid_finite (h : Built f (prior p)) (hq : q.Before p)
    (F : Finset (Point T)) (hF : ∀ r ∈ F, r.Before p ∧ q ∉ tail r (f r) 0) :
    ∃ n, ∀ r ∈ F, Disjoint (tail q (f q) n) (tail r (f r) 0) := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | @insert r F _ ih =>
    obtain ⟨hr, hF⟩ := (Finset.forall_mem_insert _ _ _).mp hF
    obtain ⟨n, hn⟩ := ih hF
    obtain ⟨m, hm⟩ := h.avoid hq hr.1 hr.2
    exact ⟨max n m, (Finset.forall_mem_insert _ _ _).mpr
      ⟨hm.mono_left (tail_mono _ _ (le_max_right _ _)), fun t ht ↦
        (hn t ht).mono_left (tail_mono _ _ (le_max_left _ _))⟩⟩

/-- The region permitted for a block, given a finite family of earlier centres to avoid. -/
def Plan.region (P : Plan p) (f : Blocks T) (i : ℕ) (F : Finset (Point T)) : Set (Point T) :=
  {q | (q.Before p ∧ q.rank ≤ p.rank) ∧ q ∈ cone (P.root i) ∧
    ∀ r ∈ F, q ∉ tail r (f r) 0}

/-- A block meeting all the requirements and avoiding the specified earlier sets. -/
theorem Plan.cover (P : Plan p) (h : Built f (prior p)) (i : ℕ) (F : Finset (Point T))
    (hF : ∀ r ∈ F, r.Before p ∧ Disjoint (P.target i) (tail r (f r) 0)) :
    ∃ v, Piece f p v ∧ P.target i ⊆ v ∧ v ⊆ P.region f i F := by
  refine cover_target h P i _ (fun q hq ↦ ?_)
  obtain ⟨hb, hr⟩ := P.earlier hq
  obtain ⟨n, hn⟩ := (h.valid q hb).narrow _ (P.inside hq)
  obtain ⟨m, hm⟩ := avoid_finite h hb F (fun r hrf ↦ ⟨(hF r hrf).1,
    disjoint_left.mp (hF r hrf).2 hq⟩)
  refine ⟨max n m, fun t ht ↦ ?_⟩
  obtain ⟨he, hle⟩ := (h.valid _ hb).bounds ht
  refine ⟨⟨he.elim (fun e ↦ e.symm ▸ hb) (fun h' ↦ h'.trans hb), hle.trans hr⟩,
    hn (tail_mono _ _ (le_max_left _ _) ht), ?_⟩
  exact fun r hrf ↦ disjoint_left.mp (hm r hrf) (tail_mono _ _ (le_max_right _ _) ht)

end Point

end TopologyByExample.SouslinDowker
