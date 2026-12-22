/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.FieldTheory.Minpoly.IsIntegrallyClosed
public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.RingTheory.Algebraic.Cardinality
public import Mathlib.RingTheory.AlgebraicIndependent.AlgebraicClosure
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.PartitionOfUnity
public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
import Mathlib.Tactic.Basify
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Echelon.Zsqrtd
import Mathlib.Tactic.Inclusion.Extension.Core.Core
import Mathlib.Tactic.Inclusion.Extension.Interval.BinarySplit
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Exp
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Log
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Sqrt
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Basic
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Hypotheses
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer038`

DAG-level domain-clustered bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CompactCover/SmallHull.lean
section _Consolidated_001

/-!
# Closing a small family under ultrafilter limits

Work inside a compact group with one fixed free ultrafilter. Terms in the generators
under division and ultrafilter limits form a subgroup. Each term has at most countably
many nodes indexed by finite strings of naturals. Thus continuum many generators
suffice to keep the subgroup of size at most continuum. Adjoining the centre preserves
closure under these limits.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.CompactCover

open Set Filter Topology Cardinal
noncomputable section

private inductive Expr (L : Type) where
  | leaf : L → Expr L
  | div : Expr L → Expr L → Expr L
  | limit : (ℕ → Expr L) → Expr L

variable {L K : Type}

private def code : Expr L → List ℕ → Option (Option L)
  | .leaf a, _ => some (some a)
  | .div _ _, [] => some none
  | .div a _, 0 :: p => code a p
  | .div _ b, (_ + 1) :: p => code b p
  | .limit _, [] => none
  | .limit f, i :: p => code (f i) p

private theorem code_inj : Function.Injective (code (L := L)) := by
  intro a b h
  induction a generalizing b with
  | leaf a =>
    have he := congrFun h []
    cases b <;> simp_all [code]
  | div a b ia ib =>
    have he := congrFun h []
    cases ‹Expr L› with
    | div c d =>
      exact congrArg₂ Expr.div (ia (funext fun p ↦ congrFun h (0 :: p)))
        (ib (funext fun p ↦ congrFun h (1 :: p)))
    | _ => simp [code] at he
  | limit f ih =>
    have he := congrFun h []
    cases b with
    | limit g =>
      exact congrArg Expr.limit (funext fun i ↦ ih i (funext fun p ↦ congrFun h (i :: p)))
    | _ => simp [code] at he

private theorem small_expr (hl : #L ≤ 𝔠) : #(Expr L) ≤ 𝔠 := by
  apply (mk_le_of_injective code_inj).trans
  rw [mk_arrow, mk_option, mk_option, lift_id, lift_id]
  have h : #L + 1 + 1 ≤ 𝔠 := by
    have h1 : (1 : Cardinal) ≤ 𝔠 := one_le_aleph0.trans aleph0_le_continuum
    exact (add_le_add (add_le_add hl h1) h1).trans_eq (by simp only [continuum_add_self])
  apply (power_le_power_right h).trans
  exact (power_le_power_left (aleph0_pos.trans_le aleph0_le_continuum).ne'
    mk_le_aleph0).trans_eq (by simp only [continuum_power_aleph0])

private def p : Ultrafilter ℕ := Ultrafilter.of atTop

variable [Group K] [TopologicalSpace K] [CompactSpace K]

private def eval (a : L → K) : Expr L → K
  | .leaf l => a l
  | .div x y => eval a x / eval a y
  | .limit f => (p.map fun i ↦ eval a (f i)).lim

private def hull [Nonempty L] (a : L → K) : Subgroup K where
  carrier := range (eval a)
  one_mem' := by
    let w := Expr.leaf (Classical.arbitrary L)
    exact ⟨.div w w, by simp only [eval, div_self']⟩
  inv_mem' := by
    rintro _ ⟨w, rfl⟩
    exact ⟨.div (.div w w) w, by simp only [eval, div_self', one_div]⟩
  mul_mem' := by
    rintro _ _ ⟨v, rfl⟩ ⟨w, rfl⟩
    exact ⟨.div v (.div (.div w w) w), by simp only [eval, div_self', one_div, div_inv_eq_mul]⟩

/-- Add the centre to a small subgroup closed under limits along a fixed ultrafilter.
Every element of the result is a product of a small-subgroup element and a central one. -/
public theorem small_hull [IsTopologicalGroup K] [T2Space K] [Nonempty L]
    (hl : #L ≤ 𝔠) (a : L → K) :
    ∃ (G : Subgroup K) (S : Set K), CountablyCompactSpace G ∧ #S ≤ 𝔠 ∧
      (∀ l, a l ∈ G) ∧ Subgroup.center K ≤ G ∧
      ∀ g ∈ G, ∃ s ∈ S, ∃ z ∈ Subgroup.center K, s * z = g := by
  let H := hull a
  let Z := Subgroup.center K
  let G := H ⊔ Z
  have split (g : K) (hg : g ∈ G) : ∃ s ∈ H, ∃ z ∈ Z, s * z = g :=
    Subgroup.mem_sup_of_normal_right.mp hg
  refine ⟨G, H, ?_, mk_range_le.trans (small_expr hl), fun l ↦
    show a l ∈ H ⊔ Z from (show H ≤ H ⊔ Z from le_sup_left)
      (show a l ∈ H from ⟨.leaf l, rfl⟩), le_sup_right, split⟩
  refine isCountablyCompact_univ_iff.mp (.of_seq_clusterPt fun x _ ↦ ?_)
  choose s hs z hz he using fun n ↦ split _ (x n).property
  choose f hf using fun n ↦ (show s n ∈ range (eval a) from hs n)
  let u := (p.map s).lim
  let v := (p.map z).lim
  have hu : Tendsto s p (𝓝 u) := (p.map s).le_nhds_lim
  have hv : Tendsto z p (𝓝 v) := (p.map z).le_nhds_lim
  have huH : u ∈ H := by
    refine ⟨.limit f, ?_⟩
    simp only [eval, hf, u]
  have closed : IsClosed (Z : Set K) := by
    have heq : (Z : Set K) = ⋂ y : K, {x : K | y * x = x * y} := by
      ext x
      rw [SetLike.mem_coe, Subgroup.mem_center_iff, mem_iInter]
      rfl
    rw [heq]
    exact isClosed_iInter fun y ↦ isClosed_eq (continuous_const.mul continuous_id)
      (continuous_id.mul continuous_const)
  have hvZ : v ∈ Z := closed.mem_of_tendsto hv (Eventually.of_forall hz)
  have huv : u * v ∈ G := Subgroup.mem_sup_of_normal_right.mpr ⟨u, huH, v, hvZ, rfl⟩
  refine ⟨⟨_, huv⟩, trivial, mapClusterPt_iff_ultrafilter.mpr ⟨p, Ultrafilter.of_le atTop, ?_⟩⟩
  exact IsEmbedding.subtypeVal.toIsInducing.tendsto_nhds_iff.mpr ((hu.mul hv).congr he)

end
end TopologyByExample.OpenProblems.Solutions.CompactCover

end _Consolidated_001

-- Source: TbeOp0328/Cardinality.lean
section _Consolidated_002

/-!
# Few elements are algebraic over a small subfield

If `S` is a subset of a field of characteristic zero with fewer than continuum many elements,
then fewer than continuum many elements are algebraic over the subalgebra generated by `S`.

This is a cardinality lemma for the transfinite construction of a totally disconnected
topological field that is not zero-dimensional (TBE-OP-0328).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0328

/-- Fewer than `𝔠` elements of a field are algebraic over the `ℚ`-subalgebra generated by a set
of fewer than `𝔠` elements. -/
theorem mk_setOf_not_transcendental_lt {E : Type} [Field E] [Algebra ℚ E] {S : Set E}
    (hS : #S < 𝔠) : #{x : E | ¬ Transcendental (Algebra.adjoin ℚ S) x} < 𝔠 := by
  set F := IntermediateField.adjoin ℚ S
  have hF : #F < 𝔠 := by
    refine (IntermediateField.cardinalMk_adjoin_le ℚ S).trans_lt ?_
    simp only [Cardinal.mkRat, max_lt_iff]
    exact ⟨⟨aleph0_lt_continuum, hS⟩, aleph0_lt_continuum⟩
  have hC : #(algebraicClosure F E) < 𝔠 :=
    (Algebra.IsAlgebraic.cardinalMk_le_max F (algebraicClosure F E)).trans_lt
      (max_lt hF aleph0_lt_continuum)
  refine lt_of_le_of_lt ?_ hC
  refine Cardinal.mk_le_of_injective (f := fun x => (⟨x.val, ?_⟩ : algebraicClosure F E)) ?_
  · have hx : ¬ Transcendental F x.val := by
      rw [IntermediateField.transcendental_adjoin_iff]; exact x.property
    exact mem_algebraicClosure_iff.mpr (not_not.mp hx)
  · intro x y h
    exact Subtype.ext (congrArg Subtype.val h :)

/-- There are elements outside any given set of fewer than `𝔠` reals that are transcendental over
a given small set of reals. -/
theorem exists_transcendental_real_notMem {S Z : Set ℝ} (hS : #S < 𝔠) (hZ : #Z < 𝔠)
    {I : Set ℝ} (hI : #I = 𝔠) :
    ∃ a ∈ I, a ∉ Z ∧ Transcendental (Algebra.adjoin ℚ S) a := by
  by_contra! h
  have hsub : I ⊆ Z ∪ {x : ℝ | ¬ Transcendental (Algebra.adjoin ℚ S) x} := by
    intro a ha
    by_cases hz : a ∈ Z
    · exact Or.inl hz
    · exact Or.inr (h a ha hz)
  have := (Cardinal.mk_le_mk_of_subset hsub).trans (Cardinal.mk_union_le _ _)
  rw [hI] at this
  exact this.not_gt (add_lt_of_lt (aleph0_le_continuum) hZ (mk_setOf_not_transcendental_lt hS))

end TopologyByExample.OpenProblems.Solutions.TbeOp0328

end

end _Consolidated_002

-- Source: TbeOp0465/Space.lean
section _Consolidated_003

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
  | base b => simp only [wt, zero_lt_one]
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
  · subst hq; simp only [anc, Bool.false_eq_true, ↓reduceIte, Finset.mem_singleton]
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
  dist_self p := by simp only [D, symmDiff_self, Finset.bot_eq_empty, Finset.sup_empty,
      bot_eq_zero', NNReal.coe_zero]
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

end

end _Consolidated_003

-- Source: TbeOp0898/Square.lean
section _Consolidated_004

/-!
# Essentiality of the square in a compact group

Let `G` be a subgroup of a compact Hausdorff group `K`. Call `G` *essential* if it meets every
nontrivial closed normal subgroup of `K` nontrivially (`Essential`). `square_essential`: if `G`
is essential and countably compact, and every nontrivial closed central subgroup of `K × K`
contains a nontrivial compact first-countable subgroup, then `G × G` is essential in `K × K`.

A closed normal subgroup `N` of `K × K` meeting a coordinate axis nontrivially meets `G × G` by
essentiality of `G`. Otherwise `N` is central and both projections are injective on `N`. Take a
nontrivial compact first-countable subgroup `C` of `N`; essentiality of `G` gives an element of
`C` with first coordinate in `G` other than `1`. The elements of `C` with first coordinate in
`G` form a closed subgroup of `C` (a countably compact set has sequentially closed preimages),
and essentiality of `G` applied to its second projection finishes the proof.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and adapted by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

/-- A subgroup of a compact group is essential if it meets each nontrivial closed
normal subgroup nontrivially. -/
def Essential {K : Type} [Group K] [TopologicalSpace K] (G : Subgroup K) : Prop :=
  ∀ N : Subgroup K, N.Normal → IsClosed (N : Set K) → N ≠ ⊥ → ∃ x ∈ N, x ∈ G ∧ x ≠ 1

private theorem preimage_closed {C K : Type} [TopologicalSpace C] [SequentialSpace C]
    [TopologicalSpace K] [T2Space K] {B : Set K} (hb : IsCountablyCompact B)
    {f : C → K} (hf : Continuous f) : IsClosed (f ⁻¹' B) := by
  apply IsSeqClosed.isClosed
  intro v c hv hc
  obtain ⟨k, hk, hl⟩ := hb.seq_clusterPt (f ∘ v) (.of_forall hv)
  have eqn : k = f c := eq_of_nhds_neBot
    (ClusterPt.mono hl (hf.continuousAt.tendsto.comp hc)).neBot
  change f c ∈ B
  rwa [← eqn]

private theorem nonbot {K : Type} [Group K] {N : Subgroup K} {x : K} (hx : x ∈ N)
    (hn : x ≠ 1) : N ≠ ⊥ := fun eqn ↦ hn (Subgroup.mem_bot.mp (eqn ▸ hx))

private theorem meet_graph {K : Type} [Group K] [TopologicalSpace K] [T2Space K]
    (G : Subgroup K) (essential : Essential G) (count : IsCountablyCompact (G : Set K))
    (C : Subgroup (K × K)) (hc : IsCompact (C : Set (K × K))) [FirstCountableTopology C]
    (hn : C ≠ ⊥) (central : C ≤ Subgroup.center (K × K))
    (left : ∀ x : C, x.val.1 = 1 → x = 1) (right : ∀ x : C, x.val.2 = 1 → x = 1) :
    ∃ x ∈ C, x ∈ G.prod G ∧ x ≠ 1 := by
  let f := (MonoidHom.fst K K).comp C.subtype
  let g := (MonoidHom.snd K K).comp C.subtype
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  have hg : Continuous g := continuous_snd.comp continuous_subtypeVal
  have first (x : C) : f x ∈ Subgroup.center K := by
    apply Subgroup.mem_center_iff.mpr
    intro z
    exact congrArg Prod.fst (Subgroup.mem_center_iff.mp (central x.property) (z, 1))
  have second (x : C) : g x ∈ Subgroup.center K := by
    apply Subgroup.mem_center_iff.mpr
    intro z
    exact congrArg Prod.snd (Subgroup.mem_center_iff.mp (central x.property) (1, z))
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have range_normal : f.range.Normal := Subgroup.normal_of_le_center (by
    rintro _ ⟨x, rfl⟩
    exact first x)
  have ex : ∃ x ∈ C, x ≠ 1 := by
    by_contra! h
    exact hn (eq_bot_iff.mpr (fun x hx ↦ Subgroup.mem_bot.mpr (h x hx)))
  obtain ⟨x, hxc, hxn⟩ := ex
  let c : C := ⟨x, hxc⟩
  have hfx : f c ≠ 1 := fun h ↦ hxn (congrArg Subtype.val (left c h))
  obtain ⟨y, ⟨u, hu⟩, hy, hyn⟩ := essential f.range range_normal
    (isCompact_range hf).isClosed (nonbot (show f c ∈ f.range from ⟨c, rfl⟩) hfx)
  let B := G.comap f
  have ub : u ∈ B := (show f u ∈ G by rwa [hu])
  have gu : g u ≠ 1 := fun h ↦ hyn (hu ▸ (right u h ▸ map_one f))
  have bc : IsClosed (B : Set C) := preimage_closed count hf
  have bn : (B.map g).Normal := Subgroup.normal_of_le_center (by
    rintro _ ⟨z, _, rfl⟩
    exact second z)
  obtain ⟨v, ⟨z, hz, hv⟩, hG, hvn⟩ := essential (B.map g) bn (bc.isCompact.image hg).isClosed
    (nonbot (Subgroup.mem_map_of_mem g ub) gu)
  exact ⟨z.val, z.property, ⟨hz, (show g z ∈ G by rwa [hv])⟩,
    fun he ↦ hvn (hv ▸ congrArg Prod.snd he)⟩

/-- If every nontrivial closed central subgroup of `K × K` contains a nontrivial compact
first-countable subgroup, a countably compact essential subgroup of `K` has essential square. -/
theorem square_essential {K : Type} [Group K] [TopologicalSpace K]
    [T2Space K] (G : Subgroup K) (hG : Essential G)
    (hcc : IsCountablyCompact (G : Set K))
    (small : ∀ N : Subgroup (K × K), IsClosed (N : Set (K × K)) →
      N ≤ Subgroup.center (K × K) → N ≠ ⊥ → ∃ C : Subgroup (K × K), C ≤ N ∧ C ≠ ⊥ ∧
        IsCompact (C : Set (K × K)) ∧ FirstCountableTopology C) :
    Essential (G.prod G) := by
  intro N hn hc hne
  let A := N.comap (MonoidHom.inl K K)
  let B := N.comap (MonoidHom.inr K K)
  by_cases ha : A ≠ ⊥
  · obtain ⟨a, h, hg, h1⟩ := hG A (hn.comap _) (hc.preimage
      (continuous_id.prodMk continuous_const)) ha
    exact ⟨(a, 1), h, ⟨hg, G.one_mem⟩, fun he ↦ h1 (congrArg Prod.fst he)⟩
  by_cases hb : B ≠ ⊥
  · obtain ⟨b, h, hg, h1⟩ := hG B (hn.comap _) (hc.preimage
      (continuous_const.prodMk continuous_id)) hb
    exact ⟨(1, b), h, ⟨G.one_mem, hg⟩, fun he ↦ h1 (congrArg Prod.snd he)⟩
  have left (a : K) (h : (a, 1) ∈ N) : a = 1 := Subgroup.mem_bot.mp (not_not.mp ha ▸
    (show a ∈ A from h))
  have right (b : K) (h : (1, b) ∈ N) : b = 1 := Subgroup.mem_bot.mp (not_not.mp hb ▸
    (show b ∈ B from h))
  have cent : N ≤ Subgroup.center (K × K) := by
    intro x hx
    apply Subgroup.mem_center_iff.mpr
    intro y
    have cm (z : K × K) := N.mul_mem (hn.conj_mem x hx z) (N.inv_mem hx)
    apply Prod.ext
    · have mem := cm (y.1, 1)
      change (_, 1 * x.2 * 1⁻¹ * x.2⁻¹) ∈ N at mem
      simp only [one_mul, inv_one, mul_one, mul_inv_cancel] at mem
      exact (mul_inv_eq_iff_eq_mul.mp (mul_inv_eq_one.mp (left _ mem)))
    · have mem := cm (1, y.2)
      change (1 * x.1 * 1⁻¹ * x.1⁻¹, _) ∈ N at mem
      simp only [one_mul, inv_one, mul_one, mul_inv_cancel] at mem
      exact (mul_inv_eq_iff_eq_mul.mp (mul_inv_eq_one.mp (right _ mem)))
  obtain ⟨C, sub, nontriv, compact, _⟩ := small N hc cent hne
  obtain ⟨x, hx, hg, h1⟩ := meet_graph G hG hcc C compact nontriv (sub.trans cent)
    (fun x h ↦ Subtype.ext (Prod.ext h (right _ (h ▸ sub x.property))))
    (fun x h ↦ Subtype.ext (Prod.ext (left _ (h ▸ sub x.property)) h))
  exact ⟨x, sub hx, hg, h1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0898

end

end _Consolidated_004

-- Source: TbeOp1292/Tree.lean
section _Consolidated_005

/-!
# Finite sequences of naturals as a tree

Finite sequences of natural numbers are stored as lists in reverse order, so that the one-step
extension `t⌢j` of a sequence `t` is the list `j :: t`, and "`s` is an initial segment of `t`"
is the suffix relation `s <:+ t`. The cone `cone s` is the set of extensions of `s`.

We fix an explicit injective index `idx` on lists, which increases along one-step extensions and
dominates the last added entry; sets of lists of bounded index are finite. For a function
`g : ℕ → ℕ` the set `U g` consists of the sequences that never take the step `g (idx u) + 1`
after an initial segment `u`. These are the open sets used by Dow to force uncountable
`π`-weight; the explicit definition replaces the recursion of Dow's Lemma 3.1 (A. Dow,
`π`-weight and the Fréchet–Urysohn property, Topology Appl. 174 (2014) 56–61), and
`mem_U_of_idx_lt` is a strengthening of property (c) of that lemma.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1292

/-- An injective index on finite sequences of naturals (stored in reverse). -/
def idx : List ℕ → ℕ
  | [] => 0
  | a :: l => Nat.pair a (idx l) + 1

/-- The index of `t⌢a` exceeds `a`. -/
theorem lt_idx_cons (a : ℕ) (l : List ℕ) : a < idx (a :: l) :=
  Nat.lt_succ_of_le (Nat.left_le_pair _ _)

/-- The index increases along one-step extensions. -/
theorem idx_lt_idx_cons (a : ℕ) (l : List ℕ) : idx l < idx (a :: l) :=
  Nat.lt_succ_of_le (Nat.right_le_pair _ _)

/-- The index is injective. -/
theorem idx_injective : Function.Injective idx := by
  intro x y h
  induction x generalizing y with
  | nil =>
    cases y with
    | nil => rfl
    | cons b m => exact absurd h (by simp [idx])
  | cons a l ih =>
    cases y with
    | nil => exact absurd h (by simp [idx])
    | cons b m =>
      simp only [idx, Nat.add_right_cancel_iff, Nat.pair_eq_pair] at h
      rw [h.1, ih h.2]

/-- The index is monotone along initial segments. -/
theorem idx_le_of_suffix {s x : List ℕ} (h : s <:+ x) : idx s ≤ idx x := by
  induction x with
  | nil => rw [List.suffix_nil.mp h]
  | cons a l ih =>
    rcases List.suffix_cons_iff.mp h with rfl | h
    · exact le_rfl
    · exact (ih h).trans (idx_lt_idx_cons a l).le

/-- Finitely many sequences have index below `N`. -/
theorem finite_idx_lt (N : ℕ) : {x | idx x < N}.Finite :=
  (Set.finite_lt_nat N).preimage idx_injective.injOn

/-- An infinite set of sequences contains sequences of arbitrarily large index. -/
theorem exists_le_idx {S : Set (List ℕ)} (hS : S.Infinite) (N : ℕ) : ∃ y ∈ S, N ≤ idx y := by
  by_contra! h
  exact hS ((finite_idx_lt N).subset fun y hy ↦ h y hy)

/-- The cone of all extensions of `s`. -/
def cone (s : List ℕ) : Set (List ℕ) := {x | s <:+ x}

/-- Membership in a cone. -/
theorem mem_cone {s x : List ℕ} : x ∈ cone s ↔ s <:+ x := Iff.rfl

/-- A sequence has finitely many initial segments. -/
theorem finite_suffixes (x : List ℕ) : {u | u <:+ x}.Finite :=
  x.tails.toFinset.finite_toSet.subset fun u hu ↦ by simpa only [List.coe_toFinset, List.mem_tails,
      mem_ofPred_eq] using hu

/-- A proper extension of `t` extends a one-step extension of `t`. -/
theorem exists_cons_suffix {t x : List ℕ} (h : t <:+ x) (hne : x ≠ t) :
    ∃ j, j :: t <:+ x := by
  induction x with
  | nil => exact absurd (List.suffix_nil.mp h).symm hne
  | cons a l ih =>
    rcases List.suffix_cons_iff.mp h with h | h
    · exact absurd h.symm hne
    · by_cases hl : l = t
      · exact ⟨a, by rw [hl]⟩
      · obtain ⟨j, hj⟩ := ih h hl
        exact ⟨j, hj.trans (List.suffix_cons a l)⟩

/-- A sequence extends at most one one-step extension of `t`. -/
theorem eq_of_cons_suffix {j j' : ℕ} {t x : List ℕ} (h : j :: t <:+ x) (h' : j' :: t <:+ x) :
    j = j' := by
  have h1 : j :: t <:+ j' :: t := List.suffix_of_suffix_length_le h h' (by simp)
  exact (List.cons.inj (h1.eq_of_length (by simp))).1

/-- `t⌢j` is not an initial segment of `t`. -/
theorem not_cons_suffix_self (j : ℕ) (t : List ℕ) : ¬ j :: t <:+ t := fun h ↦ by
  have := h.length_le
  simp only [List.length_cons, add_le_iff_nonpos_right, nonpos_iff_eq_zero, one_ne_zero] at this

/-- The sequences having a forbidden step `u⌢(g (idx u) + 1)`. -/
def W (g : ℕ → ℕ) : Set (List ℕ) := {x | ∃ u, (g (idx u) + 1) :: u <:+ x}

/-- The sequences with no forbidden step. -/
def U (g : ℕ → ℕ) : Set (List ℕ) := (W g)ᶜ

/-- The empty sequence lies in every `U g`. -/
theorem nil_mem_U (g : ℕ → ℕ) : [] ∈ U g := by
  rintro ⟨u, hu⟩
  exact List.cons_ne_nil _ _ (List.suffix_nil.mp hu)

/-- `W g` is a union of cones. -/
theorem W_eq_iUnion (g : ℕ → ℕ) : W g = ⋃ u, cone ((g (idx u) + 1) :: u) := by
  ext x
  simp only [W, mem_ofPred_eq, cone, mem_iUnion]

/-- `W g` is closed under extension. -/
theorem mem_W_of_suffix {g : ℕ → ℕ} {y x : List ℕ} (hy : y ∈ W g) (h : y <:+ x) : x ∈ W g := by
  obtain ⟨u, hu⟩ := hy
  exact ⟨u, hu.trans h⟩

/-- `U g` is closed under initial segments. -/
theorem mem_U_of_suffix {g : ℕ → ℕ} {y x : List ℕ} (hx : x ∈ U g) (h : y <:+ x) : y ∈ U g :=
  fun hy ↦ hx (mem_W_of_suffix hy h)

/-- From a sequence in `U g`, the step `g (idx t) + 1` leaves `U g` (Dow's Lemma 3.1(b)). -/
theorem cons_not_mem_U (g : ℕ → ℕ) (t : List ℕ) : (g (idx t) + 1) :: t ∉ U g :=
  fun h ↦ h ⟨t, List.suffix_refl _⟩

/-- Property (c) of Dow's Lemma 3.1, strengthened: below index `g (idx (t⌢j))`, the cone over
`t⌢j` stays in `U g` unless `j` is the forbidden step at `t`. -/
theorem mem_U_of_idx_lt {g : ℕ → ℕ} (hg : Monotone g) {t y : List ℕ} {j : ℕ} (ht : t ∈ U g)
    (hj : j ≠ g (idx t) + 1) (hy : j :: t <:+ y) (hlt : idx y < g (idx (j :: t))) : y ∈ U g := by
  rintro ⟨u, hu⟩
  rcases List.suffix_or_suffix_of_suffix hu hy with h | h
  · rcases List.suffix_cons_iff.mp h with h | h
    · obtain ⟨h1, rfl⟩ := List.cons.inj h
      exact hj h1.symm
    · exact ht ⟨u, h⟩
  · rcases List.suffix_cons_iff.mp h with h | h
    · obtain ⟨h1, rfl⟩ := List.cons.inj h
      exact hj h1
    · have h1 := hg (idx_le_of_suffix h)
      have h2 := idx_le_of_suffix hu
      have h3 := lt_idx_cons (g (idx u) + 1) u
      omega

/-- The set of initial segments of members of `S`. -/
def down (S : Set (List ℕ)) : Set (List ℕ) := {u | ∃ x ∈ S, u <:+ x}

/-- Every set is contained in its set of initial segments. -/
theorem subset_down (S : Set (List ℕ)) : S ⊆ down S := fun x hx ↦ ⟨x, hx, List.suffix_refl _⟩

/-- Initial segments of a finite set form a finite set. -/
theorem down_finite {S : Set (List ℕ)} (hS : S.Finite) : (down S).Finite := by
  have : down S = ⋃ x ∈ S, {u | u <:+ x} := by ext u; simp only [down, mem_ofPred_eq, mem_iUnion,
      exists_prop]
  rw [this]
  exact hS.biUnion fun x _ ↦ finite_suffixes x

end TopologyByExample.OpenProblems.Solutions.TbeOp1292

end

end _Consolidated_005

-- Source: TbeOp1912/Construction.lean
section _Consolidated_006

/-!
# Two sequential group topologies whose join is not sequential

Let `Mat` be the group of row-finite matrices `ℕ → ℕ → ZMod 2` (all but finitely many rows
vanish), the direct sum of countably many Cantor groups `2^ℕ`. We put two Hausdorff group
topologies on `Mat`:

* `t₁`, the box topology, with the open subgroups `{f | ∀ i, ∀ j < m i, f i j = 0}`
  (`m : ℕ → ℕ`) as a base at `0`;
* `t₂`, the topology in which each summand is discrete, with the open subgroups
  `{f | ∀ i < n, f i = 0}` (`n : ℕ`) as a base at `0`.

The topology `t₂` is first countable, hence sequential. The topology `t₁` is sequential: if `F`
is sequentially closed and `x ∉ F`, a recursion on the rows, using sequential compactness of
`ℕ → ℕ → ZMod 2`, produces `m` with `x + N(m)` disjoint from `F`. A sequence converging in both
topologies is eventually constant, so `{0}ᶜ` is sequentially closed in `t₁ ⊓ t₂` (the coarsest
topology finer than both), while `{0}` is not open there. Hence `t₁ ⊓ t₂` is not sequential.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1912

/-- The row-finite matrices with entries in `ZMod 2`: all but finitely many rows vanish. -/
def rowFinite : AddSubgroup (ℕ → ℕ → ZMod 2) where
  carrier := {f | ∃ n, ∀ i, n ≤ i → f i = 0}
  zero_mem' := ⟨0, fun _ _ ↦ rfl⟩
  add_mem' := by
    rintro f g ⟨a, ha⟩ ⟨b, hb⟩
    refine ⟨max a b, fun i hi ↦ ?_⟩
    simp only [Pi.add_apply, ha i (le_of_max_le_left hi), hb i (le_of_max_le_right hi), add_zero]
  neg_mem' := by
    rintro f ⟨a, ha⟩
    exact ⟨a, fun i hi ↦ by simp only [Pi.neg_apply, ha i hi, neg_zero]⟩

/-- The group of row-finite `ZMod 2`-matrices. -/
abbrev Mat : Type := rowFinite

/-- Two row-finite matrices agree on all rows from some index on. -/
theorem exists_rows_eq (f x : Mat) : ∃ n, ∀ i, n ≤ i → f.val i = x.val i := by
  obtain ⟨a, ha⟩ := f.property
  obtain ⟨b, hb⟩ := x.property
  exact ⟨max a b, fun i hi ↦ by rw [ha i (le_of_max_le_left hi), hb i (le_of_max_le_right hi)]⟩

/-! ### The box topology `t₁` -/

/-- The basic subgroup of the box topology: matrices vanishing in row `i` below column `m i`. -/
def boxNbhd (m : ℕ → ℕ) : Set Mat := {f | ∀ i, ∀ j < m i, f.val i j = 0}

/-- The filter basis of the box topology at `0`. -/
@[instance_reducible]
def boxBasis : AddGroupFilterBasis Mat :=
  addGroupFilterBasisOfComm (range boxNbhd) (range_nonempty _)
    (by
      rintro _ _ ⟨m, rfl⟩ ⟨m', rfl⟩
      refine ⟨_, ⟨fun i ↦ max (m i) (m' i), rfl⟩, fun f hf ↦ ⟨fun i j hj ↦ ?_, fun i j hj ↦ ?_⟩⟩
      · exact hf i j (lt_max_of_lt_left hj)
      · exact hf i j (lt_max_of_lt_right hj))
    (by rintro _ ⟨m, rfl⟩ i j _; rfl)
    (by
      rintro _ ⟨m, rfl⟩
      refine ⟨_, ⟨m, rfl⟩, ?_⟩
      rintro _ ⟨f, hf, g, hg, rfl⟩ i j hj
      simp only [AddSubgroup.coe_add, Pi.add_apply, hf i j hj, hg i j hj, add_zero])
    (by
      rintro _ ⟨m, rfl⟩
      refine ⟨_, ⟨m, rfl⟩, fun f hf i j hj ↦ ?_⟩
      simp only [NegMemClass.coe_neg, Pi.neg_apply, hf i j hj, neg_zero])

/-- The box topology on `Mat`. -/
@[instance_reducible]
def t₁ : TopologicalSpace Mat := boxBasis.topology

/-- The box topology is a group topology. -/
theorem isTopologicalAddGroup_t₁ : @IsTopologicalAddGroup Mat t₁ _ :=
  boxBasis.isTopologicalAddGroup

/-- Neighbourhoods of `x` in the box topology: agreement with `x` in row `i` below `m i`. -/
theorem nhds_t₁_basis (x : Mat) :
    (@nhds Mat t₁ x).HasBasis (fun _ : ℕ → ℕ ↦ True)
      (fun m ↦ {f : Mat | ∀ i, ∀ j < m i, f.val i j = x.val i j}) := by
  refine (boxBasis.nhds_hasBasis x).to_hasBasis ?_ ?_
  · rintro _ ⟨m, rfl⟩
    refine ⟨m, trivial, fun f hf ↦ ⟨f - x, fun i j hj ↦ ?_, by simp only [add_sub_cancel]⟩⟩
    simp only [AddSubgroupClass.coe_sub, Pi.sub_apply, hf i j hj, sub_self]
  · intro m _
    refine ⟨boxNbhd m, ⟨m, rfl⟩, ?_⟩
    rintro _ ⟨g, hg, rfl⟩ i j hj
    simp only [AddSubgroup.coe_add, Pi.add_apply, hg i j hj, add_zero]

/-- The box topology is Hausdorff. -/
theorem t2Space_t₁ : @T2Space Mat t₁ := by
  let := t₁
  rw [boxBasis.t2Space_iff_sInter_subset rfl]
  intro f hf
  refine Subtype.ext (funext fun i ↦ funext fun j ↦ ?_)
  exact hf _ ⟨fun _ ↦ j + 1, rfl⟩ i j (Nat.lt_succ_self j)

/-! ### The topology `t₂` making each summand discrete -/

/-- The basic subgroup of `t₂`: matrices whose first `n` rows vanish. -/
def rowNbhd (n : ℕ) : Set Mat := {f | ∀ i < n, f.val i = 0}

/-- The filter basis of `t₂` at `0`. -/
@[instance_reducible]
def rowBasis : AddGroupFilterBasis Mat :=
  addGroupFilterBasisOfComm (range rowNbhd) (range_nonempty _)
    (by
      rintro _ _ ⟨m, rfl⟩ ⟨m', rfl⟩
      refine ⟨_, ⟨max m m', rfl⟩, fun f hf ↦ ⟨fun i hi ↦ ?_, fun i hi ↦ ?_⟩⟩
      · exact hf i (lt_max_of_lt_left hi)
      · exact hf i (lt_max_of_lt_right hi))
    (by rintro _ ⟨m, rfl⟩ i _; rfl)
    (by
      rintro _ ⟨m, rfl⟩
      refine ⟨_, ⟨m, rfl⟩, ?_⟩
      rintro _ ⟨f, hf, g, hg, rfl⟩ i hi
      simp only [AddSubgroup.coe_add, Pi.add_apply, hf i hi, hg i hi, add_zero])
    (by
      rintro _ ⟨m, rfl⟩
      refine ⟨_, ⟨m, rfl⟩, fun f hf i hi ↦ ?_⟩
      simp only [NegMemClass.coe_neg, Pi.neg_apply, hf i hi, neg_zero])

/-- The topology on `Mat` making each summand discrete. -/
@[instance_reducible]
def t₂ : TopologicalSpace Mat := rowBasis.topology

/-- `t₂` is a group topology. -/
theorem isTopologicalAddGroup_t₂ : @IsTopologicalAddGroup Mat t₂ _ :=
  rowBasis.isTopologicalAddGroup

/-- Neighbourhoods of `x` in `t₂`: agreement with `x` on the first `n` rows. -/
theorem nhds_t₂_basis (x : Mat) :
    (@nhds Mat t₂ x).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ {f : Mat | ∀ i < n, f.val i = x.val i}) := by
  refine (rowBasis.nhds_hasBasis x).to_hasBasis ?_ ?_
  · rintro _ ⟨n, rfl⟩
    refine ⟨n, trivial, fun f hf ↦ ⟨f - x, fun i hi ↦ ?_, by simp only [add_sub_cancel]⟩⟩
    simp only [AddSubgroupClass.coe_sub, Pi.sub_apply, hf i hi, sub_self]
  · intro n _
    refine ⟨rowNbhd n, ⟨n, rfl⟩, ?_⟩
    rintro _ ⟨g, hg, rfl⟩ i hi
    simp only [AddSubgroup.coe_add, Pi.add_apply, hg i hi, add_zero]

/-- `t₂` is Hausdorff. -/
theorem t2Space_t₂ : @T2Space Mat t₂ := by
  let := t₂
  rw [rowBasis.t2Space_iff_sInter_subset rfl]
  intro f hf
  exact Subtype.ext (funext fun i ↦ hf _ ⟨i + 1, rfl⟩ i (Nat.lt_succ_self i))

/-- `t₂` is first countable. -/
theorem firstCountableTopology_t₂ : @FirstCountableTopology Mat t₂ :=
  @FirstCountableTopology.mk Mat t₂ fun x ↦ (nhds_t₂_basis x).isCountablyGenerated

/-- `t₂` is sequential. -/
theorem sequentialSpace_t₂ : @SequentialSpace Mat t₂ := by
  let := t₂
  have := firstCountableTopology_t₂
  infer_instance

/-! ### The box topology is sequential -/

/-- The matrices equal to `x` from row `n` on and agreeing with `x` in each row `i < n` below
column `m i`. -/
def boxCyl (x : Mat) (n : ℕ) (m : ℕ → ℕ) : Set Mat :=
  {f | (∀ i, n ≤ i → f.val i = x.val i) ∧ ∀ i < n, ∀ j < m i, f.val i j = x.val i j}

/-- The recursion step: if `F` misses `boxCyl x n m`, some bound `k` in row `n` makes `F` miss
`boxCyl x (n + 1) (update m n k)`. -/
theorem exists_step {F : Set Mat} (hF : @IsSeqClosed Mat t₁ F) {x : Mat} {n : ℕ}
    {m : ℕ → ℕ} (h : ∀ f ∈ F, f ∉ boxCyl x n m) :
    ∃ k, ∀ f ∈ F, f ∉ boxCyl x (n + 1) (update m n k) := by
  by_contra hcon
  push Not at hcon
  choose f hfF hfC using hcon
  let _ : TopologicalSpace (ZMod 2) := ⊥
  have : DiscreteTopology (ZMod 2) := ⟨rfl⟩
  obtain ⟨g, φ, hφ, hlim⟩ := CompactSpace.tendsto_subseq fun k ↦ (f k).val
  have hpt : ∀ i j, ∀ᶠ l in atTop, (f (φ l)).val i j = g i j := fun i j ↦ by
    have := tendsto_pi_nhds.1 (tendsto_pi_nhds.1 hlim i) j
    rwa [nhds_discrete, tendsto_pure] at this
  have hlimeq : ∀ i j, (∀ᶠ l in atTop, (f (φ l)).val i j = x.val i j) → g i j = x.val i j :=
    fun i j hev ↦ by
      obtain ⟨l, h1, h2⟩ := ((hpt i j).and hev).exists
      rw [← h1, h2]
  have hupper : ∀ k i, n < i → (f k).val i = x.val i := fun k i hi ↦ (hfC k).1 i hi
  have hlower : ∀ k i, i < n → ∀ j < m i, (f k).val i j = x.val i j := fun k i hi j hj ↦
    (hfC k).2 i (Nat.lt_succ_of_lt hi) j (by rwa [update_of_ne hi.ne])
  have hrow : ∀ k j, j < k → (f k).val n j = x.val n j := fun k j hj ↦
    (hfC k).2 n (Nat.lt_succ_self n) j (by rwa [update_self])
  have hgx : ∀ i, n ≤ i → g i = x.val i := by
    intro i hi
    funext j
    apply hlimeq
    rcases hi.lt_or_eq with hi | rfl
    · exact Eventually.of_forall fun l ↦ by rw [hupper _ i hi]
    · filter_upwards [hφ.tendsto_atTop.eventually_gt_atTop j] with l hl
      exact hrow _ j hl
  have hgA : g ∈ rowFinite := by
    obtain ⟨a, ha⟩ := x.property
    exact ⟨max a n, fun i hi ↦ by
      rw [hgx i (le_of_max_le_right hi), ha i (le_of_max_le_left hi)]⟩
  set G : Mat := ⟨g, hgA⟩
  have hGC : G ∈ boxCyl x n m :=
    ⟨hgx, fun i hi j hj ↦ hlimeq i j (Eventually.of_forall fun l ↦ hlower _ i hi j hj)⟩
  have hconv : Tendsto (f ∘ φ) atTop (@nhds Mat t₁ G) := by
    refine (nhds_t₁_basis G).tendsto_right_iff.2 fun m' _ ↦ ?_
    have hfin : ∀ᶠ l in atTop, ∀ i ∈ Finset.range (n + 1), ∀ j ∈ Finset.range (m' i),
        (f (φ l)).val i j = g i j := by
      simp only [eventually_all_finset]
      exact fun i _ j _ ↦ hpt i j
    filter_upwards [hfin] with l hl i j hj
    rcases le_or_gt i n with hi | hi
    · exact hl i (Finset.mem_range.2 (Nat.lt_succ_of_le hi)) j (Finset.mem_range.2 hj)
    · change (f (φ l)).val i j = g i j
      rw [hupper _ i hi, hgx i hi.le]
  exact h G (hF (fun l ↦ hfF (φ l)) hconv) hGC

/-- Iterating a choice of bounds: the `n`-th stage fixes the bounds of rows `< n`. -/
def iterBounds (K : ℕ → (ℕ → ℕ) → ℕ) : ℕ → ℕ → ℕ
  | 0 => fun _ ↦ 0
  | n + 1 => update (iterBounds K n) n (K n (iterBounds K n))

/-- Later stages of `iterBounds` do not change the bound of an earlier row. -/
theorem iterBounds_stable (K : ℕ → (ℕ → ℕ) → ℕ) {i n : ℕ} (h : i < n) :
    iterBounds K n i = iterBounds K (i + 1) i := by
  induction n with
  | zero => exact absurd h (Nat.not_lt_zero _)
  | succ n ih =>
    rcases (Nat.lt_succ_iff.1 h).lt_or_eq with h' | rfl
    · rw [iterBounds, update_of_ne h'.ne, ih h']
    · rfl

/-- In the box topology, a point outside a sequentially closed set has a basic neighbourhood
missing it. -/
theorem exists_nhds_disjoint {F : Set Mat} (hF : @IsSeqClosed Mat t₁ F) {x : Mat}
    (hx : x ∉ F) : ∃ m : ℕ → ℕ, ∀ f ∈ F, ¬ ∀ i, ∀ j < m i, f.val i j = x.val i j := by
  have key : ∀ (n : ℕ) (m : ℕ → ℕ), (∀ f ∈ F, f ∉ boxCyl x n m) →
      ∃ k, ∀ f ∈ F, f ∉ boxCyl x (n + 1) (update m n k) := fun _ _ h ↦ exists_step hF h
  choose! K hK using key
  have hinv : ∀ n, ∀ f ∈ F, f ∉ boxCyl x n (iterBounds K n) := by
    intro n
    induction n with
    | zero =>
      intro f hf hfC
      have : f = x := Subtype.ext (funext fun i ↦ hfC.1 i (Nat.zero_le i))
      exact hx (this ▸ hf)
    | succ n ih => exact hK n _ ih
  refine ⟨fun i ↦ iterBounds K (i + 1) i, fun f hf hagr ↦ ?_⟩
  obtain ⟨N, hN⟩ := exists_rows_eq f x
  refine hinv N f hf ⟨hN, fun i hi j hj ↦ hagr i j ?_⟩
  rwa [iterBounds_stable K hi] at hj

/-- The box topology is sequential. -/
theorem sequentialSpace_t₁ : @SequentialSpace Mat t₁ := by
  let := t₁
  refine ⟨fun F hF ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨m, hm⟩ := exists_nhds_disjoint hF hx
  exact (nhds_t₁_basis x).mem_iff.2 ⟨m, trivial, fun f hf hfF ↦ hm f hfF hf⟩

/-! ### The join is not sequential -/

/-- A sequence converging to `x` in both topologies is eventually equal to `x`. -/
theorem eventually_eq_of_tendsto {s : ℕ → Mat} {x : Mat}
    (h₁ : Tendsto s atTop (@nhds Mat t₁ x)) (h₂ : Tendsto s atTop (@nhds Mat t₂ x)) :
    ∀ᶠ k in atTop, s k = x := by
  have hC : ∃ n, ∀ᶠ k in atTop, ∀ i, n ≤ i → (s k).val i = x.val i := by
    by_contra hne
    push Not at hne
    have hex : ∀ K, ∃ k, K ≤ k ∧ ∃ i, K ≤ i ∧ ∃ j, (s k).val i j ≠ x.val i j := by
      intro K
      obtain ⟨k, hk, i, hi, hne'⟩ := frequently_atTop.1 (hne K) K
      obtain ⟨j, hj⟩ := Function.ne_iff.1 hne'
      exact ⟨k, hk, i, hi, j, hj⟩
    choose kk hkk ρ hρ c hc using hex
    let m : ℕ → ℕ := fun r ↦ (Finset.range (r + 1)).sup fun K ↦ if ρ K = r then c K + 1 else 0
    obtain ⟨K₀, hK₀⟩ := eventually_atTop.1 ((nhds_t₁_basis x).tendsto_right_iff.1 h₁ m trivial)
    refine hc K₀ (hK₀ (kk K₀) (hkk K₀) (ρ K₀) (c K₀) ?_)
    have hle : (if ρ K₀ = ρ K₀ then c K₀ + 1 else 0) ≤ m (ρ K₀) :=
      Finset.le_sup (f := fun K ↦ if ρ K = ρ K₀ then c K + 1 else 0)
        (Finset.mem_range.2 (Nat.lt_succ_of_le (hρ K₀)))
    exact lt_of_lt_of_le (by simp only [↓reduceIte, lt_add_iff_pos_right, Order.lt_one_iff]) hle
  obtain ⟨n, hn⟩ := hC
  filter_upwards [hn, (nhds_t₂_basis x).tendsto_right_iff.1 h₂ n trivial] with k hk hk'
  refine Subtype.ext (funext fun i ↦ ?_)
  rcases lt_or_ge i n with hi | hi
  · exact hk' i hi
  · exact hk i hi

/-- `{0}` is not open in the join `t₁ ⊓ t₂`. -/
theorem not_isOpen_singleton_zero : ¬ @IsOpen Mat (t₁ ⊓ t₂) {0} := by
  intro hopen
  have hmem := @IsOpen.mem_nhds Mat (t₁ ⊓ t₂) _ _ hopen rfl
  rw [@_root_.nhds_inf Mat t₁ t₂, ((nhds_t₁_basis 0).inf (nhds_t₂_basis 0)).mem_iff] at hmem
  obtain ⟨⟨m, n⟩, -, hsub⟩ := hmem
  have hδ : (fun i j ↦ if i = n ∧ j = m n then (1 : ZMod 2) else 0) ∈ rowFinite :=
    ⟨n + 1, fun i hi ↦ funext fun j ↦ ite_eq_right fun h ↦ by omega⟩
  have h0 := @hsub ⟨_, hδ⟩ ⟨fun i j hj ↦ ?_, fun i hi ↦ ?_⟩
  · have := congrArg (fun f : Mat ↦ f.val n (m n)) h0
    simp only [and_self, ↓reduceIte, ZeroMemClass.coe_zero, Pi.zero_apply, one_ne_zero] at this
  · change (if i = n ∧ j = m n then (1 : ZMod 2) else 0) = 0
    refine ite_eq_right fun h ↦ ?_
    rw [h.1, h.2] at hj
    exact lt_irrefl _ hj
  · funext j
    change (if i = n ∧ j = m n then (1 : ZMod 2) else 0) = 0
    exact ite_eq_right fun h ↦ by omega

/-- The join `t₁ ⊓ t₂` of the two sequential group topologies is not sequential. -/
theorem not_sequentialSpace_inf : ¬ @SequentialSpace Mat (t₁ ⊓ t₂) := by
  intro hseq
  refine not_isOpen_singleton_zero ?_
  rw [← @isClosed_compl_iff]
  refine @SequentialSpace.isClosed_of_seq Mat (t₁ ⊓ t₂) hseq _ ?_
  intro s p hs hlim
  rw [@_root_.nhds_inf Mat t₁ t₂, tendsto_inf] at hlim
  obtain ⟨k, hk⟩ := (eventually_eq_of_tendsto hlim.1 hlim.2).exists
  exact hk ▸ hs k

end TopologyByExample.OpenProblems.Solutions.TbeOp1912

end

end _Consolidated_006

-- Source: TbeOp2156/Cubic.lean
section _Consolidated_007

/-!
# Polynomial identities at the cubic Bernoulli parameter

An integral polynomial identity at the parameter transfers to every root of the cubic,
including its root modulo five.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Polynomial

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2156

/-- The cubic polynomial defining the parameter in Mauldin's question. -/
@[expose] noncomputable def cubic : ℤ[X] := X ^ 3 + X ^ 2 - 1

private theorem cubic_monic : cubic.Monic := by
  unfold cubic
  monicity <;> decide

private theorem cubic_natDegree : cubic.natDegree = 3 := by
  unfold cubic
  compute_degree!

private theorem cubic_irreducible : Irreducible cubic := by
  apply (cubic_monic.irreducible_iff_roots_eq_zero_of_degree_le_three
    (by rw [cubic_natDegree]; decide) (by rw [cubic_natDegree])).mpr
  rw [roots_eq_zero_iff_not_isRoot cubic_monic.ne_zero]
  intro k h
  have h₁ : k ^ 2 * (k + 1) = 1 := by
    simp only [cubic, IsRoot, eval_sub, eval_add, eval_pow, eval_X, eval_one] at h
    linarith only [h, show k ^ 2 * (k + 1) = k ^ 3 + k ^ 2 by ring]
  rcases lt_trichotomy k 0 with hneg | rfl | hpos
  · have := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg k) (show k + 1 ≤ 0 by omega)
    omega
  · norm_num at h₁
  · have := mul_le_mul_of_nonneg_right (show 1 ≤ k + 1 by omega) (sq_nonneg k)
    nlinarith [sq_nonneg (k - 1)]

/-- Every integral polynomial identity at the real parameter holds at every root of its cubic. -/
theorem transfer_zero {r : ℝ} (hr : r ^ 3 + r ^ 2 - 1 = 0) {p : ℤ[X]}
    (hp : aeval r p = 0) {A : Type*} [CommRing A] (x : A)
    (hx : x ^ 3 + x ^ 2 - 1 = 0) : aeval x p = 0 := by
  have he : aeval r cubic = 0 := by simpa only [cubic, aeval_sub, map_add, map_pow, aeval_X,
      map_one] using hr
  have hi : IsIntegral ℤ r := ⟨cubic, cubic_monic, he⟩
  obtain ⟨q, hq⟩ := minpoly.isIntegrallyClosed_dvd hi he
  have hqu : IsUnit q := (cubic_irreducible.isUnit_or_isUnit hq).resolve_left
    (minpoly.not_isUnit ℤ r)
  have hd : cubic ∣ p := by
    rw [hq]
    exact (associated_mul_unit_right _ _ hqu).dvd_iff_dvd_left.mp
      (minpoly.isIntegrallyClosed_dvd hi hp)
  obtain ⟨v, rfl⟩ := hd
  simp only [cubic, map_mul, aeval_sub, map_add, map_pow, aeval_X, map_one, hx, zero_mul]

end TopologyByExample.OpenProblems.Solutions.TbeOp2156

end

end _Consolidated_007

-- Source: TbeOp2849/Limit.lean
section _Consolidated_008

/-!
# A Fraïssé limit of finite `ℕ`-valued submeasures: the construction

We build a submeasure `ρ` on the finite subsets of `ℕ`, with natural-number values, which has the
one-point extension property: whenever a finite set `a` and values `w B` for the sets `B ∪ {z}`
(`B ⊆ a`, `z` a new point) describe a submeasure on `a ∪ {z}` extending `ρ` on `a`, some
`l ∉ a` realises them, `ρ (B ∪ {l}) = w B` for all `B ⊆ a`.

The submeasure is the union of a chain of submeasures `stage n` on the initial segments
`{0, …, n - 1}`. At step `n` the new point `n` is attached by the amalgamation
`ν X = min {μ Y + ψ Z : X ⊆ Y ∪ Z}` of the submeasure `μ` built so far and a one-point extension
`ψ` of `μ` on a subset of the segment; the extensions to be realised are enumerated so that
each is considered at infinitely many steps.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2849

/-- `μ` is a submeasure on the subsets of the finite set `S`. -/
def IsSubmeasureOn (S : Finset ℕ) (μ : Finset ℕ → ℕ) : Prop :=
  μ ∅ = 0 ∧ (∀ A B, A ⊆ B → B ⊆ S → μ A ≤ μ B) ∧
    (∀ A B, A ⊆ S → B ⊆ S → μ (A ∪ B) ≤ μ A + μ B)

lemma IsSubmeasureOn.congr {S : Finset ℕ} {μ ν : Finset ℕ → ℕ} (h : IsSubmeasureOn S μ)
    (hμν : ∀ C ⊆ S, μ C = ν C) : IsSubmeasureOn S ν := by
  obtain ⟨h0, hm, hs⟩ := h
  refine ⟨(hμν ∅ (empty_subset _)) ▸ h0, fun A B hAB hB => ?_, fun A B hA hB => ?_⟩
  · rw [← hμν A (hAB.trans hB), ← hμν B hB]
    exact hm A B hAB hB
  · rw [← hμν _ (union_subset hA hB), ← hμν A hA, ← hμν B hB]
    exact hs A B hA hB

/-- The amalgamation of a submeasure `μ` on the subsets of `M` with a submeasure `ψ` on the subsets
of `S`: the least value of `μ Y + ψ Z` over covers `X ⊆ Y ∪ Z` with `Y ⊆ M`, `Z ⊆ S`. -/
noncomputable def amalg (M S : Finset ℕ) (μ ψ : Finset ℕ → ℕ) (X : Finset ℕ) : ℕ :=
  sInf {k | ∃ Y ⊆ M, ∃ Z ⊆ S, X ⊆ Y ∪ Z ∧ k = μ Y + ψ Z}

lemma amalg_le {M S : Finset ℕ} {μ ψ : Finset ℕ → ℕ} {X Y Z : Finset ℕ} (hY : Y ⊆ M)
    (hZ : Z ⊆ S) (hX : X ⊆ Y ∪ Z) : amalg M S μ ψ X ≤ μ Y + ψ Z :=
  Nat.sInf_le ⟨Y, hY, Z, hZ, hX, rfl⟩

lemma exists_amalg_eq {M S : Finset ℕ} (μ ψ : Finset ℕ → ℕ) {X : Finset ℕ} (hX : X ⊆ M ∪ S) :
    ∃ Y ⊆ M, ∃ Z ⊆ S, X ⊆ Y ∪ Z ∧ amalg M S μ ψ X = μ Y + ψ Z :=
  Nat.sInf_mem (s := {k | ∃ Y ⊆ M, ∃ Z ⊆ S, X ⊆ Y ∪ Z ∧ k = μ Y + ψ Z})
    ⟨_, X ∩ M, inter_subset_right, X ∩ S, inter_subset_right, fun x hx => by
      rcases mem_union.1 (hX hx) with h | h
      · exact mem_union_left _ (mem_inter.2 ⟨hx, h⟩)
      · exact mem_union_right _ (mem_inter.2 ⟨hx, h⟩), rfl⟩

lemma amalg_comm (M S : Finset ℕ) (μ ψ : Finset ℕ → ℕ) :
    amalg M S μ ψ = amalg S M ψ μ := by
  funext X
  unfold amalg
  congr 1
  ext k
  constructor
  · rintro ⟨Y, hY, Z, hZ, hX, rfl⟩
    exact ⟨Z, hZ, Y, hY, union_comm Y Z ▸ hX, add_comm _ _⟩
  · rintro ⟨Y, hY, Z, hZ, hX, rfl⟩
    exact ⟨Z, hZ, Y, hY, union_comm Y Z ▸ hX, add_comm _ _⟩

/-- Two functions agree on the subsets of `M ∩ S`. -/
def AgreeOn (M S : Finset ℕ) (μ ψ : Finset ℕ → ℕ) : Prop :=
  ∀ C, C ⊆ M → C ⊆ S → μ C = ψ C

lemma amalg_eq_left {M S : Finset ℕ} {μ ψ : Finset ℕ → ℕ} (hμ : IsSubmeasureOn M μ)
    (hψ : IsSubmeasureOn S ψ) (h : AgreeOn M S μ ψ) {X : Finset ℕ} (hX : X ⊆ M) :
    amalg M S μ ψ X = μ X := by
  apply le_antisymm
  · simpa [hψ.1] using amalg_le (μ := μ) (ψ := ψ) hX (empty_subset S) (by simp)
  · obtain ⟨Y, hY, Z, hZ, hXYZ, he⟩ := exists_amalg_eq μ ψ (hX.trans subset_union_left)
    rw [he]
    have h1 : X ⊆ Y ∪ (Z ∩ M) := fun x hx => by
      rcases mem_union.1 (hXYZ hx) with h' | h'
      · exact mem_union_left _ h'
      · exact mem_union_right _ (mem_inter.2 ⟨h', hX hx⟩)
    have hZM : Z ∩ M ⊆ M := inter_subset_right
    calc μ X ≤ μ (Y ∪ (Z ∩ M)) := hμ.2.1 _ _ h1 (union_subset hY hZM)
      _ ≤ μ Y + μ (Z ∩ M) := hμ.2.2 _ _ hY hZM
      _ = μ Y + ψ (Z ∩ M) := by rw [h _ hZM (inter_subset_left.trans hZ)]
      _ ≤ μ Y + ψ Z := by
        gcongr
        exact hψ.2.1 _ _ inter_subset_left hZ

lemma amalg_eq_right {M S : Finset ℕ} {μ ψ : Finset ℕ → ℕ} (hμ : IsSubmeasureOn M μ)
    (hψ : IsSubmeasureOn S ψ) (h : AgreeOn M S μ ψ) {X : Finset ℕ} (hX : X ⊆ S) :
    amalg M S μ ψ X = ψ X := by
  rw [amalg_comm]
  exact amalg_eq_left hψ hμ (fun C h1 h2 => (h C h2 h1).symm) hX

lemma amalg_isSubmeasureOn {M S : Finset ℕ} {μ ψ : Finset ℕ → ℕ} (hμ : IsSubmeasureOn M μ)
    (hψ : IsSubmeasureOn S ψ) : IsSubmeasureOn (M ∪ S) (amalg M S μ ψ) := by
  refine ⟨?_, fun A B hAB hB => ?_, fun A B hA hB => ?_⟩
  · have := amalg_le (μ := μ) (ψ := ψ) (X := ∅) (empty_subset M) (empty_subset S) (by simp)
    rw [hμ.1, hψ.1] at this
    omega
  · obtain ⟨Y, hY, Z, hZ, hXYZ, he⟩ := exists_amalg_eq μ ψ hB
    rw [he]
    exact amalg_le hY hZ (hAB.trans hXYZ)
  · obtain ⟨Y, hY, Z, hZ, hXYZ, he⟩ := exists_amalg_eq μ ψ hA
    obtain ⟨Y', hY', Z', hZ', hXYZ', he'⟩ := exists_amalg_eq μ ψ hB
    rw [he, he']
    calc amalg M S μ ψ (A ∪ B) ≤ μ (Y ∪ Y') + ψ (Z ∪ Z') :=
          amalg_le (union_subset hY hY') (union_subset hZ hZ') (by
            intro x hx
            rcases mem_union.1 hx with h | h
            · rcases mem_union.1 (hXYZ h) with h' | h' <;> simp [h']
            · rcases mem_union.1 (hXYZ' h) with h' | h' <;> simp [h'])
      _ ≤ (μ Y + μ Y') + (ψ Z + ψ Z') := add_le_add (hμ.2.2 _ _ hY hY') (hψ.2.2 _ _ hZ hZ')
      _ = μ Y + ψ Z + (μ Y' + ψ Z') := by omega

/-- The one-point extension of `μ` by a point `z` with prescribed values `w B` on the sets
`insert z B`. -/
def extendBy (μ : Finset ℕ → ℕ) (z : ℕ) (w : Finset ℕ → ℕ) (C : Finset ℕ) : ℕ :=
  if z ∈ C then w (C.erase z) else μ C

/-- Read a function on finite sets off a finite table of pairs. -/
def wOf (g : Finset (Finset ℕ × ℕ)) (B : Finset ℕ) : ℕ :=
  (g.filter (fun p => p.1 = B)).sup Prod.snd

lemma wOf_table (a : Finset ℕ) (w : Finset ℕ → ℕ) {B : Finset ℕ} (hB : B ⊆ a) :
    wOf (a.powerset.image fun B => (B, w B)) B = w B := by
  unfold wOf
  have : ((a.powerset.image fun B => (B, w B)).filter fun p => p.1 = B) = {(B, w B)} := by
    ext ⟨C, k⟩
    simp only [mem_filter, mem_image, mem_powerset, Prod.mk.injEq, mem_singleton]
    constructor
    · rintro ⟨⟨D, -, rfl, rfl⟩, rfl⟩
      exact ⟨rfl, rfl⟩
    · rintro ⟨rfl, rfl⟩
      exact ⟨⟨C, hB, rfl, rfl⟩, rfl⟩
  rw [this, sup_singleton]

/-- The data of a one-point extension task: a finite set `a` and a table of values. -/
abbrev Task : Type := Finset ℕ × Finset (Finset ℕ × ℕ)

/-- An enumeration of all tasks. -/
noncomputable def task : ℕ → Task := Classical.choose (exists_surjective_nat Task)

lemma task_surjective : Function.Surjective task :=
  Classical.choose_spec (exists_surjective_nat Task)

/-- A task is usable at step `n` for the current submeasure `μ`. -/
def Valid (μ : Finset ℕ → ℕ) (n : ℕ) (t : Task) : Prop :=
  t.1 ⊆ range n ∧ IsSubmeasureOn (insert n t.1) (extendBy μ n (wOf t.2))

open Classical in
/-- The task used at step `n`: the enumerated one if usable, otherwise a trivial one. -/
noncomputable def stepTask (μ : Finset ℕ → ℕ) (n : ℕ) : Task :=
  if Valid μ n (task n.unpair.1) then task n.unpair.1 else (∅, ∅)

/-- The chain of submeasures on the initial segments. -/
noncomputable def stage : ℕ → Finset ℕ → ℕ
  | 0 => fun _ => 0
  | n + 1 => amalg (range n) (insert n (stepTask (stage n) n).1) (stage n)
      (extendBy (stage n) n (wOf (stepTask (stage n) n).2))

lemma valid_trivial (μ : Finset ℕ → ℕ) (hμ : μ ∅ = 0) (n : ℕ) : Valid μ n (∅, ∅) := by
  refine ⟨empty_subset _, ?_⟩
  have h0 : ∀ C ⊆ insert n (∅ : Finset ℕ), extendBy μ n (wOf ∅) C = 0 := by
    intro C hC
    unfold extendBy
    split_ifs with h
    · simp only [wOf, filter_empty, sup_empty, Nat.bot_eq_zero]
    · have : C = ∅ := by
        refine eq_empty_of_forall_notMem fun x hx => h ?_
        have := hC hx
        rw [insert_empty, mem_singleton] at this
        exact this ▸ hx
      rw [this, hμ]
  refine ⟨h0 _ (empty_subset _), fun A B hAB hB => ?_, fun A B hA hB => ?_⟩
  · rw [h0 B hB]
    exact (h0 A (hAB.trans hB)).le
  · rw [h0 _ (union_subset hA hB)]
    exact Nat.zero_le _

lemma stepTask_valid (μ : Finset ℕ → ℕ) (hμ : μ ∅ = 0) (n : ℕ) :
    Valid μ n (stepTask μ n) := by
  unfold stepTask
  split_ifs with h
  · exact h
  · exact valid_trivial μ hμ n

lemma stage_spec (n : ℕ) : IsSubmeasureOn (range n) (stage n) := by
  induction n with
  | zero =>
    refine ⟨rfl, fun _ _ _ _ => le_rfl, fun _ _ _ _ => Nat.zero_le _⟩
  | succ n ih =>
    have hv := stepTask_valid (stage n) ih.1 n
    have := amalg_isSubmeasureOn ih hv.2
    have hr : range n ∪ insert n (stepTask (stage n) n).1 = range (n + 1) := by
      rw [range_add_one]
      ext x
      simp only [mem_union, mem_insert]
      constructor
      · rintro (h | h | h)
        · exact Or.inr h
        · exact Or.inl h
        · exact Or.inr (hv.1 h)
      · rintro (h | h)
        · exact Or.inr (Or.inl h)
        · exact Or.inl h
    rw [hr] at this
    exact this

lemma agree_step (n : ℕ) (t : Task) :
    AgreeOn (range n) (insert n t.1) (stage n) (extendBy (stage n) n (wOf t.2)) := by
  intro C hC _
  have : n ∉ C := fun h => by simpa only [mem_range, lt_self_iff_false] using hC h
  simp only [extendBy, this, ↓reduceIte]

lemma stage_succ_eq {n : ℕ} {X : Finset ℕ} (hX : X ⊆ range n) :
    stage (n + 1) X = stage n X := by
  have hv := stepTask_valid (stage n) (stage_spec n).1 n
  exact amalg_eq_left (stage_spec n) hv.2 (agree_step n _) hX

lemma stage_eq_of_le {n m : ℕ} (hnm : n ≤ m) {X : Finset ℕ} (hX : X ⊆ range n) :
    stage m X = stage n X := by
  induction m, hnm using Nat.le_induction with
  | base => rfl
  | succ m hnm ih =>
    rw [stage_succ_eq (hX.trans (range_subset_range.2 hnm)), ih]

lemma stage_succ_insert {n : ℕ} {B : Finset ℕ} (hB : B ⊆ (stepTask (stage n) n).1) :
    stage (n + 1) (insert n B) = wOf (stepTask (stage n) n).2 B := by
  have hv := stepTask_valid (stage n) (stage_spec n).1 n
  have hnB : n ∉ B := fun h => by simpa only [mem_range, lt_self_iff_false] using hv.1 (hB h)
  rw [stage, amalg_eq_right (stage_spec n) hv.2 (agree_step n _) (insert_subset_insert n hB)]
  simp only [extendBy, mem_insert, true_or, ↓reduceIte, erase_insert hnB]

/-- The universal submeasure: the union of the chain `stage`. -/
noncomputable def univSubmeasure (X : Finset ℕ) : ℕ :=
  stage (X.sup id + 1) X

lemma subset_range_sup (X : Finset ℕ) : X ⊆ range (X.sup id + 1) := fun _ hx =>
  mem_range.2 (Nat.lt_succ_of_le (le_sup (f := id) hx))

lemma univSubmeasure_eq {n : ℕ} {X : Finset ℕ} (hX : X ⊆ range n) :
    univSubmeasure X = stage n X := by
  unfold univSubmeasure
  rcases le_total n (X.sup id + 1) with h | h
  · exact stage_eq_of_le h hX
  · exact (stage_eq_of_le h (subset_range_sup X)).symm

lemma exists_subset_range (X : Finset ℕ) : ∃ n, X ⊆ range n := ⟨_, subset_range_sup X⟩

theorem univSubmeasure_empty : univSubmeasure ∅ = 0 := by
  rw [univSubmeasure_eq (n := 0) (empty_subset _)]
  rfl

theorem univSubmeasure_mono {A B : Finset ℕ} (h : A ⊆ B) :
    univSubmeasure A ≤ univSubmeasure B := by
  obtain ⟨n, hn⟩ := exists_subset_range B
  rw [univSubmeasure_eq hn, univSubmeasure_eq (h.trans hn)]
  exact (stage_spec n).2.1 _ _ h hn

theorem univSubmeasure_union (A B : Finset ℕ) :
    univSubmeasure (A ∪ B) ≤ univSubmeasure A + univSubmeasure B := by
  obtain ⟨n, hn⟩ := exists_subset_range (A ∪ B)
  rw [univSubmeasure_eq hn, univSubmeasure_eq (subset_union_left.trans hn),
    univSubmeasure_eq (subset_union_right.trans hn)]
  exact (stage_spec n).2.2 _ _ (subset_union_left.trans hn) (subset_union_right.trans hn)

/-- The values `w` describe a one-point extension of `ρ` on `a`: for any new point `z`, the
extension of `ρ` by `z` with values `w` is a submeasure on `a ∪ {z}`. -/
def ExtOK (ρ : Finset ℕ → ℕ) (a : Finset ℕ) (w : Finset ℕ → ℕ) : Prop :=
  ∀ z ∉ a, IsSubmeasureOn (insert z a) (extendBy ρ z w)

/-- The one-point extension property of the universal submeasure. -/
theorem univSubmeasure_extension (a : Finset ℕ) (w : Finset ℕ → ℕ)
    (hw : ExtOK univSubmeasure a w) :
    ∃ l ∉ a, ∀ B ⊆ a, univSubmeasure (insert l B) = w B := by
  obtain ⟨k, hk⟩ := task_surjective (a, a.powerset.image fun B => (B, w B))
  set n := Nat.pair k (a.sup id + 1) with hn
  have hna : a ⊆ range n := (subset_range_sup a).trans
    (range_subset_range.2 (Nat.right_le_pair _ _))
  have hnot : n ∉ a := fun h => by simpa only [mem_range, lt_self_iff_false] using hna h
  have htask : task n.unpair.1 = (a, a.powerset.image fun B => (B, w B)) := by
    rw [hn, Nat.unpair_pair, hk]
  have hvalid : Valid (stage n) n (task n.unpair.1) := by
    rw [htask]
    refine ⟨hna, (hw n hnot).congr fun C hC => ?_⟩
    unfold extendBy
    split_ifs with h
    · have : C.erase n ⊆ a := fun x hx => by
        obtain ⟨hxn, hxC⟩ := mem_erase.1 hx
        rcases mem_insert.1 (hC hxC) with h' | h'
        · exact absurd h' hxn
        · exact h'
      exact (wOf_table a w this).symm
    · have : C ⊆ a := fun x hx => by
        rcases mem_insert.1 (hC hx) with h' | h'
        · exact absurd (h' ▸ hx) h
        · exact h'
      exact univSubmeasure_eq (this.trans hna)
  have hst : stepTask (stage n) n = (a, a.powerset.image fun B => (B, w B)) := by
    unfold stepTask
    exact (ite_eq_left_of_eq_true _ _ (eq_true hvalid)).trans htask
  refine ⟨n, hnot, fun B hB => ?_⟩
  have hsub : insert n B ⊆ range (n + 1) := by
    rw [range_add_one]
    exact insert_subset_insert n (hB.trans hna)
  rw [univSubmeasure_eq hsub, stage_succ_insert (hst ▸ hB), hst]
  exact wOf_table a w hB

end TopologyByExample.OpenProblems.Solutions.TbeOp2849

end

end _Consolidated_008

-- Source: TbeOp2872/LongOrder.lean
section _Consolidated_009

/-!
# A transitive linear order with different cofinality and coinitiality

The lexicographic sum of copies of the rationals along the countable ordinals has countable
initial segments, and each countable subset is bounded above.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2872

private abbrev Long := OmegaOne ×ₗ ℚ

private lemma count_initial (b : Long) : Countable (Iio b) := by
  have := (OmegaOne.countable_Iic (ofLex b).1).to_subtype
  let f (x : Iio b) : (Iic (ofLex b).1) × ℚ :=
    (⟨(ofLex x.val).1, Prod.Lex.monotone_fst_ofLex x.prop.le⟩, (ofLex x.val).2)
  apply Function.Injective.countable (f := f)
  intro x y h
  apply Subtype.ext
  have h₂ := congrArg (fun z : (Iic (ofLex b).1) × ℚ => z.2) h
  exact ofLex.injective (Prod.ext (congrArg (fun z => z.1.val) h) h₂)

private def extendInitial {A : Type*} [LinearOrder A] (b : A) (e : Iio b ≃o Iio b) :
    A ≃o A := by
  classical
  let f := Equiv.Perm.ofSubtype e.toEquiv
  refine StrictMono.orderIsoOfRightInverse f ?_ f.symm f.apply_symm_apply
  intro x y h
  dsimp only [f]
  by_cases hx : x ∈ Iio b
  · rw [Equiv.Perm.ofSubtype_apply_of_mem _ hx]
    by_cases hy : y ∈ Iio b
    · rw [Equiv.Perm.ofSubtype_apply_of_mem _ hy]
      exact e.strictMono h
    · rw [Equiv.Perm.ofSubtype_apply_of_not_mem _ hy]
      exact (e ⟨x, hx⟩).prop.trans_le (not_lt.mp hy)
  · have hy : y ∉ Iio b := fun hy => hx (h.trans hy)
    rw [Equiv.Perm.ofSubtype_apply_of_not_mem _ hx, Equiv.Perm.ofSubtype_apply_of_not_mem _ hy]
    exact h

private lemma long_transitive (x y : Long) : ∃ e : Long ≃o Long, e x = y := by
  classical
  obtain ⟨b, hb⟩ := exists_gt (max x y)
  have hx : x ∈ Iio b := (le_max_left ..).trans_lt hb
  have hy : y ∈ Iio b := (le_max_right ..).trans_lt hb
  have := count_initial b
  have : Nonempty (Iio b) := ⟨⟨x, hx⟩⟩
  let i := (Order.iso_of_countable_dense (Iio b) ℚ).some
  let v := i ⟨y, hy⟩ - i ⟨x, hx⟩
  let e := i.trans ((OrderIso.addRight v).trans i.symm)
  refine ⟨extendInitial b e, ?_⟩
  change Equiv.Perm.ofSubtype e.toEquiv x = y
  rw [Equiv.Perm.ofSubtype_apply_of_mem _ hx]
  have he : e ⟨x, hx⟩ = ⟨y, hy⟩ := by
    apply i.injective
    simp only [OrderIso.trans_apply, OrderIso.addRight_apply, add_sub_cancel,
        OrderIso.symm_apply_apply, e, v]
  exact congrArg Subtype.val he

/-- A point-transitive linear order with a countable coinitial subset in which every
countable subset is strictly bounded above. -/
theorem exists_asymmetric_order :
    ∃ (L : Type) (_ : LinearOrder L), Nonempty L ∧
      (∀ x y : L, ∃ e : L ≃o L, e x = y) ∧
      (∃ C : Set L, C.Countable ∧ ∀ x : L, ∃ c ∈ C, c ≤ x) ∧
      ∀ S : Set L, S.Countable → ∃ x : L, ∀ s ∈ S, s < x := by
  refine ⟨Long, inferInstance, inferInstance, long_transitive, ?_, ?_⟩
  · let f (q : ℚ) : Long := toLex (⊥, q)
    refine ⟨range f, countable_range _, fun x => ⟨f (ofLex x).2, mem_range_self _, ?_⟩⟩
    exact Prod.Lex.toLex_le_toLex'.mpr ⟨bot_le, fun _ => le_rfl⟩
  · intro S hS
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hS.image fun x => (ofLex x).1)
    obtain ⟨b, hb⟩ := exists_gt a
    exact ⟨toLex (b, 0), fun s hs => Prod.Lex.lt_iff.mpr <|
      Or.inl ((ha (mem_image_of_mem _ hs)).trans_lt hb)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2872

end

end _Consolidated_009

-- Source: TbeOp3116/Dugundji.lean
section _Consolidated_010

/-!
# Dugundji extension theorem (normed-space values)

Let `A` be a closed subset of a metrizable space `M` and let `g : A → E` be a continuous map into
a real normed space. Then `g` extends to a continuous map `M → E`.

The proof is the standard one. Fix a compatible metric on `M` and put `U = Aᶜ`. For a point `i`
of `U` let `r i` be its (positive) distance to `A`. The balls of radius `r i / 4` about the points
of `U` cover `U`, and `U`, being a metric space, is paracompact and normal, so it carries a
partition of unity `ρ` subordinate to this cover. For each `i` choose a point `a i ∈ A` with
`dist i (a i) < 2 r i`, and define the extension off `A` by `y ↦ ∑ ρ i y • g (a i)`. This is
continuous on the open set `U`. At a point `x ∈ A`, any index `i` with `ρ i y ≠ 0` satisfies
`dist (a i) x < 4 dist y x`, so near `x` the extension is a convex combination of values of `g`
at points of `A` close to `x`, hence close to `g x`.

## Main results

* `exists_continuous_extension_of_isClosed_of_metricSpace`: the theorem for a metric space.
* `exists_continuous_extension_of_isClosed`: the theorem for a metrizable space.

## References

* J. Dugundji, *An extension of Tietze's theorem*, Pacific J. Math. 1 (1951), 353–367. (The
  standard proof is formalized here; the paper itself was not consulted for this file.)

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3116

private theorem exists_extension_of_nonempty {M E : Type*} [MetricSpace M]
    [NormedAddCommGroup E] [NormedSpace ℝ E] {A : Set M} (hA : IsClosed A) (hne : A.Nonempty)
    (g : A → E) (hg : Continuous g) : ∃ G : M → E, Continuous G ∧ ∀ a : A, G a = g a := by
  classical
  have hUo : IsOpen (Aᶜ : Set M) := hA.isOpen_compl
  have hr : ∀ i : ↥(Aᶜ : Set M), 0 < infDist (i : M) A := fun i =>
    (hA.notMem_iff_infDist_pos hne).1 i.property
  let V : ↥(Aᶜ : Set M) → Set ↥(Aᶜ : Set M) :=
    fun i => {y | dist (y : M) i < infDist (i : M) A / 4}
  have hVo : ∀ i, IsOpen (V i) := fun i =>
    isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const
  have hcov : (univ : Set ↥(Aᶜ : Set M)) ⊆ ⋃ i, V i := fun y _ =>
    mem_iUnion.2 ⟨y, by simp [V, hr y]⟩
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ V hVo hcov
  have ha : ∀ i : ↥(Aᶜ : Set M), ∃ a ∈ A, dist (i : M) a < 2 * infDist (i : M) A := fun i =>
    (infDist_lt_iff hne).1 (by linarith [hr i])
  choose a haA hadist using ha
  let F : ↥(Aᶜ : Set M) → E := fun y => ∑ᶠ i, ρ i y • g ⟨a i, haA i⟩
  have hF : Continuous F := ρ.continuous_finsum_smul fun _ _ _ => continuousAt_const
  let G : M → E := fun x => if h : x ∈ A then g ⟨x, h⟩ else F ⟨x, h⟩
  refine ⟨G, ?_, fun x => by simp only [x.property, ↓reduceDIte, Subtype.coe_eta, G]⟩
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hx : x ∈ A
  · rw [Metric.continuousAt_iff]
    intro ε hε
    obtain ⟨δ, hδ, hδg⟩ := Metric.continuous_iff.1 hg ⟨x, hx⟩ (ε / 2) (half_pos hε)
    refine ⟨δ / 4, by positivity, ?_⟩
    intro y hy
    have hGx : G x = g ⟨x, hx⟩ := dite_eq_left hx
    rw [hGx]
    by_cases hyA : y ∈ A
    · have hGy : G y = g ⟨y, hyA⟩ := dite_eq_left hyA
      rw [hGy]
      refine (hδg ⟨y, hyA⟩ ?_).trans (half_lt_self hε)
      rw [Subtype.dist_eq]
      linarith [dist_nonneg (x := y) (y := x)]
    · have hGy : G y = F ⟨y, hyA⟩ := dite_eq_right hyA
      rw [hGy]
      refine lt_of_le_of_lt ?_ (half_lt_self hε)
      set y' : ↥(Aᶜ : Set M) := ⟨y, hyA⟩ with hy'
      have hfin := ρ.locallyFinite.point_finite y'
      have hsubρ : (Function.support fun i => ρ i y') ⊆ (hfin.toFinset : Set _) := by
        intro i hi
        simpa only [Function.mem_support, ne_eq, Finite.coe_toFinset, mem_ofPred_eq] using hi
      have hsub : ∀ v : ↥(Aᶜ : Set M) → E,
          (Function.support fun i => ρ i y' • v i) ⊆ (hfin.toFinset : Set _) := by
        intro v i hi
        exact hsubρ (left_ne_zero_of_smul hi)
      have hsum1 : ∑ i ∈ hfin.toFinset, ρ i y' = 1 := by
        rw [← finsum_eq_sum_of_support_subset _ hsubρ]
        exact ρ.sum_eq_one (mem_univ _)
      have hFy : F y' = ∑ i ∈ hfin.toFinset, ρ i y' • g ⟨a i, haA i⟩ :=
        finsum_eq_sum_of_support_subset _ (hsub _)
      have hgx : g ⟨x, hx⟩ = ∑ i ∈ hfin.toFinset, ρ i y' • g ⟨x, hx⟩ := by
        rw [← Finset.sum_smul, hsum1, one_smul]
      have hterm : ∀ i ∈ hfin.toFinset,
          ‖ρ i y' • (g ⟨a i, haA i⟩ - g ⟨x, hx⟩)‖ ≤ ρ i y' * (ε / 2) := by
        intro i _
        rw [norm_smul, Real.norm_of_nonneg (ρ.nonneg i y')]
        rcases eq_or_ne (ρ i y') 0 with h0 | h0
        · simp only [h0, zero_mul, Std.le_refl]
        refine mul_le_mul_of_nonneg_left ?_ (ρ.nonneg i y')
        have hyV : y' ∈ V i := hρ i (subset_tsupport _ h0)
        have hyi : dist y (i : M) < infDist (i : M) A / 4 := hyV
        have hri : infDist (i : M) A ≤ dist (i : M) x := infDist_le_dist_of_mem hx
        have h1 := dist_triangle (i : M) y x
        have h2 := dist_triangle (a i) (i : M) x
        have h3 := hadist i
        rw [dist_comm (i : M) y] at h1
        rw [dist_comm (a i) (i : M)] at h2
        have hlt : dist (a i) x < δ := by linarith
        have := hδg ⟨a i, haA i⟩ (by rw [Subtype.dist_eq]; exact hlt)
        rw [dist_eq_norm] at this
        exact this.le
      calc dist (F y') (g ⟨x, hx⟩)
          = ‖∑ i ∈ hfin.toFinset, ρ i y' • (g ⟨a i, haA i⟩ - g ⟨x, hx⟩)‖ := by
            rw [dist_eq_norm, hFy]
            conv_lhs => rw [hgx]
            simp only [smul_sub, Finset.sum_sub_distrib]
        _ ≤ ∑ i ∈ hfin.toFinset, ‖ρ i y' • (g ⟨a i, haA i⟩ - g ⟨x, hx⟩)‖ := norm_sum_le _ _
        _ ≤ ∑ i ∈ hfin.toFinset, ρ i y' * (ε / 2) := Finset.sum_le_sum hterm
        _ = ε / 2 := by rw [← Finset.sum_mul, hsum1, one_mul]
  · have hon : ContinuousOn G (Aᶜ : Set M) := by
      rw [continuousOn_iff_continuous_domRestrict]
      convert hF using 1
      funext y
      exact dite_eq_right y.property
    exact hon.continuousAt (hUo.mem_nhds hx)

/-- **Dugundji extension theorem** for a metric space: a continuous map from a closed subset of
a metric space into a real normed space extends to a continuous map on the whole space. -/
theorem exists_continuous_extension_of_isClosed_of_metricSpace {M E : Type*} [MetricSpace M]
    [NormedAddCommGroup E] [NormedSpace ℝ E] {A : Set M} (hA : IsClosed A) (g : A → E)
    (hg : Continuous g) : ∃ G : M → E, Continuous G ∧ ∀ a : A, G a = g a := by
  rcases A.eq_empty_or_nonempty with h | h
  · exact ⟨0, continuous_const, fun a => absurd a.property (by simp [h])⟩
  · exact exists_extension_of_nonempty hA h g hg

/-- **Dugundji extension theorem**: a continuous map from a closed subset of a metrizable space
into a real normed space extends to a continuous map on the whole space. -/
theorem exists_continuous_extension_of_isClosed {M E : Type*} [TopologicalSpace M]
    [TopologicalSpace.MetrizableSpace M] [NormedAddCommGroup E] [NormedSpace ℝ E] {A : Set M}
    (hA : IsClosed A) (g : A → E) (hg : Continuous g) :
    ∃ G : M → E, Continuous G ∧ ∀ a : A, G a = g a := by
  let := TopologicalSpace.metrizableSpaceMetric M
  exact exists_continuous_extension_of_isClosed_of_metricSpace hA g hg

end TopologyByExample.OpenProblems.Solutions.TbeOp3116

end

end _Consolidated_010
