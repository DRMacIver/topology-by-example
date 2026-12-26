/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SouslinDowker.Separation

/-!
# Points that each block must include

At a limit level choose a cofinal sequence of cut points on the branch. A block must
contain the interval between two consecutive cuts at the same rank. At positive rank
it must also include one point a rank lower, on a neighbouring branch at the same height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.SouslinDowker

namespace Point

variable {T : Tree} {p q : Point T}

/-- A segment on the branch ending at `p`, in its own copy of the tree. -/
def segment (p : Point T) (a d : OmegaOne) : Set (Point T) :=
  {q | q.rank = p.rank ∧ T.Prefix q.node p.node ∧ a < q.ht ∧ q.ht ≤ d}

/-- A cofinal sequence of predecessors, with alternative extensions to the top level. -/
structure Plan (p : Point T) where
  /-- Levels of the cuts. -/
  a : ℕ → OmegaOne
  /-- Successive cuts increase in height. -/
  increasing : StrictMono a
  /-- Each cut is strictly below the top. -/
  bound : ∀ i, a i < p.ht
  /-- The cuts are cofinal. -/
  cofinal : ∀ b < p.ht, ∃ i, b < a i
  /-- The predecessors at the specified levels. -/
  root : ℕ → T.Node
  /-- Heights of these predecessors. -/
  level : ∀ i, T.height (root i) = a i
  /-- The chosen nodes are on the given branch. -/
  branch : ∀ i, T.Prefix (root i) p.node
  /-- Neighbouring nodes at the original height. -/
  side : ℕ → T.Node
  /-- Each neighbouring node has the correct height. -/
  top : ∀ i, T.height (side i) = p.ht
  /-- Each neighbouring node extends the corresponding cut. -/
  common : ∀ i, T.Prefix (root i) (side i)
  /-- Each neighbouring node differs from the original one. -/
  different : ∀ i, side i ≠ p.node

namespace Plan

/-- Plan the construction at any limit level. -/
theorem exists_plan (hl : IsSuccLimit p.ht) : Nonempty (Plan p) := by
  let a : ℕ → OmegaOne := fun n ↦
    Nat.rec ⊥ (fun i x ↦ succ (max x (OmegaOne.enumIio p.ht i))) n
  have he (i) : a (i + 1) = succ (max (a i) (OmegaOne.enumIio p.ht i)) := rfl
  have hmono : StrictMono a := strictMono_nat_of_lt_succ fun i ↦ by
    rw [he]
    exact (le_max_left _ _).trans_lt (lt_succ _)
  have hb (i) : a i < p.ht := by
    induction i with
    | zero => exact hl.bot_lt
    | succ i ih =>
      rw [he]
      exact hl.succ_lt (max_lt ih (OmegaOne.enumIio_lt hl.nonempty_Iio _))
  have hcof (b) (h : b < p.ht) : ∃ i, b < a i := by
    obtain ⟨i, rfl⟩ := OmegaOne.exists_enumIio_eq h
    refine ⟨i + 1, ?_⟩
    rw [he]
    exact (le_max_right _ _).trans_lt (lt_succ _)
  choose root hr hp using fun i ↦ T.initial p.node (a i) (hb i).le
  choose side ht hs hn using fun i ↦ T.split (hp i) ((hr i).trans_lt (hb i))
  exact ⟨⟨a, hmono, hb, hcof, root, hr, hp, side, ht, hs, hn⟩⟩

variable (P : Plan p)

/-- The required vertical segment and, at positive rank, one horizontal point. -/
def target (i : ℕ) : Set (Point T) :=
  segment p (P.a i) (P.a (i + 1)) ∪ {q | q.node = P.side i ∧ q.rank + 1 = p.rank}

/-- The cone selected for each block contains the original point. -/
theorem mem_cone (i) : p ∈ cone (P.root i) :=
  ⟨P.branch i, (P.level i).trans_lt (P.bound i)⟩

/-- Every target point is earlier and at most the current rank. -/
theorem earlier {i} (h : q ∈ P.target i) : q.Before p ∧ q.rank ≤ p.rank := by
  rcases h with h | ⟨hn, hr⟩
  · exact ⟨Or.inl (h.2.2.2.trans_lt (P.bound _)), h.1.le⟩
  · have he : q.ht = p.ht := (congrArg T.height hn).trans (P.top _)
    exact ⟨Or.inr ⟨he, Nat.lt_of_succ_le hr.le⟩, (Nat.le_succ _).trans hr.le⟩

/-- The chosen cone contains the entire target. -/
theorem inside {i} (h : q ∈ P.target i) : q ∈ cone (P.root i) := by
  rcases h with h | ⟨hn, _⟩
  · have he := (P.level i).trans_lt h.2.2.1
    exact ⟨T.compare (P.branch i) h.2.1 he.le, he⟩
  · have he : q.ht = p.ht := (congrArg T.height hn).trans (P.top _)
    exact ⟨hn ▸ P.common i, (P.mem_cone i).2.trans_eq he.symm⟩

/-- Later blocks can all be chosen within any prescribed strict cone at `p`. -/
theorem narrow {s : T.Node} (hs : p ∈ cone s) :
    ∃ n, ∀ i ≥ n, cone (P.root i) ⊆ cone s := by
  obtain ⟨n, hn⟩ := P.cofinal _ hs.2
  refine ⟨n, fun i hi r hr ↦ ?_⟩
  have hlt : T.height s < T.height (P.root i) :=
    (hn.trans_le (P.increasing.monotone hi)).trans_eq (P.level i).symm
  exact ⟨T.trans (T.compare hs.1 (P.branch i) hlt.le) hr.1, hlt.trans hr.2⟩

/-- Required vertical segments cover a final interval of predecessors. -/
theorem covers (n : ℕ) {y : T.Node} (hy : T.Prefix y p.node)
    (hl : P.a n < T.height y) (hu : T.height y < p.ht) :
    ∃ i ≥ n, (⟨y, p.rank⟩ : Point T) ∈ P.target i := by
  obtain ⟨j, hj⟩ := P.cofinal _ hu
  have hex : ∃ i, T.height y ≤ P.a (i + 1) :=
    ⟨j, hj.le.trans (P.increasing.monotone (Nat.le_succ _))⟩
  let i := Nat.find hex
  have hi : T.height y ≤ P.a (i + 1) := Nat.find_spec hex
  have hni : n ≤ i := Nat.le_of_lt_succ (P.increasing.lt_iff_lt.mp (hl.trans_le hi))
  have hlo : P.a i < T.height y := by
    by_cases he : i = 0
    · exact (P.increasing.monotone (he.le.trans (Nat.zero_le _))).trans_lt hl
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero he
    rw [hk]
    exact lt_of_not_ge (Nat.find_min hex (show k < i by omega))
  exact ⟨i, hni, Or.inl ⟨rfl, hy, hlo, hi⟩⟩

private theorem side_avoids (hl : IsSuccLimit p.ht) {y : T.Node} (hy : T.height y = p.ht) :
    ∃ n, ∀ i ≥ n, P.side i ≠ y := by
  by_cases he : p.node = y
  · subst y
    exact ⟨0, fun i _ ↦ P.different i⟩
  obtain ⟨s, hs, hlt, hn⟩ := T.separate hl hy.symm he
  obtain ⟨n, h⟩ := P.narrow (s := s) ⟨hs, hlt⟩
  refine ⟨n, fun i hi he ↦ hn ?_⟩
  have hmem : (⟨P.side i, 0⟩ : Point T) ∈ cone (P.root i) :=
    ⟨P.common _, (P.mem_cone i).2.trans_eq (P.top i).symm⟩
  exact he ▸ (h i hi hmem).1

/-- A previously built basic set misses every target from some index onwards. -/
theorem avoids {f : Blocks T} (hl : IsSuccLimit p.ht) (hb : q.Before p)
    (hq : Admissible f q (f q)) :
    ∃ n, ∀ i ≥ n, Disjoint (P.target i) (tail q (f q) 0) := by
  rcases hb with hb | ⟨he, hr⟩
  · obtain ⟨n, hn⟩ := P.cofinal _ hb
    refine ⟨n, fun i hi ↦ disjoint_left.mpr fun r hrt hrq ↦ ?_⟩
    have hlt := (hn.trans_le (P.increasing.monotone hi)).trans_eq (P.level i).symm
    exact (hlt.trans (P.inside hrt).2).not_ge (hq.ht_le hrq)
  obtain ⟨n, hn⟩ := P.side_avoids hl he
  refine ⟨n, fun i hi ↦ disjoint_left.mpr fun r hrt hrq ↦ ?_⟩
  obtain ⟨h, hle⟩ := hq.bounds hrq
  rcases hrt with hv | ⟨hs, hsr⟩
  · exact hr.not_ge (hv.1.ge.trans hle)
  rcases h with rfl | h
  · exact hn i hi hs.symm
  have hht : r.ht = q.ht := ((congrArg T.height hs).trans (P.top _)).trans he.symm
  have hlt : r.rank < q.rank := (h.resolve_left hht.not_lt).2
  omega

end Plan

end Point

end TopologyByExample.SouslinDowker
