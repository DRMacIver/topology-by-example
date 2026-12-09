/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Order.SymmDiff
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Basic.NNReal.Basic

/-!
# The space of iterated double fans

This file builds the underlying space of a variant of Pestov's example of a topological
transformation group with no nontrivial equivariant compactification (V. G. Pestov, *A
topological transformation group without non-trivial equivariant compactifications*, Adv. Math.
311 (2017), arXiv:1601.03084; full text read).

Pestov starts from a two-point space and, countably many times, attaches a Megrelishvili double
fan to every ordered pair of distinct points. We build the union of all stages at once as an
inductive type `Pt`: the two base points, and for all points `x y` and every edge `n : ℕ` the
points `fan x y n p` of the `n`-th edge of the double fan joining `x` to `y`, where `p : Pos` is
one of

* `Pos.tip`: the common endpoint of the two halves of the edge;
* `Pos.mark s k`: the `k`-th marked point on the half of side `s` (side `false` is the half
  starting at `x`, side `true` the half starting at `y`), at distance `2⁻¹ ^ (k + 1)` from the
  base point of that side;
* `Pos.slot s k j` (`j : ℤ`): the points strictly between the marked point `mark s k` and the next
  marked point outwards (`mark s (k - 1)`, or the tip when `k = 0`). As `j → -∞` they converge to
  `mark s k`, and as `j → +∞` to the outer one.

We allow fans for every ordered pair, including `x = y`; this does no harm. Pestov's rational
intervals between consecutive marked points are replaced by `ℤ`-indexed chains: the argument only
uses order-preserving shifts of these chains.

The topology is given by a tree ultrametric rather than Pestov's path pseudometrics. Every point
other than the root `base false` has a parent `par` and a positive weight `wt`; the distance
between two points is the largest weight in the symmetric difference of their sets of ancestors
`anc`. This is an ultrametric (`dist_le_max`), so `Pt` is a metric space; a point is at distance
`wt q` from its parent (`dist_par`), and a small ball around `p` consists of descendants of `p`
reached through points of small weight (`mem_anc_of_dist_lt`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped symmDiff NNReal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0465

/-- Positions on one edge of a double fan. -/
inductive Pos
  /-- The common endpoint of the two halves of the edge. -/
  | tip
  /-- The `k`-th marked point on the half of side `s`. -/
  | mark (s : Bool) (k : ℕ)
  /-- The `j`-th point between `mark s k` and the next marked point outwards. -/
  | slot (s : Bool) (k : ℕ) (j : ℤ)
  deriving DecidableEq

/-- The points of the space: two base points and the points of all iterated double fans. -/
inductive Pt
  /-- The two base points. -/
  | base (b : Bool)
  /-- The point at position `p` of the `n`-th edge of the double fan joining `x` to `y`. -/
  | fan (x y : Pt) (n : ℕ) (p : Pos)
  deriving DecidableEq

namespace Pt

/-- The base point of side `s` of the double fan joining `x` to `y`. -/
def side (s : Bool) (x y : Pt) : Pt := cond s y x

/-- The marked point (or tip) next outwards from `mark s k`. -/
def outerPos (s : Bool) : ℕ → Pos
  | 0 => .tip
  | k + 1 => .mark s k

/-- The parent of a point in the tree defining the metric. -/
def par : Pt → Pt
  | .base _ => .base false
  | .fan x _ _ .tip => x
  | .fan x y _ (.mark s _) => side s x y
  | .fan x y n (.slot s k j) => if j ≤ 0 then .fan x y n (.mark s k) else .fan x y n (outerPos s k)

/-- The weight of a point: its distance to its parent. -/
noncomputable def wt : Pt → ℝ≥0
  | .base _ => 1
  | .fan _ _ _ .tip => 1
  | .fan _ _ _ (.mark _ k) => 2⁻¹ ^ (k + 1)
  | .fan _ _ _ (.slot _ k j) => 2⁻¹ ^ (k + 2) * 2⁻¹ ^ j.natAbs

theorem wt_pos (q : Pt) : 0 < wt q := by
  cases q with
  | base b => simp [wt]
  | fan x y n p => cases p <;> simp [wt]

/-- Ancestor sets of marks and tips, given the ancestor sets `ax`, `ay` of `x` and `y`. -/
def ancMT (x y : Pt) (n : ℕ) (ax ay : Finset Pt) : Pos → Finset Pt
  | .tip => insert (.fan x y n .tip) ax
  | .mark s k => insert (.fan x y n (.mark s k)) (cond s ay ax)
  | .slot _ _ _ => ∅

/-- Ancestor sets of fan points, given the ancestor sets `ax`, `ay` of `x` and `y`. -/
def ancAt (x y : Pt) (n : ℕ) (ax ay : Finset Pt) : Pos → Finset Pt
  | .slot s k j => insert (.fan x y n (.slot s k j))
      (ancMT x y n ax ay (if j ≤ 0 then .mark s k else outerPos s k))
  | p => ancMT x y n ax ay p

/-- The set of ancestors of a point (including the point itself). -/
def anc : Pt → Finset Pt
  | .base b => if b then {.base true, .base false} else {.base false}
  | .fan x y n p => ancAt x y n (anc x) (anc y) p

/-- A rank that decreases along `par`. -/
def rank : Pt → ℕ
  | .base b => if b then 1 else 0
  | .fan x y _ p => 2 * (max (rank x) (rank y) + 1) +
      (match p with
        | .slot _ _ _ => 1
        | _ => 0)

theorem rank_par_lt {q : Pt} (hq : q ≠ .base false) : rank (par q) < rank q := by
  cases q with
  | base b => cases b <;> simp_all [par, rank]
  | fan x y n p =>
    cases p with
    | tip => simp only [par, rank]; omega
    | mark s k => cases s <;> simp only [par, rank, side, cond] <;> omega
    | slot s k j =>
      simp only [par]
      split_ifs
      · simp only [rank]; omega
      · cases k <;> simp only [outerPos, rank] <;> omega

theorem anc_eq {q : Pt} (hq : q ≠ .base false) : anc q = insert q (anc (par q)) := by
  cases q with
  | base b => cases b <;> simp [anc, par]
  | fan x y n p =>
    cases p with
    | tip => rfl
    | mark s k => cases s <;> rfl
    | slot s k j =>
      simp only [anc, ancAt, par]
      split_ifs
      · rfl
      · cases k <;> rfl

/-- Induction along the parent map. -/
theorem par_induction {P : Pt → Prop} (h0 : P (.base false))
    (hs : ∀ q, q ≠ .base false → P (par q) → P q) (q : Pt) : P q := by
  induction h : rank q using Nat.strong_induction_on generalizing q with
  | _ m ih =>
    by_cases hq : q = .base false
    · exact hq ▸ h0
    · exact hs q hq (ih _ (h ▸ rank_par_lt hq) _ rfl)

theorem mem_anc_self (q : Pt) : q ∈ anc q := by
  by_cases hq : q = .base false
  · subst hq; simp [anc]
  · rw [anc_eq hq]; exact Finset.mem_insert_self _ _

theorem root_mem_anc (q : Pt) : Pt.base false ∈ anc q := by
  induction q using par_induction with
  | h0 => exact mem_anc_self _
  | hs q hq ih => rw [anc_eq hq]; exact Finset.mem_insert_of_mem ih

theorem eq_or_rank_lt_of_mem_anc {r q : Pt} (h : r ∈ anc q) : r = q ∨ rank r < rank q := by
  induction q using par_induction with
  | h0 =>
    simp only [anc, Bool.false_eq_true, ↓reduceIte, Finset.mem_singleton] at h
    exact Or.inl h
  | hs q hq ih =>
    rw [anc_eq hq, Finset.mem_insert] at h
    rcases h with h | h
    · exact Or.inl h
    · rcases ih h with h' | h'
      · exact Or.inr (h' ▸ rank_par_lt hq)
      · exact Or.inr (h'.trans (rank_par_lt hq))

theorem not_mem_anc_par {q : Pt} (hq : q ≠ .base false) : q ∉ anc (par q) := by
  intro h
  rcases eq_or_rank_lt_of_mem_anc h with h' | h'
  · have := rank_par_lt hq; have := congrArg rank h'; omega
  · have := rank_par_lt hq; omega

theorem anc_subset_of_mem {p q : Pt} (h : p ∈ anc q) : anc p ⊆ anc q := by
  induction q using par_induction with
  | h0 =>
    simp only [anc, Bool.false_eq_true, ↓reduceIte, Finset.mem_singleton] at h
    subst h; exact le_rfl
  | hs q hq ih =>
    rw [anc_eq hq, Finset.mem_insert] at h
    rcases h with h | h
    · subst h; exact le_rfl
    · rw [anc_eq hq]; exact (ih h).trans (Finset.subset_insert _ _)

/-- The tree ultrametric: the largest weight in the symmetric difference of ancestor sets. -/
noncomputable def D (p q : Pt) : ℝ≥0 := (anc p ∆ anc q).sup wt

theorem D_comm (p q : Pt) : D p q = D q p := by simp only [D, symmDiff_comm]

theorem D_le_max (p q r : Pt) : D p r ≤ max (D p q) (D q r) := by
  unfold D
  rw [← Finset.sup_union]
  exact Finset.sup_mono (symmDiff_triangle (anc p) (anc q) (anc r))

theorem eq_of_D_eq_zero {p q : Pt} (h : D p q = 0) : p = q := by
  have hempty : anc p ∆ anc q = ∅ := by
    by_contra hne
    obtain ⟨r, hr⟩ := Finset.ne_empty_iff_nonempty.1 hne
    have : wt r ≤ D p q := Finset.le_sup (f := wt) hr
    rw [h] at this
    exact (wt_pos r).not_ge this
  have heq : anc p = anc q := symmDiff_eq_bot.1 hempty
  have h1 : p ∈ anc q := heq ▸ mem_anc_self p
  have h2 : q ∈ anc p := heq ▸ mem_anc_self q
  rcases eq_or_rank_lt_of_mem_anc h1 with h1 | h1
  · exact h1
  rcases eq_or_rank_lt_of_mem_anc h2 with h2 | h2
  · exact h2.symm
  · omega

noncomputable instance : MetricSpace Pt where
  dist p q := D p q
  dist_self p := by simp [D]
  dist_comm p q := by rw [D_comm]
  dist_triangle p q r := by
    have := D_le_max p q r
    have h : (D p r : ℝ) ≤ max (D p q : ℝ) (D q r : ℝ) := by exact_mod_cast this
    exact h.trans (max_le_add_of_nonneg (D p q).property (D q r).property)
  eq_of_dist_eq_zero h := eq_of_D_eq_zero (by exact_mod_cast h)

theorem dist_eq (p q : Pt) : dist p q = D p q := rfl

/-- The ultrametric inequality. -/
theorem dist_le_max (p q r : Pt) : dist p r ≤ max (dist p q) (dist q r) := by
  simp only [dist_eq]; exact_mod_cast D_le_max p q r

theorem dist_par {q : Pt} (hq : q ≠ .base false) : dist q (par q) = wt q := by
  rw [dist_eq, D, anc_eq hq]
  have hn := not_mem_anc_par hq
  have : insert q (anc (par q)) ∆ anc (par q) = {q} := by
    ext r
    simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
    constructor
    · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
      · rcases h1 with h1 | h1
        · exact h1
        · exact absurd h1 h2
      · exact absurd (Or.inr h1) h2
    · rintro rfl; exact Or.inl ⟨Or.inl rfl, hn⟩
  rw [this, Finset.sup_singleton]

/-- In a ball of radius `η ≤ wt p` around `p`, every point is a descendant of `p` reached through
points of weight less than `η`. -/
theorem mem_anc_of_dist_lt {p q : Pt} {η : ℝ} (h : dist q p < η) (hη : η ≤ wt p) :
    p ∈ anc q ∧ ∀ r ∈ anc q, r ∉ anc p → (wt r : ℝ) < η := by
  have key : ∀ r ∈ anc q ∆ anc p, (wt r : ℝ) < η := by
    intro r hr
    have : wt r ≤ D q p := Finset.le_sup (f := wt) hr
    exact lt_of_le_of_lt (by exact_mod_cast this) h
  refine ⟨?_, fun r hr hr' => key r (Finset.mem_symmDiff.2 (Or.inl ⟨hr, hr'⟩))⟩
  by_contra hp
  have := key p (Finset.mem_symmDiff.2 (Or.inr ⟨mem_anc_self p, hp⟩))
  exact (lt_irrefl _ (lt_of_lt_of_le this hη))

/-- Two children of the same parent are at distance at most the larger weight. -/
theorem dist_le_of_par_eq {q r : Pt} (hq : q ≠ .base false) (hr : r ≠ .base false)
    (h : par q = par r) : dist q r ≤ max (wt q : ℝ) (wt r) := by
  calc dist q r ≤ max (dist q (par q)) (dist (par q) r) := dist_le_max _ _ _
    _ = max (wt q : ℝ) (wt r) := by
      rw [dist_par hq, h, dist_comm, dist_par hr]

end Pt

end TopologyByExample.OpenProblems.Solutions.TbeOp0465
