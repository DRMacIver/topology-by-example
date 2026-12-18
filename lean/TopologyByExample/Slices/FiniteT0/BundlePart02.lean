/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import Mathlib.GroupTheory.FreeGroup.CyclicallyReduced
public meta import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.FiniteT0.BundlePart01
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Slices.FiniteT0.BundlePart02`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Slices.FiniteT0.Decide
section _Consolidated_001

/-!
# Deciding properties of finite posets from their codes

For a poset code `c`, each function `c.check…` is a Boolean test made of quadratically many
operations on bit masks, and the accompanying theorem `check…_eq_true_iff` states that it holds
exactly when the space `c.Space` has the corresponding topological property. The tests reduce
to the order-theoretic characterizations of `TopologyByExample.FiniteT0`,
`TopologyByExample.FinitePoset.dimAtMostOneSpace_iff` and `Slices.FiniteT0.DecideOrder`.

The tests cover discreteness, indiscreteness, emptiness, having one point, almost discreteness,
unique homogeneity, normality, complete normality, semiregularity, extremal disconnectedness,
dimension at most one, connectedness, hereditary connectedness, hyperconnectedness,
ultraconnectedness, biconnectedness and having a dispersion point.

Connectedness is decided by iterating `c.step`, which adds to a set of points every point
comparable with one of them, `c.n` times from the first point.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Code

open Set Topology

variable (c : Code)

/-! ### Masks of extremal points -/

/-- The mask of the minimal points. -/
def minMask : ℕ := orIdx (fun i r ↦ if Nat.beq r (2 ^ i) then 2 ^ i else 0) c.rows 0

/-- The mask of the points that are not maximal. -/
def nonMaxMask : ℕ := orIdx (fun i r ↦ r ^^^ 2 ^ i) c.rows 0

/-- The mask of the maximal points. -/
def maxMask : ℕ := orIdx (fun i _ ↦ if bit c.nonMaxMask i then 0 else 2 ^ i) c.rows 0

variable {c}

/-- A point is minimal exactly when its down mask is its own bit. -/
theorem row_eq_two_pow_iff (x : c.Space) : c.row x.val = 2 ^ x.val ↔ IsMin x := by
  constructor
  · intro h b hb
    have hb' := hb
    rw [le_iff_testBit, h, Nat.testBit_two_pow, decide_eq_true_eq] at hb'
    exact (Space.ext hb').le
  · intro h
    refine Nat.eq_of_testBit_eq fun j ↦ ?_
    rw [Nat.testBit_two_pow]
    by_cases hj : x.val = j
    · subst hj
      simp only [(c.wf_spec x.lt).1, decide_true]
    · simp only [hj, decide_false]
      by_contra hb
      rw [Bool.not_eq_false] at hb
      obtain ⟨hjn, hle⟩ := testBit_row_iff.mp hb
      exact hj (congrArg Space.val (le_antisymm (h hle) hle))

/-- The bits of `minMask` are the minimal points. -/
theorem testBit_minMask (x : c.Space) : c.minMask.testBit x.val = true ↔ IsMin x := by
  rw [minMask, testBit_orIdx_points, ← row_eq_two_pow_iff]
  simp only [Nat.beq_eq]
  constructor
  · rintro ⟨y, h⟩
    split_ifs at h with he
    · rw [Nat.testBit_two_pow, decide_eq_true_eq] at h
      rw [← Space.ext h]
      simpa only using he
    · simp only [Nat.zero_testBit, Bool.false_eq_true] at h
  · intro h
    exact ⟨x, by simp only [h, ↓reduceIte, Nat.testBit_two_pow_self]⟩

/-- The bits of `nonMaxMask` are the points that are not maximal. -/
theorem testBit_nonMaxMask (x : c.Space) : c.nonMaxMask.testBit x.val = true ↔ ¬IsMax x := by
  rw [nonMaxMask, testBit_orIdx_points, not_isMax_iff]
  constructor
  · rintro ⟨y, h⟩
    rw [Nat.testBit_xor, Nat.testBit_two_pow] at h
    by_cases hyx : y.val = x.val
    · rw [Space.ext hyx] at h
      simp only [(c.wf_spec x.lt).1, decide_true, bne_self_eq_false, Bool.false_eq_true] at h
    · simp only [hyx, decide_false, Bool.xor_false] at h
      exact ⟨y, lt_of_le_of_ne h fun e ↦ hyx (congrArg Space.val e).symm⟩
  · rintro ⟨y, hxy⟩
    refine ⟨y, ?_⟩
    have hne : y.val ≠ x.val := fun e ↦ hxy.ne (Space.ext e).symm
    rw [Nat.testBit_xor, Nat.testBit_two_pow]
    simp only [show (c.row y.val).testBit x.val = true from hxy.le, hne, decide_false,
        Bool.bne_false]

/-- The bits of `maxMask` are the maximal points. -/
theorem testBit_maxMask (x : c.Space) : c.maxMask.testBit x.val = true ↔ IsMax x := by
  rw [maxMask, testBit_orIdx_points]
  simp only [bit_eq_testBit]
  constructor
  · rintro ⟨y, h⟩
    split_ifs at h with hm
    · simp only [Nat.zero_testBit, Bool.false_eq_true] at h
    · rw [Nat.testBit_two_pow, decide_eq_true_eq] at h
      rw [← Space.ext h]
      by_contra hy
      exact hm ((testBit_nonMaxMask y).mpr hy)
  · intro hx
    refine ⟨x, ?_⟩
    have hn : ¬c.nonMaxMask.testBit x.val = true := fun h ↦ (testBit_nonMaxMask x).mp h hx
    simp only [hn, Bool.false_eq_true, ↓reduceIte, Nat.testBit_two_pow_self]

/-! ### Cardinality tests -/

variable (c)

/-- The discreteness test: every point is minimal. -/
def checkDiscrete : Bool := allIdx (fun i r ↦ Nat.beq r (2 ^ i)) c.rows 0

/-- The indiscreteness test: at most one point. -/
def checkIndiscrete : Bool := decide (c.n ≤ 1)

/-- The emptiness test. -/
def checkEmpty : Bool := decide (c.n = 0)

/-- The test for having exactly one point. -/
def checkSizeOne : Bool := decide (c.n = 1)

/-- The almost discreteness test: exactly one point is not maximal. -/
def checkAlmostDiscrete : Bool := popc c.n c.nonMaxMask == 1

/-- The unique homogeneity test: discrete with at most two points. -/
def checkUniquelyHomogeneous : Bool := c.checkDiscrete && decide (c.n ≤ 2)

variable {c}

/-- Discreteness means that every point is minimal. -/
theorem checkDiscrete_eq_true_iff' : c.checkDiscrete = true ↔ ∀ x : c.Space, IsMin x :=
  allIdx_points fun x ↦ by rw [Nat.beq_eq]; exact row_eq_two_pow_iff x

/-- Soundness of the discreteness test. -/
theorem checkDiscrete_eq_true_iff : c.checkDiscrete = true ↔ DiscreteTopology c.Space := by
  rw [FiniteT0.discreteTopology_iff_le_eq, checkDiscrete_eq_true_iff']
  exact ⟨fun h a b hab ↦ le_antisymm hab (h b hab), fun h x b hb ↦ (h b x hb).symm.le⟩

/-- Soundness of the indiscreteness test. -/
theorem checkIndiscrete_eq_true_iff : c.checkIndiscrete = true ↔ IndiscreteTopology c.Space := by
  rw [FiniteT0.indiscreteTopology_iff_subsingleton, ← Fintype.card_le_one_iff_subsingleton,
    card_space, checkIndiscrete, decide_eq_true_eq]

/-- Soundness of the emptiness test. -/
theorem checkEmpty_eq_true_iff : c.checkEmpty = true ↔ IsEmpty c.Space := by
  rw [← Fintype.card_eq_zero_iff, card_space, checkEmpty, decide_eq_true_eq]

/-- Soundness of the one-point test. -/
theorem checkSizeOne_eq_true_iff : c.checkSizeOne = true ↔ Nat.card c.Space = 1 := by
  rw [natCard_space, checkSizeOne, decide_eq_true_eq]

/-- Soundness of the almost discreteness test. -/
theorem checkAlmostDiscrete_eq_true_iff :
    c.checkAlmostDiscrete = true ↔ AlmostDiscreteSpace c.Space := by
  classical
  rw [almostDiscreteSpace_iff_isMax, checkAlmostDiscrete, beq_iff_eq,
    popc_eq_card_filter testBit_nonMaxMask, Finset.card_eq_one]
  constructor
  · rintro ⟨p, hp⟩
    have hmem : ∀ x, ¬IsMax x ↔ x = p := fun x ↦ by simpa only [not_isMax_iff, Finset.mem_filter,
        Finset.mem_univ, true_and, Finset.mem_singleton] using Finset.ext_iff.mp hp x
    exact ⟨p, (hmem p).mpr rfl, fun x hx ↦ not_not.mp fun h ↦ hx ((hmem x).mp h)⟩
  · rintro ⟨p, hp, h⟩
    refine ⟨p, Finset.ext fun x ↦ ?_⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
    exact ⟨fun hx ↦ by_contra fun hne ↦ hx (h x hne), fun e ↦ e ▸ hp⟩

/-- Soundness of the unique homogeneity test. -/
theorem checkUniquelyHomogeneous_eq_true_iff :
    c.checkUniquelyHomogeneous = true ↔ UniquelyHomogeneousSpace c.Space := by
  rw [uniquelyHomogeneousSpace_iff, checkUniquelyHomogeneous, Bool.and_eq_true,
    checkDiscrete_eq_true_iff, natCard_space, decide_eq_true_eq]

/-! ### Separation tests -/

variable (c)

/-- The normality test: at most one minimal point below each point. -/
def checkNormal : Bool :=
  allIdx (fun _ r ↦ Nat.ble (popc c.n (r &&& c.minMask)) 1) c.rows 0

/-- The complete normality test: the points below each point are pairwise comparable. For
each point `a` and each point `y` above it, every point below `y` is comparable with `a`. -/
def checkCompletelyNormal : Bool :=
  allIdx (fun i r ↦ allIdx (fun _ s ↦
    !bit s i || Nat.beq (s ||| (r ||| c.up i)) (r ||| c.up i)) c.rows 0) c.rows 0

/-- The mask of the points having a common upper bound with the point labelled `i`; it is the
closure of the up set of that point. -/
def closureMask (i : ℕ) : ℕ := orIdx (fun _ s ↦ if bit s i then s else 0) c.rows 0

/-- The mask of the points below some point outside `closureMask i`; its complement is the
interior of the closure of the up set of the point labelled `i`. -/
def outerMask (i : ℕ) : ℕ :=
  orIdx (fun z s ↦ if bit (c.closureMask i) z then 0 else s) c.rows 0

/-- Points excluded by some strict upper bound of the point labelled `i`. -/
def excludedMask (i : ℕ) : ℕ :=
  orIdx (fun j s ↦ bif Nat.beq (Nat.land s (Nat.pow 2 i)) 0 then 0 else
    bif Nat.beq j i then 0 else (2 ^ c.n - 1) ^^^ s) c.rows 0

/-- Every nonmaximal point must be the infimum of its strict upper bounds. -/
def checkSemiregular : Bool :=
  allIdx (fun i r ↦ !bit c.nonMaxMask i ||
    Nat.beq ((c.excludedMask i ||| r) &&& (2 ^ c.n - 1)) (2 ^ c.n - 1)) c.rows 0

/-- The extremal disconnectedness test: at most one maximal point above each point. -/
def checkExtremallyDisconnected : Bool :=
  allIdx (fun i _ ↦ Nat.ble (popc c.n (c.up i &&& c.maxMask)) 1) c.rows 0

/-- The test for covering dimension at most one: at most two minimal points below each
point. -/
def checkDimAtMostOne : Bool :=
  allIdx (fun _ r ↦ Nat.ble (popc c.n (r &&& c.minMask)) 2) c.rows 0

variable {c}

/-- The points below `x` that are minimal. -/
theorem testBit_row_land_minMask (x a : c.Space) :
    (c.row x.val &&& c.minMask).testBit a.val = true ↔ a ≤ x ∧ IsMin a := by
  rw [Nat.testBit_land, Bool.and_eq_true, testBit_minMask]
  rfl

/-- Soundness of the normality test. -/
theorem checkNormal_eq_true_iff : c.checkNormal = true ↔ NormalSpace c.Space := by
  classical
  rw [FiniteT0.normalSpace_iff_unique_minimum_below, checkNormal]
  refine allIdx_points fun x ↦ ?_
  rw [Nat.ble_eq, popc_eq_card_filter (testBit_row_land_minMask x), Finset.card_le_one]
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨fun h a b ha hb hax hbx ↦ h a ⟨hax, ha⟩ b ⟨hbx, hb⟩,
    fun h a ha b hb ↦ h a b ha.2 hb.2 ha.1 hb.1⟩

/-- Soundness of the complete normality test. -/
theorem checkCompletelyNormal_eq_true_iff :
    c.checkCompletelyNormal = true ↔ CompletelyNormalSpace c.Space := by
  rw [FiniteT0.completelyNormalSpace_iff_comparable_below, checkCompletelyNormal]
  have hinner (a : c.Space) : allIdx (fun _ s ↦ !bit s a.val ||
      Nat.beq (s ||| (c.row a.val ||| c.up a.val)) (c.row a.val ||| c.up a.val)) c.rows 0 = true ↔
      ∀ y : c.Space, a ≤ y → ∀ b : c.Space, b ≤ y → b ≤ a ∨ a ≤ b := by
    refine allIdx_points fun y ↦ ?_
    rw [Bool.or_eq_true, Bool.not_eq_true', Nat.beq_eq, lor_eq_right_iff, forall_testBit_row,
      bit_eq_testBit]
    simp only [Nat.testBit_lor, Bool.or_eq_true, testBit_up_iff_le]
    rw [← Bool.not_eq_true, ← imp_iff_not_or]
    rfl
  rw [allIdx_points fun a ↦ hinner a]
  exact ⟨fun h x a b hax hbx ↦ (h a x hax b hbx).symm,
    fun h a y hay b hby ↦ (h y a b hay hby).symm⟩

/-- The bits of `closureMask` are the points with a common upper bound with the point. -/
theorem testBit_closureMask (x z : c.Space) :
    (c.closureMask x.val).testBit z.val = true ↔ ∃ w, x ≤ w ∧ z ≤ w := by
  rw [closureMask, testBit_orIdx_points]
  simp only [bit_eq_testBit]
  refine exists_congr fun w ↦ ?_
  split_ifs with h
  · exact ⟨fun hz ↦ ⟨h, hz⟩, fun h' ↦ h'.2⟩
  · simp only [Nat.zero_testBit, Bool.false_eq_true, false_iff, not_and]
    exact fun hxw ↦ absurd hxw h

/-- The bits of `outerMask` are the points below some point outside `closureMask`. -/
theorem testBit_outerMask (x y : c.Space) :
    (c.outerMask x.val).testBit y.val = true ↔ ∃ z, y ≤ z ∧ ¬∃ w, x ≤ w ∧ z ≤ w := by
  rw [outerMask, testBit_orIdx_points]
  simp only [bit_eq_testBit]
  refine exists_congr fun z ↦ ?_
  rw [← testBit_closureMask]
  split_ifs with h
  · simp only [Nat.zero_testBit, Bool.false_eq_true, h, not_true_eq_false, and_false]
  · exact ⟨fun hz ↦ ⟨hz, by simp_all⟩, fun hz ↦ hz.1⟩

/-- The mask records which points fail to lie below some strict upper bound. -/
theorem testBit_excludedMask (y x : c.Space) :
    (c.excludedMask y.val).testBit x.val = true ↔ ∃ z, y < z ∧ ¬ x ≤ z := by
  rw [excludedMask, testBit_orIdx_points]
  refine exists_congr fun z ↦ ?_
  have zero : Nat.beq (Nat.land (c.row z.val) (Nat.pow 2 y.val)) 0 = true ↔ ¬ y ≤ z := by
    rw [Nat.beq_eq, le_iff_testBit]
    change c.row z.val &&& 2 ^ y.val = 0 ↔ _
    rw [Nat.and_two_pow]
    cases (c.row z.val).testBit y.val <;> simp
  by_cases hy : y ≤ z
  · rw [Bool.eq_false_iff.mpr (mt zero.mp (not_not.mpr hy)), Bool.cond_false]
    by_cases e : z.val = y.val
    · rw [Nat.beq_eq.mpr e, Bool.cond_true, Space.ext e]
      simp only [Nat.zero_testBit, Bool.false_eq_true, lt_self_iff_false, false_and]
    · have lt := lt_of_le_of_ne hy (fun eq ↦ e (congrArg Space.val eq.symm))
      rw [Bool.eq_false_iff.mpr (mt Nat.beq_eq.mp e), Bool.cond_false,
        Nat.testBit_xor, Nat.testBit_two_pow_sub_one, decide_eq_true x.lt]
      simp only [Bool.true_bne, Bool.not_eq_eq_eq_not, Bool.not_true, lt, le_iff_testBit,
          Bool.not_eq_true, true_and]
  · rw [zero.mpr hy, Bool.cond_true]
    simp only [Nat.zero_testBit, Bool.false_eq_true, show ¬y < z from fun h ↦ hy h.le, false_and]

/-- If every point above `y` has a common upper bound with `x`, a maximal point
above `y` failing to dominate `x` cannot be maximal in the whole order. Its strict
upper bounds all dominate `x`, contradicting the infimum condition. -/
theorem checkSemiregular_eq_true_iff : c.checkSemiregular = true ↔ SemiregularSpace c.Space := by
  have test : c.checkSemiregular = true ↔
      ∀ y : c.Space, ¬ IsMax y → ∀ x : c.Space, (∃ z, y < z ∧ ¬ x ≤ z) ∨ x ≤ y := by
    refine allIdx_points fun y ↦ ?_
    rw [Bool.or_eq_true, Bool.not_eq_true', ← Bool.not_eq_true, bit_eq_testBit,
      testBit_nonMaxMask, land_full_eq_full_iff, ← imp_iff_not_or]
    simp only [Nat.testBit_lor, Bool.or_eq_true, testBit_excludedMask, le_iff_testBit]
  rw [test, FiniteT0.semiregularSpace_iff_common_upper_bounds]
  constructor
  · intro h x y hy
    by_contra hn
    obtain ⟨u, _, ⟨hu, hx⟩, hm⟩ := Finite.exists_le_maximal
      (p := fun z ↦ y ≤ z ∧ ¬ x ≤ z) (a := y) ⟨le_rfl, hn⟩
    obtain ⟨w, hw, huw⟩ := hy u hu
    have hnu : ¬ IsMax u := fun hmax ↦ hx (hw.trans (hmax huw))
    obtain ⟨z, hz, bad⟩ := (h u hnu x).resolve_right hx
    exact hz.not_ge (hm ⟨hu.trans hz.le, bad⟩ hz.le)
  · intro h y hy x
    refine or_iff_not_imp_right.mpr fun hn ↦ ?_
    obtain ⟨u, hlt⟩ := not_isMax_iff.mp hy
    by_contra! bad
    apply hn
    apply h
    intro z hz
    rcases hz.eq_or_lt with rfl | lt
    · exact ⟨u, bad u hlt, hlt.le⟩
    · exact ⟨z, bad z lt, le_rfl⟩

/-- Soundness of the extremal disconnectedness test. -/
theorem checkExtremallyDisconnected_eq_true_iff :
    c.checkExtremallyDisconnected = true ↔ ExtremallyDisconnected c.Space := by
  classical
  rw [FiniteT0.extremallyDisconnected_iff_unique_maximum_above, checkExtremallyDisconnected]
  refine allIdx_points fun x ↦ ?_
  have hbits (a : c.Space) : (c.up x.val &&& c.maxMask).testBit a.val = true ↔ x ≤ a ∧ IsMax a := by
    rw [Nat.testBit_land, Bool.and_eq_true, testBit_maxMask, testBit_up_iff_le]
  rw [Nat.ble_eq, popc_eq_card_filter hbits, Finset.card_le_one]
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨fun h a b ha hb hxa hxb ↦ h a ⟨hxa, ha⟩ b ⟨hxb, hb⟩,
    fun h a ha b hb ↦ h a b ha.2 hb.2 ha.1 hb.1⟩

/-- Soundness of the test for covering dimension at most one. -/
theorem checkDimAtMostOne_eq_true_iff :
    c.checkDimAtMostOne = true ↔ DimAtMostOneSpace c.Space := by
  classical
  rw [FinitePoset.dimAtMostOneSpace_iff, checkDimAtMostOne]
  refine allIdx_points fun x ↦ ?_
  have hbits (a : c.Space) :
      (c.row x.val &&& c.minMask).testBit a.val = true ↔ IsMin a ∧ a ≤ x :=
    (testBit_row_land_minMask x a).trans and_comm
  rw [Nat.ble_eq, popc_eq_card_filter hbits, minimalBelow, Set.ncard_eq_toFinset_card',
    Set.toFinset_ofPred]

/-! ### Connectedness tests -/

variable (c)

/-- One step of the search: add every point comparable with a point of the set `S`. -/
def step (S : ℕ) : ℕ :=
  S ||| orIdx (fun j r ↦ if bit S j then r else if Nat.beq (r &&& S) 0 then 0 else 2 ^ j)
    c.rows 0

/-- Iterate `step`. -/
def iter : ℕ → ℕ → ℕ
  | 0, S => S
  | k + 1, S => c.step (iter k S)

/-- Iterate `step` at most `k` times, stopping early at a fixed point. -/
def iterUntil : ℕ → ℕ → ℕ
  | 0, S => S
  | k + 1, S => if Nat.beq (c.step S) S then S else iterUntil k (c.step S)

/-- The connectedness test: `c.n` steps from the first point reach every point. -/
def checkConnected : Bool := Nat.beq (c.iterUntil c.n 1 &&& (2 ^ c.n - 1)) (2 ^ c.n - 1)

/-- The test for hereditary connectedness: any two points are comparable. -/
def checkHereditarilyConnected : Bool :=
  allIdx (fun i r ↦ allIdx (fun j s ↦ bit r j || bit s i) c.rows 0) c.rows 0

/-- The hyperconnectedness test: at most one maximal point. -/
def checkHyperconnected : Bool := decide (popc c.n c.maxMask ≤ 1)

/-- The ultraconnectedness test: at most one minimal point. -/
def checkUltraconnected : Bool := decide (popc c.n c.minMask ≤ 1)

/-- The test that the point labelled `p` lies in every strict comparability. -/
def isStarAt (p : ℕ) : Bool :=
  allIdx (fun y r ↦ Nat.beq y p || Nat.beq (r ||| (2 ^ y ||| 2 ^ p)) (2 ^ y ||| 2 ^ p)) c.rows 0

/-- The test that some point lies in every strict comparability. -/
def checkStar : Bool := anyIdx (fun p _ ↦ c.isStarAt p) c.rows 0

/-- The test for having a dispersion point. -/
def checkDispersionPoint : Bool := c.checkConnected && c.checkStar

/-- The biconnectedness test. -/
def checkBiconnected : Bool := c.checkConnected && (decide (c.n ≤ 3) || c.checkStar)

variable {c}

/-- `step` keeps the points of the set. -/
theorem testBit_step_of_testBit {S j : ℕ} (h : S.testBit j = true) :
    (c.step S).testBit j = true := by
  rw [step, Nat.testBit_lor, h, Bool.true_or]

/-- `step` adds the points comparable with a point of the set. -/
theorem testBit_step_of_le_or_le {S : ℕ} {x y : c.Space} (hx : S.testBit x.val = true)
    (hxy : y ≤ x ∨ x ≤ y) : (c.step S).testBit y.val = true := by
  rw [step, Nat.testBit_lor, Bool.or_eq_true, testBit_orIdx_points]
  simp only [bit_eq_testBit]
  rcases hxy with hyx | hxy
  · refine Or.inr ⟨x, ?_⟩
    split_ifs
    exact hyx
  · by_cases hy : S.testBit y.val = true
    · exact Or.inl hy
    · refine Or.inr ⟨y, ?_⟩
      have hland : ¬c.row y.val &&& S = 0 := by
        intro h0
        have := congrArg (fun m ↦ m.testBit x.val) h0
        simp only [Nat.testBit_land, Nat.zero_testBit] at this
        rw [show (c.row y.val).testBit x.val = true from hxy, hx] at this
        simp only [Bool.and_self, Bool.true_eq_false] at this
      simp only [Nat.beq_eq]
      split_ifs
      simp only [Nat.testBit_two_pow_self]

/-- A property of points that propagates along comparabilities, holding at every point of a
set, holds at every point added by `step`. -/
theorem step_sound {S : ℕ} {Q : c.Space → Prop} (hQ : ∀ a b, Q a → (a ≤ b ∨ b ≤ a) → Q b)
    (hS : ∀ y : c.Space, S.testBit y.val = true → Q y) (y : c.Space)
    (hy : (c.step S).testBit y.val = true) : Q y := by
  rw [step, Nat.testBit_lor, Bool.or_eq_true, testBit_orIdx_points] at hy
  simp only [bit_eq_testBit, Nat.beq_eq] at hy
  rcases hy with hy | ⟨w, hw⟩
  · exact hS y hy
  · split_ifs at hw with h1 h2
    · exact hQ w y (hS w h1) (Or.inr hw)
    · simp only [Nat.zero_testBit, Bool.false_eq_true] at hw
    · rw [Nat.testBit_two_pow, decide_eq_true_eq] at hw
      rw [← Space.ext hw]
      obtain ⟨k, hk⟩ : ∃ k, (c.row w.val &&& S).testBit k = true := by
        by_contra hno
        push Not at hno
        exact h2 (Nat.eq_of_testBit_eq fun k ↦ by simpa using hno k)
      rw [Nat.testBit_land, Bool.and_eq_true] at hk
      exact hQ ⟨k, c.lt_of_testBit_row hk.1⟩ w (hS _ hk.2) (Or.inl hk.1)

/-- Iteration only adds points. -/
theorem testBit_iter_mono {S j k m : ℕ} (hkm : k ≤ m) (h : (c.iter k S).testBit j = true) :
    (c.iter m S).testBit j = true := by
  induction m, hkm using Nat.le_induction with
  | base => exact h
  | succ m _ ih => exact testBit_step_of_testBit ih

/-- `iter` unfolded from the inside. -/
theorem iter_succ' (k S : ℕ) : c.iter (k + 1) S = c.iter k (c.step S) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [iter, ih, iter]

/-- A fixed point of `step` is fixed by `iter`. -/
theorem iter_of_step_eq {S : ℕ} (h : c.step S = S) (k : ℕ) : c.iter k S = S := by
  induction k with
  | zero => rfl
  | succ k ih => rw [iter, ih, h]

/-- Stopping at a fixed point does not change the result of the iteration. -/
theorem iterUntil_eq (k S : ℕ) : c.iterUntil k S = c.iter k S := by
  induction k generalizing S with
  | zero => rfl
  | succ k ih =>
    rw [iterUntil]
    split_ifs with h
    · exact (iter_of_step_eq (beq_iff_eq.mp h) _).symm
    · rw [ih, iter_succ']

/-- The comparability graph of the points of a code. -/
def comparabilityGraph (c : Code) : SimpleGraph c.Space := SimpleGraph.fromRel (· ≤ ·)

/-- A walk of length `k` ending in a point of `S` starts in a point of `c.iter k S`. -/
theorem testBit_iter_of_walk {S : ℕ} {u v : c.Space} (p : (comparabilityGraph c).Walk u v)
    (hv : S.testBit v.val = true) : (c.iter p.length S).testBit u.val = true := by
  induction p with
  | nil => exact hv
  | cons h q ih =>
    rw [SimpleGraph.Walk.length_cons, iter]
    rw [comparabilityGraph, SimpleGraph.fromRel_adj] at h
    exact testBit_step_of_le_or_le (ih hv) h.2

/-- Soundness of the connectedness test. -/
theorem checkConnected_eq_true_iff : c.checkConnected = true ↔ PreconnectedSpace c.Space := by
  rw [FiniteT0.preconnectedSpace_iff_comparability, checkConnected, iterUntil_eq,
    land_full_eq_full_iff]
  rcases Nat.eq_zero_or_pos c.n with hn | hn
  · have hempty (x : c.Space) : False := by have := x.lt; omega
    exact ⟨fun _ x ↦ (hempty x).elim, fun _ x ↦ (hempty x).elim⟩
  obtain ⟨z₀, hz₀v⟩ : ∃ z : c.Space, z.val = 0 := ⟨⟨0, hn⟩, rfl⟩
  have hz₀ (y : c.Space) : (1 : ℕ).testBit y.val = true ↔ y = z₀ := by
    rw [show (1 : ℕ) = 2 ^ 0 from rfl, Nat.testBit_two_pow, decide_eq_true_eq]
    exact ⟨fun h ↦ Space.ext (h.symm.trans hz₀v.symm), fun h ↦ (h ▸ hz₀v).symm⟩
  constructor
  · intro h
    have hsound (k : ℕ) (y : c.Space) (hy : (c.iter k 1).testBit y.val = true) :
        Relation.EqvGen (· ≤ ·) y z₀ := by
      induction k generalizing y with
      | zero => exact (hz₀ y).mp hy ▸ Relation.EqvGen.refl _
      | succ k ih =>
        have hy' : (c.step (c.iter k 1)).testBit y.val = true := hy
        refine step_sound (Q := fun y ↦ Relation.EqvGen (· ≤ ·) y z₀) ?_ ih y hy'
        rintro a b ha (hab | hba)
        · exact (Relation.EqvGen.rel _ _ hab).symm.trans _ _ _ ha
        · exact (Relation.EqvGen.rel _ _ hba).trans _ _ _ ha
    exact fun x y ↦ (hsound _ x (h x)).trans _ _ _ (hsound _ y (h y)).symm
  · intro h y
    have hreach (a b : c.Space) (hab : Relation.EqvGen (· ≤ ·) a b) :
        (comparabilityGraph c).Reachable a b := by
      induction hab with
      | rel a b hab =>
        by_cases he : a = b
        · exact he ▸ SimpleGraph.Reachable.refl a
        · exact SimpleGraph.Adj.reachable (by
            rw [comparabilityGraph, SimpleGraph.fromRel_adj]; exact ⟨he, Or.inl hab⟩)
      | refl => exact SimpleGraph.Reachable.refl _
      | symm _ _ _ ih => exact ih.symm
      | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂
    obtain ⟨p, hp⟩ := (hreach y z₀ (h y z₀)).exists_isPath
    have hlen := hp.length_lt
    rw [card_space] at hlen
    exact testBit_iter_mono hlen.le (testBit_iter_of_walk p ((hz₀ z₀).mpr rfl))

/-- Soundness of the hereditary connectedness test. -/
theorem checkHereditarilyConnected_eq_true_iff :
    c.checkHereditarilyConnected = true ↔ HereditarilyConnectedSpace c.Space := by
  rw [FiniteT0.hereditarilyConnectedSpace_iff_comparable, checkHereditarilyConnected]
  refine allIdx_points fun a ↦ ?_
  refine (allIdx_points fun b ↦ ?_).trans Iff.rfl
  rw [Bool.or_eq_true, bit_eq_testBit, bit_eq_testBit]
  exact Or.comm

/-- Soundness of the hyperconnectedness test. -/
theorem checkHyperconnected_eq_true_iff :
    c.checkHyperconnected = true ↔ PreirreducibleSpace c.Space := by
  classical
  rw [FiniteT0.preirreducibleSpace_iff_maxima_subsingleton, checkHyperconnected,
    decide_eq_true_eq, popc_eq_card_filter testBit_maxMask, Finset.card_le_one]
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  rfl

/-- Soundness of the ultraconnectedness test. -/
theorem checkUltraconnected_eq_true_iff :
    c.checkUltraconnected = true ↔ UltraconnectedSpace c.Space := by
  classical
  rw [FiniteT0.ultraconnectedSpace_iff_minima_subsingleton, checkUltraconnected,
    decide_eq_true_eq, popc_eq_card_filter testBit_minMask, Finset.card_le_one]
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  rfl

/-- The test `isStarAt` at a point. -/
theorem isStarAt_eq_true_iff (p : c.Space) :
    c.isStarAt p.val = true ↔ ∀ x y : c.Space, x ≠ p → y ≠ p → x ≤ y → x = y := by
  rw [isStarAt]
  refine (allIdx_points (P := fun y ↦ y ≠ p → ∀ x : c.Space, x ≤ y → x = y ∨ x = p)
    fun y ↦ ?_).trans ?_
  · rw [Bool.or_eq_true, Nat.beq_eq, Nat.beq_eq, lor_eq_right_iff, forall_testBit_row]
    simp only [Nat.testBit_lor, Nat.testBit_two_pow, Bool.or_eq_true, decide_eq_true_eq]
    have hval (a b : c.Space) : a.val = b.val ↔ a = b := ⟨Space.ext, congrArg _⟩
    simp only [hval]
    by_cases hy : y = p
    · simp only [hy, or_self, true_or, ne_eq, not_true_eq_false, IsEmpty.forall_iff]
    · simp only [hy, false_or, ne_eq, not_false_eq_true, true_imp_iff]
      exact forall₂_congr fun x _ ↦ by rw [eq_comm (a := y), eq_comm (a := p)]
  · constructor
    · intro h x y hx hy hxy
      rcases h y hy x hxy with h | h
      · exact h
      · exact absurd h hx
    · intro h y hy x hxy
      by_cases hx : x = p
      · exact Or.inr hx
      · exact Or.inl (h x y hx hy hxy)

/-- The test `checkStar`. -/
theorem checkStar_eq_true_iff :
    c.checkStar = true ↔ ∃ p : c.Space, ∀ x y : c.Space, x ≠ p → y ≠ p → x ≤ y → x = y :=
  anyIdx_points fun p ↦ isStarAt_eq_true_iff p

/-- Soundness of the test for a dispersion point. -/
theorem checkDispersionPoint_eq_true_iff :
    c.checkDispersionPoint = true ↔ HasDispersionPoint c.Space := by
  rw [hasDispersionPoint_iff, checkDispersionPoint, Bool.and_eq_true,
    checkConnected_eq_true_iff, checkStar_eq_true_iff]

/-- Soundness of the biconnectedness test. -/
theorem checkBiconnected_eq_true_iff :
    c.checkBiconnected = true ↔ BiconnectedSpace c.Space := by
  rw [biconnectedSpace_iff, checkBiconnected, Bool.and_eq_true, Bool.or_eq_true,
    checkConnected_eq_true_iff, checkStar_eq_true_iff, natCard_space, decide_eq_true_eq]

end TopologyByExample.FinitePoset.Code

end

end _Consolidated_001

-- Source: TopologyByExample.Slices.FiniteT0.DimensionGroup
section _Consolidated_002

/-!
# Fundamental groups and covering dimension in finite spaces

The principal open sets of the minimal points form a cover by contractible sets.
In covering dimension at most one, no point belongs to three members of this cover.
The double-overlap comparison identifies its fundamental groups with those of the
multigraph of pairwise intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.FinitePoset

universe u

/-- A space is contractible if every point specializes to a common point.
The homotopy is the identity until the final time. -/
theorem contractibleSpace_of_forall_specializes {X : Type u} [TopologicalSpace X] (a : X)
    (h : ∀ x, x ⤳ a) : ContractibleSpace X := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  have hS : IsClosed S := isClosed_singleton.preimage continuous_fst
  refine (contractible_iff_id_nullhomotopic X).mpr ⟨a, ⟨{
    toFun := S.piecewise (fun _ ↦ a) Prod.snd
    continuous_toFun := hS.continuous_piecewise_of_specializes continuous_const
      continuous_snd (fun x ↦ h x.2)
    map_zero_left := fun x ↦ by simp only [piecewise, mem_preimage, mem_singleton_iff, zero_ne_one,
        ↓reduceIte, ContinuousMap.id_apply, S]
    map_one_left := fun x ↦ by simp [S, Set.piecewise] }⟩⟩

/-- Every principal upper set in an upper set topology is contractible. -/
theorem contractibleSpace_Ici {X : Type u} [Preorder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] (a : X) : ContractibleSpace (Ici a) := by
  refine contractibleSpace_of_forall_specializes ⟨a, le_rfl⟩ (fun x ↦ ?_)
  have hs : (x : X) ⤳ a := Topology.IsUpperSet.specializes_iff_le.mpr x.property
  exact (subtype_specializes_iff x ⟨a, le_rfl⟩).2 hs

/-- The principal open sets of a dimension-at-most-one finite partial order make an open
cover by contractible sets of multiplicity at most two. -/
theorem dimAtMostOneSpace_contractibleCover {X : Type u} [TopologicalSpace X] [Finite X]
    [T0Space X] [DimAtMostOneSpace X] :
    ∃ (ι : Type u) (_ : Finite ι) (U : ι → Set X), (∀ i, IsOpen (U i)) ∧
      (⋃ i, U i) = univ ∧ (∀ i, ContractibleSpace (U i)) ∧
      ∀ x : X, {i | x ∈ U i}.ncard ≤ 2 := by
  let _ := specializationOrder X
  let _ := FiniteT0.isUpperSet_specializationOrder X
  let M := {a : X // IsMin a}
  let U (i : M) := Ici i.val
  refine ⟨M, inferInstance, U, fun i ↦
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici i.val), ?_,
    fun i ↦ contractibleSpace_Ici i.val, fun x ↦ ?_⟩
  · apply eq_univ_of_forall
    intro x
    obtain ⟨m, hm, hmin⟩ := exists_minimal_le_of_wellFoundedLT (fun _ : X ↦ True) x trivial
    exact mem_iUnion.mpr ⟨⟨m, fun _ hle ↦ hmin.2 trivial hle⟩, hm⟩
  · have h := dimAtMostOneSpace_iff.mp (show DimAtMostOneSpace X from inferInstance) x
    change {i : M | (i : X) ∈ Iic x}.ncard ≤ 2
    rwa [ncard_subtype, show Iic x ∩ Set.ofPred IsMin = minimalBelow x by
      ext y
      exact and_comm]

/-- Open-cover consequence of the groupoid van Kampen theorem.
For locally path-connected spaces the fundamental group of each component is free when the cover
has contractible members and no point belongs to three distinct members. A graph presenting the
fundamental groupoid has one vertex per member and one edge per path component
of a two-fold intersection.

See R. Brown and A. Razak Salleh, *A van Kampen theorem for unions of non-connected
spaces*, Archiv der Mathematik 42 (1984), 85–88, §2 and Remark 3.2. -/
def DoubleOverlapCoverFreeFundamentalGroup : Prop :=
  ∀ (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X]
    (ι : Type u) [Finite ι] (U : ι → Set X),
    (∀ i, IsOpen (U i)) → (⋃ i, U i) = univ → (∀ i, ContractibleSpace (U i)) →
    (∀ x : X, {i | x ∈ U i}.ncard ≤ 2) →
    ∀ x : X, IsFreeGroup (FundamentalGroup X x)

/-- Given the stated open-cover theorem, finite T₀ spaces of covering dimension at most
one have free fundamental groups at all basepoints. -/
theorem dimAtMostOneSpace_freeFundamentalGroup
    (hcover : DoubleOverlapCoverFreeFundamentalGroup.{u}) {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] [DimAtMostOneSpace X] (x : X) :
    IsFreeGroup (FundamentalGroup X x) := by
  obtain ⟨ι, hι, U, hopen, hX, hc, hm⟩ :=
    dimAtMostOneSpace_contractibleCover (X := X)
  let _ := hι
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  exact hcover X ι U hopen hX hc hm x

/-- A space with free fundamental groups has torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroup_of_freeFundamentalGroup {X : Type u} [TopologicalSpace X]
    (h : ∀ x : X, IsFreeGroup (FundamentalGroup X x)) : TorsionFreeFundamentalGroupSpace X where
  out x g n hn hg := by
    let _ := h x
    exact pow_left_injective hn (by simpa only [one_pow] using hg)

/-- Applying groupoid van Kampen, covering dimension at most one implies torsion-free
fundamental groups on finite T₀ spaces. -/
theorem dimAtMostOneSpace_torsionFreeFundamentalGroup
    (hcover : DoubleOverlapCoverFreeFundamentalGroup.{u}) {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] [DimAtMostOneSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFreeFundamentalGroup_of_freeFundamentalGroup
    (dimAtMostOneSpace_freeFundamentalGroup hcover)

/-- A free group with torsion abelianization is trivial. Each free generator, if one existed,
could be sent to the generator of an infinite cyclic group, including after abelianization. -/
theorem subsingleton_of_abelianization_torsion_of_isFreeGroup (G : Type u) [Group G] [IsFreeGroup G]
    (h : ∀ a : Group.Abelianization G, IsOfFinOrder a) : Subsingleton G := by
  let e := IsFreeGroup.mulEquiv G
  let f : G →* Multiplicative ℤ :=
    (FreeGroup.lift (fun _ : IsFreeGroup.Generators G ↦ Multiplicative.ofAdd 1)).comp
      e.symm.toMonoidHom
  let φ : Group.Abelianization G →* Multiplicative ℤ := Group.Abelianization.lift f
  let _ : IsEmpty (IsFreeGroup.Generators G) := ⟨fun i ↦ by
    let a : Group.Abelianization G := Group.Abelianization.of (e (FreeGroup.of i))
    have ha : φ a = Multiplicative.ofAdd 1 := by simp only [MulEquiv.toMonoidHom_eq_coe,
        Group.Abelianization.lift_apply_of, MonoidHom.coe_comp, MonoidHom.coe_ofClass,
        Function.comp_apply, MulEquiv.symm_apply_apply, FreeGroup.lift_apply_of, φ, f, a]
    have hpow : φ a ^ orderOf a = 1 := by rw [← map_pow, pow_orderOf_eq_one, map_one]
    have heq : φ a = 1 :=
      pow_left_injective (Nat.ne_of_gt (h a).orderOf_pos) (by simpa only [one_pow] using hpow)
    exact Int.one_ne_zero (Multiplicative.ofAdd.injective (ha.symm.trans heq))⟩
  exact e.symm.injective.subsingleton

/-- A free group with finite abelianization is trivial. -/
theorem subsingleton_of_finite_abelianization_of_isFreeGroup (G : Type u) [Group G] [IsFreeGroup G]
    [Finite (Group.Abelianization G)] : Subsingleton G :=
  subsingleton_of_abelianization_torsion_of_isFreeGroup G fun a ↦
    orderOf_pos_iff.mp (orderOf_pos a)

/-- Freeness and finite abelianization at each basepoint force all the fundamental groups
to be finite. -/
theorem finiteFundamentalGroup_of_freeFundamentalGroup_of_finite_abelianization
    {X : Type u} [TopologicalSpace X] (h : ∀ x : X, IsFreeGroup (FundamentalGroup X x))
    (ha : ∀ x : X, Finite (Group.Abelianization (FundamentalGroup X x))) :
    FiniteFundamentalGroupSpace X where
  out x := by
    let _ := h x
    let _ := ha x
    let _ := subsingleton_of_finite_abelianization_of_isFreeGroup (FundamentalGroup X x)
    infer_instance

/-- Freeness and finite abelianization at each basepoint force all the fundamental groups
to be abelian. -/
theorem abelianFundamentalGroup_of_freeFundamentalGroup_of_finite_abelianization
    {X : Type u} [TopologicalSpace X] (h : ∀ x : X, IsFreeGroup (FundamentalGroup X x))
    (ha : ∀ x : X, Finite (Group.Abelianization (FundamentalGroup X x))) :
    AbelianFundamentalGroupSpace X where
  out x g k := by
    let _ := h x
    let _ := ha x
    exact (subsingleton_of_finite_abelianization_of_isFreeGroup
      (FundamentalGroup X x)).elim _ _

/-- A path-connected space with free fundamental groups and torsion abelianizations is simply
connected. -/
theorem simplyConnected_of_freeFundamentalGroup_of_abelianization_torsion
    {X : Type u} [TopologicalSpace X] [PathConnectedSpace X]
    (h : ∀ x : X, IsFreeGroup (FundamentalGroup X x))
    (ha : ∀ x : X, ∀ a : Group.Abelianization (FundamentalGroup X x), IsOfFinOrder a) :
    SimplyConnectedSpace X := by
  have hf : FiniteFundamentalGroupSpace X := ⟨fun x ↦ by
    let _ := h x
    let _ := subsingleton_of_abelianization_torsion_of_isFreeGroup (FundamentalGroup X x) (ha x)
    infer_instance⟩
  have ht := torsionFreeFundamentalGroup_of_freeFundamentalGroup h
  exact CWComplexes.pathConnected_finite_torsionFree_simplyConnected

end TopologyByExample.FinitePoset

end

end _Consolidated_002

-- Source: TopologyByExample.Slices.FiniteT0.Homology
section _Consolidated_003

/-!
# First homology and components of finite spaces

We apply the degree-one Hurewicz theorem on the clopen path components of a
finite space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open CategoryTheory Convexity Set Topology
open scoped unitInterval

namespace TopologyByExample.FiniteT0

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The inclusion of a subset as a continuous map. -/
private def incl (U : Set X) : C(U, X) :=
  ⟨Subtype.val, continuous_subtypeVal⟩

/-- A nonempty clopen subset is a retract, by mapping its complement to a point. -/
private noncomputable def clopenRetraction' {U : Set X} (hU : IsClopen U) (x : U) :
    C(X, U) := by
  classical
  refine ⟨fun y ↦ if h : y ∈ U then ⟨y, h⟩ else x, ?_⟩
  apply IsInducing.subtypeVal.continuous_iff.mpr
  have hEq : (Subtype.val ∘ fun y ↦ if h : y ∈ U then (⟨y, h⟩ : U) else x) =
      fun y ↦ if y ∈ U then y else x.val := by
    funext y
    by_cases hy : y ∈ U <;> simp [Function.comp_apply, hy]
  rw [hEq]
  apply Continuous.if _ continuous_id continuous_const
  have hf : frontier U = ∅ := hU.frontier_eq
  intro y hy
  change y ∈ frontier U at hy
  rw [hf] at hy
  exact hy.elim

private theorem clopenRetraction'_apply_incl {U : Set X} (hU : IsClopen U) (x y : U) :
    clopenRetraction' hU x (incl U y) = y := by
  classical
  change (if h : y.val ∈ U then (⟨y.val, h⟩ : U) else x) = y
  rw [dite_eq_left y.property]

private theorem clopenRetraction'_comp_incl {U : Set X} (hU : IsClopen U) (x : U) :
    (clopenRetraction' hU x).comp (incl U) = ContinuousMap.id U := by
  apply ContinuousMap.ext
  intro y
  exact clopenRetraction'_apply_incl hU x y

/-- The integral homology of a nonempty clopen subset injects into the homology of the space. -/
private theorem clopen_homology_injective (R : Type) [CommRing R] {U : Set X}
    (hU : IsClopen U) (x : U) (n : ℕ) :
    Function.Injective (singularHomologyMap R (incl U) n) := by
  have he : singularHomologyMap R (incl U) n ≫
      singularHomologyMap R (clopenRetraction' hU x) n = 𝟙 _ := by
    rw [← singularHomologyMap_comp, clopenRetraction'_comp_incl, singularHomologyMap_id]
  intro a b hab
  have h := congrArg (singularHomologyMap R (clopenRetraction' hU x) n) hab
  change (singularHomologyMap R (incl U) n ≫
      singularHomologyMap R (clopenRetraction' hU x) n) a =
    (singularHomologyMap R (incl U) n ≫ singularHomologyMap R (clopenRetraction' hU x) n) b at h
  simpa only [he, ModuleCat.hom_id, LinearMap.id_coe, id_eq] using h

/-- Inclusion of a clopen subset is injective on the fundamental group. -/
private theorem clopen_fundamentalGroup_injective {U : Set X} (hU : IsClopen U) (x : U) :
    Function.Injective (FundamentalGroup.map (incl U) x) := by
  let r := clopenRetraction' hU x
  let hr : r (incl U x) = x := clopenRetraction'_apply_incl hU x x
  apply Function.LeftInverse.injective (g := FundamentalGroup.mapOfEq r hr)
  rintro ⟨p⟩
  refine Quotient.inductionOn p (fun γ ↦ ?_)
  rw [FundamentalGroup.mapOfEq_apply]
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast
    (by apply Path.ext; funext t; exact (clopenRetraction'_apply_incl hU x (γ t)).symm) rfl⟩

/-- A loop at a point is contained in its path component, and inclusion induces an
isomorphism of fundamental groups for clopen path components. -/
noncomputable def pathComponentFundamentalGroupEquiv [LocallyPathConnectedSpace X] (x : X) :
    FundamentalGroup (pathComponent x) ⟨x, mem_pathComponent_self x⟩ ≃*
      FundamentalGroup X x := by
  refine MulEquiv.ofBijective (FundamentalGroup.map (incl (pathComponent x))
    ⟨x, mem_pathComponent_self x⟩) ⟨clopen_fundamentalGroup_injective (IsClopen.pathComponent x) _,
      ?_⟩
  rintro ⟨p⟩
  refine Quotient.inductionOn p (fun γ ↦ ?_)
  let : PathConnectedSpace (↑unitInterval : Type) :=
    isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by simp⟩)
  let lifted : Path (⟨x, mem_pathComponent_self x⟩ : pathComponent x)
      ⟨x, mem_pathComponent_self x⟩ :=
    ⟨⟨fun t ↦ ⟨γ t, (isPathConnected_range γ.continuous).mem_pathComponent
      ⟨0, γ.source⟩ ⟨t, rfl⟩⟩, γ.continuous.subtype_mk _⟩,
      Subtype.ext γ.source, Subtype.ext γ.target⟩
  refine ⟨FundamentalGroup.fromPath ⟦lifted⟧, ?_⟩
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast (by ext; rfl) rfl⟩

private noncomputable def abelianizationEquiv {G H : Type*} [Group G] [Group H] (e : G ≃* H) :
    Group.Abelianization G ≃* Group.Abelianization H :=
  { Group.Abelianization.map (e : G →* H) with
    invFun := Group.Abelianization.map (e.symm : H →* G)
    left_inv := by
      intro x
      obtain ⟨g, rfl⟩ := Group.Abelianization.surjective_of G x
      simp only [OneHom.toFun_eq_coe, MonoidHom.toOneHom_coe, Group.Abelianization.map_of,
          MonoidHom.coe_ofClass, MulEquiv.symm_apply_apply]
    right_inv := by
      intro x
      obtain ⟨h, rfl⟩ := Group.Abelianization.surjective_of H x
      simp }

/-- The abelianization of the fundamental group at a point is the first homology of its
path component. -/
noncomputable def hurewiczH1PathComponent [LocallyPathConnectedSpace X] (x : X) :
    Group.Abelianization (FundamentalGroup X x) ≃*
      Multiplicative (SingularHomology ℤ (pathComponent x) 1) := by
  let : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  exact (abelianizationEquiv (pathComponentFundamentalGroupEquiv x).symm).trans
    (hurewiczH1 (⟨x, mem_pathComponent_self x⟩ : pathComponent x))

/-- Trivial first homology implies that the fundamental group of each component has trivial
abelianization. -/
theorem abelianization_subsingleton_of_trivialFirstHomology (X : Type u)
    [TopologicalSpace X] [LocallyPathConnectedSpace X] [TrivialFirstHomologySpace X] (x : X) :
    Subsingleton (Group.Abelianization (FundamentalGroup X x)) := by
  let : Subsingleton (SingularHomology ℤ X 1) := TrivialFirstHomologySpace.out (X := X)
  let : Subsingleton (SingularHomology ℤ (pathComponent x) 1) :=
    (clopen_homology_injective ℤ (IsClopen.pathComponent x)
      ⟨x, mem_pathComponent_self x⟩ 1).subsingleton
  exact (hurewiczH1PathComponent x).toEquiv.subsingleton

/-- If the fundamental groups are abelian and integral homology is torsion-free, then
the fundamental groups are torsion-free. -/
theorem torsionFreeFundamentalGroup_of_abelian_of_torsionFreeHomology
    [LocallyPathConnectedSpace X] [hAb : AbelianFundamentalGroupSpace X]
    [hTF : TorsionFreeHomologySpace X] : TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hg ↦ ?_⟩
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let e := hurewiczH1PathComponent x
  let v := e (Group.Abelianization.of g)
  have hv : v ^ n = 1 := by
    rw [← map_pow, ← map_pow, hg, map_one, map_one]
  have hz : n • v.toAdd = 0 := congrArg Multiplicative.toAdd hv
  let i := singularHomologyMap ℤ (incl (pathComponent x)) 1
  have hi := clopen_homology_injective ℤ (IsClopen.pathComponent x) ⟨x, mem_pathComponent_self x⟩ 1
  have hz' : n • i v.toAdd = 0 := by
    change n • i.hom v.toAdd = 0
    rw [← map_nsmul, hz, map_zero]
  have hv₀ : v.toAdd = 0 := hi (by
    rw [show i 0 = 0 from i.hom.map_zero]
    exact hTF.out 1 (i v.toAdd) n hn hz')
  have hg₁ : Group.Abelianization.of g = 1 := e.injective (by
    rw [map_one]
    exact hv₀)
  let f : Group.Abelianization (FundamentalGroup X x) →* FundamentalGroup X x :=
    Group.Abelianization.lift (MonoidHom.id _)
  simpa [f] using congrArg f hg₁

/-- In a locally path-connected space, an abelian fundamental group with trivial first
homology is trivial on every path component. -/
theorem fundamentalGroup_subsingleton_of_abelian_of_trivialFirstHomology
    [LocallyPathConnectedSpace X] [hAb : AbelianFundamentalGroupSpace X]
    [TrivialFirstHomologySpace X] (x : X) : Subsingleton (FundamentalGroup X x) := by
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let : Subsingleton (Group.Abelianization (FundamentalGroup X x)) :=
    abelianization_subsingleton_of_trivialFirstHomology X x
  let f : Group.Abelianization (FundamentalGroup X x) →* FundamentalGroup X x :=
    Group.Abelianization.lift (MonoidHom.id _)
  have hf : Function.Surjective f := fun g ↦ ⟨Group.Abelianization.of g, by simp [f]⟩
  exact hf.subsingleton

/-- Abelian fundamental groups with vanishing first homology are finite. -/
theorem finiteFundamentalGroup_of_abelian_of_trivialFirstHomology
    [LocallyPathConnectedSpace X] [AbelianFundamentalGroupSpace X] [TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ let _ := fundamentalGroup_subsingleton_of_abelian_of_trivialFirstHomology x
           inferInstance⟩

/-- Abelian fundamental groups with vanishing first homology are torsion-free. -/
theorem torsionFreeFundamentalGroup_of_abelian_of_trivialFirstHomology
    [LocallyPathConnectedSpace X] [AbelianFundamentalGroupSpace X] [TrivialFirstHomologySpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x g _ _ _ ↦
    (fundamentalGroup_subsingleton_of_abelian_of_trivialFirstHomology x).elim g 1⟩

private theorem clopen_finiteFundamentalGroup [h : FiniteFundamentalGroupSpace X]
    {U : Set X} (hU : IsClopen U) : FiniteFundamentalGroupSpace U :=
  ⟨fun x ↦ let : Finite (FundamentalGroup X (incl U x)) := h.out x.val
    Finite.of_injective _ (clopen_fundamentalGroup_injective hU x)⟩

private theorem clopen_torsionFreeHomology [h : TorsionFreeHomologySpace X]
    {U : Set X} (hU : IsClopen U) (x : U) : TorsionFreeHomologySpace U := by
  refine ⟨fun n a k hk ha ↦ ?_⟩
  let i := singularHomologyMap ℤ (incl U) n
  have hinj := clopen_homology_injective ℤ hU x n
  apply hinj
  rw [show i 0 = 0 from i.hom.map_zero]
  apply h.out n (i a) k hk
  change k • i.hom a = 0
  rw [← map_nsmul, ha, map_zero]

private theorem pathConnected_trivialFirstHomology_of_finite_of_torsionFreeHomology
    [PathConnectedSpace X] [hFin : FiniteFundamentalGroupSpace X]
    [hTF : TorsionFreeHomologySpace X] : TrivialFirstHomologySpace X := by
  obtain ⟨x⟩ := (inferInstance : PathConnectedSpace X).nonempty
  let : Finite (FundamentalGroup X x) := hFin.out x
  let : Finite (Group.Abelianization (FundamentalGroup X x)) :=
    Finite.of_surjective _ (Group.Abelianization.surjective_of _)
  let : Finite (Multiplicative (SingularHomology ℤ X 1)) :=
    Finite.of_injective _ (hurewiczH1 x).symm.injective
  refine ⟨⟨fun a b ↦ ?_⟩⟩
  have zero_of (c : SingularHomology ℤ X 1) : c = 0 := by
    let m := Multiplicative.ofAdd c
    have hpow := pow_orderOf_eq_one m
    exact hTF.out 1 c (orderOf m) (ne_of_gt (orderOf_pos m))
      (congrArg Multiplicative.toAdd hpow)
  rw [zero_of a, zero_of b]

/-- A finite space with finite fundamental groups and torsion-free homology has trivial
first homology. Clopen path components reduce this to Hurewicz on a connected space. -/
theorem trivialFirstHomology_of_finiteFundamentalGroup_of_torsionFreeHomology
    [Finite X] [hFin : FiniteFundamentalGroupSpace X] [hTF : TorsionFreeHomologySpace X] :
    TrivialFirstHomologySpace X := by
  classical
  let P (m : ℕ) := ∀ (Y : Type u) [TopologicalSpace Y] [Finite Y],
    Nat.card Y = m → FiniteFundamentalGroupSpace Y → TorsionFreeHomologySpace Y →
      TrivialFirstHomologySpace Y
  suffices h : ∀ m, P m by exact h (Nat.card X) X rfl hFin hTF
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro Y _ _ hm hF hT
    let _ := hF
    let _ := hT
    cases isEmpty_or_nonempty Y with
    | inl hE =>
      let _ := hE
      exact ⟨isEmpty_singularHomology_subsingleton ℤ 1⟩
    | inr hN =>
      obtain ⟨y⟩ := hN
      let U := pathComponent y
      let V := Uᶜ
      have hU : IsClopen U := IsClopen.pathComponent y
      have hV : IsClopen V := hU.compl
      have hy : y ∈ U := mem_pathComponent_self y
      have hUV : U ∪ V = univ := union_compl_self U
      have hyV : y ∉ V := by simpa [V] using hy
      have hUVEmpty : IsEmpty (U ∩ V : Set Y) := by
        constructor
        rintro ⟨z, hzU, hzV⟩
        exact hzV hzU
      have hUVH0 := @isEmpty_singularHomology_subsingleton ℤ _ (U ∩ V : Set Y) _ hUVEmpty 0
      have hU₁ : Subsingleton (SingularHomology ℤ U 1) := by
        have : PathConnectedSpace U := isPathConnected_iff_pathConnectedSpace.mp
          (isPathConnected_pathComponent (x := y))
        have := clopen_finiteFundamentalGroup hU
        have := clopen_torsionFreeHomology hU ⟨y, hy⟩
        exact pathConnected_trivialFirstHomology_of_finite_of_torsionFreeHomology.out
      have hV₁ : Subsingleton (SingularHomology ℤ V 1) := by
        cases isEmpty_or_nonempty V with
        | inl hE =>
          let _ := hE
          exact isEmpty_singularHomology_subsingleton ℤ 1
        | inr hN =>
          obtain ⟨v⟩ := hN
          have hCard : Nat.card V < m := by
            rw [← hm]
            let _ := Fintype.ofFinite Y
            let _ := Fintype.ofFinite V
            rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
            exact Fintype.card_subtype_lt hyV
          exact (ih (Nat.card V) hCard V rfl (clopen_finiteFundamentalGroup hV)
            (clopen_torsionFreeHomology hV v)).out
      refine ⟨⟨fun a b ↦ ?_⟩⟩
      have zero_of (c : SingularHomology ℤ Y 1) : c = 0 := by
        have hc : mayerVietorisBoundary ℤ hU.2 hV.2 hUV 0 c = 0 := hUVH0.elim _ _
        obtain ⟨p, hp⟩ := (mayerVietoris_exact_right ℤ hU.2 hV.2 hUV 0 c).mp hc
        have hp₀ : p = 0 := Prod.ext (hU₁.elim _ _) (hV₁.elim _ _)
        simpa only [Nat.reduceAdd, hp₀, map_zero] using hp.symm
      rw [zero_of a, zero_of b]

section RationalCoefficients

/-- Coefficient inclusion on concrete singular chains. -/
private noncomputable def ratChain (n : ℕ) : ConcreteChain ℤ X n →+ ConcreteChain ℚ X n :=
  Finsupp.mapRange.addMonoidHom (Int.castAddHom ℚ)

private theorem ratChain_injective (n : ℕ) :
    Function.Injective (ratChain (X := X) n) :=
  Finsupp.mapRange_injective _ (Int.cast_zero : ((0 : ℤ) : ℚ) = 0) Int.cast_injective

private theorem ratChain_single (n : ℕ) (s : C(StdSimplex ℝ (Fin (n + 1)), X)) (r : ℤ) :
    ratChain n (Finsupp.single s r) = Finsupp.single s (r : ℚ) := by
  change Finsupp.mapRange (Int.castAddHom ℚ) (map_zero _) (Finsupp.single s r) = _
  rw [Finsupp.mapRange_single]
  rfl

private theorem ratChain_concreteBoundary (n : ℕ) (z : ConcreteChain ℤ X (n + 1)) :
    ratChain n (concreteBoundary ℤ X n z) = concreteBoundary ℚ X n (ratChain (n + 1) z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | single s r =>
    rw [concreteBoundary_single, ratChain_single, concreteBoundary_single, map_sum]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    simp only [Finsupp.smul_single, smul_eq_mul, ratChain_single, Int.cast_mul, Int.cast_pow,
      Int.cast_neg, Int.cast_one]

/-- A rational chain becomes integral after multiplication by a nonzero natural number. -/
private theorem ratChain_clear_denominators (n : ℕ) (z : ConcreteChain ℚ X n) :
    ∃ k : ℕ, k ≠ 0 ∧ ∃ w : ConcreteChain ℤ X n, ratChain n w = k • z := by
  induction z using Finsupp.induction_linear with
  | zero => exact ⟨1, one_ne_zero, 0, by simp only [map_zero, smul_zero]⟩
  | add a b ha hb =>
    obtain ⟨k, hk, u, hu⟩ := ha
    obtain ⟨l, hl, v, hv⟩ := hb
    refine ⟨k * l, mul_ne_zero hk hl, l • u + k • v, ?_⟩
    simp only [map_add, map_nsmul, hu, hv, smul_add, smul_smul, Nat.mul_comm l k]
  | single s q =>
    refine ⟨q.den, q.den_ne_zero, Finsupp.single s q.num, ?_⟩
    simp only [ratChain_single, Finsupp.smul_single, nsmul_eq_mul]
    congr 1
    have hden : (q.den : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr q.den_ne_zero
    simpa only [mul_comm] using ((eq_div_iff hden).mp (Rat.num_div_den q).symm).symm

private theorem rationalBoundary_of_cycle [RationallyAcyclicSpace X]
    (z : ConcreteChain ℚ X 1) (hz : concreteBoundary ℚ X 0 z = 0) :
    ∃ w : ConcreteChain ℚ X 2, concreteBoundary ℚ X 1 w = z := by
  let K := concreteSingularChainComplex ℚ X
  let S := K.sc' 2 1 0
  let e : SingularHomology ℚ X 1 ≅ S.homology :=
    singularHomologyIsoConcrete ℚ X 1 ≪≫
      ShortComplex.homologyMapIso (K.isoSc' 2 1 0 (by simp) (by simp))
  let : Subsingleton (SingularHomology ℚ X 1) :=
    RationallyAcyclicSpace.vanish 1 (by simp only [Std.le_refl])
  have hS : Limits.IsZero S.homology := ModuleCat.isZero_iff_subsingleton.mpr
    (e.toLinearEquiv.symm.toEquiv.subsingleton)
  have hExact : S.Exact := S.exact_iff_isZero_homology.mpr hS
  have hEx := (ShortComplex.ShortExact.moduleCat_exact_iff_function_exact S).mp hExact
  have hz' : S.g z = 0 := by
    change (K.d 1 0) z = 0
    rw [concreteSingularChainComplex_d_succ]
    exact hz
  obtain ⟨w, hw⟩ := (hEx z).mp hz'
  change (K.d 2 1) w = z at hw
  rw [concreteSingularChainComplex_d_succ] at hw
  exact ⟨w, hw⟩

/-- Rational acyclicity forces every class in first integral homology to be torsion. -/
theorem rationallyAcyclic_firstHomology_torsion [RationallyAcyclicSpace X]
    (a : SingularHomology ℤ X 1) : ∃ k : ℕ, k ≠ 0 ∧ k • a = 0 := by
  let e := singularHomologyOneEquivConcreteH1 X
  obtain ⟨z, hz⟩ := Submodule.Quotient.mk_surjective _ (e a)
  have hQz : concreteBoundary ℚ X 0 (ratChain 1 z.val) = 0 := by
    rw [← ratChain_concreteBoundary, LinearMap.mem_ker.mp z.property, map_zero]
  obtain ⟨b, hb⟩ := rationalBoundary_of_cycle _ hQz
  obtain ⟨k, hk, w, hw⟩ := ratChain_clear_denominators 2 b
  have hkw : concreteBoundary ℤ X 1 w = k • z.val := by
    apply ratChain_injective 1
    rw [ratChain_concreteBoundary, hw, map_nsmul, map_nsmul, hb]
  refine ⟨k, hk, e.injective ?_⟩
  rw [map_nsmul, map_zero, ← hz, ← Submodule.Quotient.mk_smul]
  rw [← Submodule.Quotient.mk_zero, concreteH1_mk_eq_iff]
  change k • z.val - 0 ∈ LinearMap.range (concreteBoundary ℤ X 1)
  rw [sub_zero]
  exact ⟨w, hkw⟩

/-- A rationally acyclic space with torsion-free homology has trivial integral first homology. -/
theorem trivialFirstHomology_of_rationallyAcyclic_of_torsionFreeHomology
    [RationallyAcyclicSpace X] [hTF : TorsionFreeHomologySpace X] : TrivialFirstHomologySpace X :=
  ⟨⟨fun a b ↦ by
    have zero_of (c : SingularHomology ℤ X 1) : c = 0 := by
      obtain ⟨k, hk, hc⟩ := rationallyAcyclic_firstHomology_torsion c
      exact hTF.out 1 c k hk hc
    rw [zero_of a, zero_of b]⟩⟩

private noncomputable def hurewiczAbelianOfPathConnected [PathConnectedSpace X]
    [hAb : AbelianFundamentalGroupSpace X] (x : X) :
    FundamentalGroup X x ≃* Multiplicative (SingularHomology ℤ X 1) := by
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let lift : Group.Abelianization (FundamentalGroup X x) →* FundamentalGroup X x :=
    Group.Abelianization.lift (MonoidHom.id _)
  have hinj : Function.Injective (Group.Abelianization.of :
      FundamentalGroup X x →* Group.Abelianization (FundamentalGroup X x)) :=
    Function.LeftInverse.injective (g := lift) (by intro; simp [lift])
  exact (MulEquiv.ofBijective Group.Abelianization.of
    ⟨hinj, Group.Abelianization.surjective_of _⟩).trans (hurewiczH1 x)

/-- A rationally acyclic space with finitely generated abelian fundamental group has finite
fundamental group. -/
theorem finiteFundamentalGroup_of_rationallyAcyclic_of_abelian_of_fg
    [hR : RationallyAcyclicSpace X] [hAb : AbelianFundamentalGroupSpace X]
    [hFG : FinitelyGeneratedFundamentalGroupSpace X] : FiniteFundamentalGroupSpace X := by
  let _ := hR.pathConnected
  refine ⟨fun x ↦ ?_⟩
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let _ := hFG.out x
  let e := hurewiczAbelianOfPathConnected x
  refine CommGroup.finite_of_fg_isMulTorsion _ fun g ↦ isOfFinOrder_iff_pow_eq_one.mpr ?_
  obtain ⟨k, hk, h₀⟩ := rationallyAcyclic_firstHomology_torsion (e g).toAdd
  refine ⟨k, Nat.pos_of_ne_zero hk, e.injective ?_⟩
  rw [map_pow, map_one]
  exact h₀

end RationalCoefficients

section FiniteGeneration

private theorem moduleFinite_homology_zero [Finite X] :
    Module.Finite ℤ (SingularHomology ℤ X 0) := by
  let J := ZerothHomotopy (TopCat.of X)
  let : Finite J := Finite.of_surjective ZerothHomotopy.mk ZerothHomotopy.mk_surjective
  let e : SingularHomology ℤ X 0 ≅ ModuleCat.of ℤ (J →₀ ℤ) :=
    (TopCat.of X).singularHomology₀Iso (ModuleCat.of ℤ (ULift.{u} ℤ)) ≪≫ sigmaULiftIsoFinsupp ℤ J
  exact Module.Finite.equiv e.toLinearEquiv.symm

private theorem exists_minimal_openCover' {Y : Type u} [TopologicalSpace Y]
    [PartialOrder Y] [Topology.IsUpperSet Y] [Finite Y] [Nonempty Y] :
    ∃ b : Y, IsOpen (Ici b) ∧ IsOpen ({b}ᶜ : Set Y) ∧ Ici b ∪ {b}ᶜ = univ := by
  classical
  obtain ⟨x⟩ := (inferInstance : Nonempty Y)
  obtain ⟨a, _, ha⟩ := Finite.exists_le_maximal
    (α := Yᵒᵈ) (p := fun _ ↦ True) (a := OrderDual.toDual x) trivial
  let b : Y := OrderDual.ofDual a
  have hb : IsMin b := fun _ h ↦ ha.2 trivial h
  refine ⟨b, Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici b),
    ((isClosed_singleton_iff_isMin b).2 hb).isOpen_compl, eq_univ_of_forall ?_⟩
  intro y
  by_cases h : y = b
  · subst y
    exact Or.inl (mem_Ici.mpr le_rfl)
  · exact Or.inr (by simpa only [mem_compl_iff, mem_singleton_iff] using h)

/-- Every integral homology group of a finite T₀ space is finitely generated. Induct on the
number of points using Mayer–Vietoris for a minimal point's principal upset and the open
complement of its singleton. -/
theorem moduleFinite_singularHomology [Finite X] [T0Space X] (n : ℕ) :
    Module.Finite ℤ (SingularHomology ℤ X n) := by
  classical
  let P (m : ℕ) := ∀ (Y : Type u) [TopologicalSpace Y] [Finite Y] [T0Space Y],
    Nat.card Y = m → ∀ k, Module.Finite ℤ (SingularHomology ℤ Y k)
  suffices h : ∀ m, P m by exact h (Nat.card X) X rfl n
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro Y _ _ _ hm
    rintro (_ | k)
    · exact moduleFinite_homology_zero
    cases isEmpty_or_nonempty Y with
    | inl hE =>
      let _ := hE
      let _ := isEmpty_singularHomology_subsingleton ℤ (X := Y) (k + 1)
      infer_instance
    | inr hN =>
      let _ := hN
      let _ := specializationOrder Y
      let _ := isUpperSet_specializationOrder Y
      obtain ⟨b, hU, hV, hUV⟩ := exists_minimal_openCover' (Y := Y)
      let U := Ici b
      let V : Set Y := {b}ᶜ
      let : ContractibleSpace U := FinitePoset.contractibleSpace_Ici b
      let : Subsingleton (SingularHomology ℤ U (k + 1)) :=
        contractible_singularHomology_subsingleton ℤ (Nat.succ_pos _)
      let _ := Fintype.ofFinite Y
      let _ := Fintype.ofFinite V
      let _ := Fintype.ofFinite (U ∩ V : Set Y)
      have hcard : Nat.card V < m := by
        rw [← hm, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
        exact Fintype.card_subtype_lt (show b ∉ V by simp [V])
      have hcardUV : Nat.card (U ∩ V : Set Y) < m := by
        rw [← hm, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
        exact Fintype.card_subtype_lt (show b ∉ (U ∩ V : Set Y) by simp [V])
      let _ := ih (Nat.card V) hcard V rfl (k + 1)
      let _ := ih (Nat.card (U ∩ V : Set Y)) hcardUV (U ∩ V : Set Y) rfl k
      let : Module ℤ (SingularHomology ℤ U (k + 1) × SingularHomology ℤ V (k + 1)) :=
        Prod.instModule
      let _ := isNoetherian_of_range_eq_ker (mayerVietorisOut ℤ U V (k + 1))
        (mayerVietorisBoundary ℤ hU hV hUV k)
        ((LinearMap.exact_iff.mp (mayerVietoris_exact_right ℤ hU hV hUV k)).symm)
      infer_instance

/-- The first integral homology of a finite T₀ space is finitely generated. -/
theorem moduleFinite_firstHomology [Finite X] [T0Space X] :
    Module.Finite ℤ (SingularHomology ℤ X 1) := moduleFinite_singularHomology 1

/-- Homology vanishes in degrees at least the number of points of the finite
space. The cardinal bound decreases on both the complement of a minimal
point and its overlap with the contractible principal upper set. -/
theorem singularHomology_subsingleton_of_card_le [Finite X] [T0Space X]
    (R : Type) [CommRing R] (n : ℕ) (hn : Nat.card X ≤ n) :
    Subsingleton (SingularHomology R X n) := by
  classical
  let P (m : ℕ) := ∀ (Y : Type u) [TopologicalSpace Y] [Finite Y] [T0Space Y],
    Nat.card Y = m → ∀ k, m ≤ k → Subsingleton (SingularHomology R Y k)
  suffices h : ∀ m, P m by exact h _ X rfl n hn
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro Y _ _ _ hm k hk
    cases isEmpty_or_nonempty Y with
    | inl hE =>
      let _ := hE
      exact isEmpty_singularHomology_subsingleton R k
    | inr hN =>
      let _ := hN
      have hm₀ : 0 < m := hm ▸ Nat.card_pos
      obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : k ≠ 0)
      let _ := specializationOrder Y
      let _ := isUpperSet_specializationOrder Y
      obtain ⟨b, hU, hV, hUV⟩ := exists_minimal_openCover' (Y := Y)
      let U := Ici b
      let V : Set Y := {b}ᶜ
      let : ContractibleSpace U := FinitePoset.contractibleSpace_Ici b
      let : Subsingleton (SingularHomology R U (k + 1)) :=
        contractible_singularHomology_subsingleton R (Nat.succ_pos _)
      let _ := Fintype.ofFinite Y
      have card_lt (S : Set Y) (hs : b ∉ S) : Nat.card S < m := by
        let _ := Fintype.ofFinite S
        rw [← hm, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
        exact Fintype.card_subtype_lt hs
      have hVcard := card_lt V (by simp [V])
      have hIcard := card_lt (U ∩ V) (by simp [V])
      let : Subsingleton (SingularHomology R V (k + 1)) :=
        ih _ hVcard V rfl _ (by omega)
      let : Subsingleton (SingularHomology R (U ∩ V : Set Y) k) :=
        ih _ hIcard (U ∩ V : Set Y) rfl _ (by omega)
      refine ⟨fun x y ↦ sub_eq_zero.mp ?_⟩
      obtain ⟨p, hp⟩ := (mayerVietoris_exact_right R hU hV hUV k (x - y)).mp
        (Subsingleton.elim _ _)
      rw [show p = 0 from Subsingleton.elim _ _, map_zero] at hp
      exact hp.symm

/-- An abelian torsion-free fundamental group of a finite space is a finite-rank
integer lattice. The rank comes from integral first homology on the path component. -/
theorem exists_fundamentalGroup_lattice [Finite X] [T0Space X]
    [LocallyPathConnectedSpace X] [hAb : AbelianFundamentalGroupSpace X]
    [hTF : TorsionFreeFundamentalGroupSpace X] (x : X) :
    ∃ r : ℕ, Nonempty (FundamentalGroup X x ≃* Multiplicative (Fin r → ℤ)) := by
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let lift : Group.Abelianization (FundamentalGroup X x) →* FundamentalGroup X x :=
    Group.Abelianization.lift (MonoidHom.id _)
  have hinj : Function.Injective (Group.Abelianization.of :
      FundamentalGroup X x →* Group.Abelianization (FundamentalGroup X x)) :=
    Function.LeftInverse.injective (g := lift) (by intro; simp [lift])
  let e := (MulEquiv.ofBijective Group.Abelianization.of
    ⟨hinj, Group.Abelianization.surjective_of _⟩).trans (hurewiczH1PathComponent x)
  let H := SingularHomology ℤ (pathComponent x) 1
  let : Module.Finite ℤ H := moduleFinite_firstHomology
  let : Module.IsTorsionFree ℤ H := Module.IsTorsionFree.of_smul_eq_zero fun k h hk ↦ by
    by_cases hk₀ : k = 0
    · exact Or.inl hk₀
    right
    have hn : k.natAbs • h = 0 := natAbs_nsmul_eq_zero.mpr
      ((int_smul_eq_zsmul (inferInstance : Module ℤ H) k h).symm.trans hk)
    let g := e.symm (Multiplicative.ofAdd h)
    have hg : g ^ k.natAbs = 1 := by
      apply e.injective
      rw [map_pow, MulEquiv.apply_symm_apply, map_one]
      exact congrArg Multiplicative.ofAdd hn
    have h₁ := hTF.out x g k.natAbs (Int.natAbs_ne_zero.mpr hk₀) hg
    simpa [g] using congrArg (fun v ↦ (e v).toAdd) h₁
  let b := Module.finBasis ℤ H
  exact ⟨_, ⟨e.trans b.equivFun.toAddEquiv.toMultiplicative⟩⟩

/-- Rationally acyclic finite T₀ spaces with abelian fundamental group have finite
fundamental group. -/
theorem finiteFundamentalGroup_of_rationallyAcyclic_of_abelian [Finite X] [T0Space X]
    [hR : RationallyAcyclicSpace X] [AbelianFundamentalGroupSpace X] :
    FiniteFundamentalGroupSpace X := by
  let _ := hR.pathConnected
  let : AddGroup.FG (SingularHomology ℤ X 1) := by
    let H := SingularHomology ℤ X 1
    have hm : H.isModule = AddCommGroup.toIntModule (↑H : Type u) := Subsingleton.elim _ _
    have hf : @Module.Finite ℤ H _ _ H.isModule := moduleFinite_firstHomology
    have hf' : @Module.Finite ℤ H _ _ (AddCommGroup.toIntModule _) := hm ▸ hf
    exact Module.Finite.iff_addGroup_fg.mp hf'
  have hT : IsAddTorsion (SingularHomology ℤ X 1) := by
    intro a
    obtain ⟨k, hk, ha⟩ := rationallyAcyclic_firstHomology_torsion a
    exact isOfFinAddOrder_iff_nsmul_eq_zero.mpr ⟨k, Nat.pos_of_ne_zero hk, ha⟩
  let _ := AddCommGroup.finite_of_fg_isAddTorsion _ hT
  exact ⟨fun x ↦ Finite.of_injective
    ((hurewiczAbelianOfPathConnected x).toEquiv.trans Multiplicative.toAdd).toFun
    ((hurewiczAbelianOfPathConnected x).toEquiv.trans Multiplicative.toAdd).injective⟩

end FiniteGeneration

end TopologyByExample.FiniteT0

end

end _Consolidated_003

-- Source: TopologyByExample.Slices.FiniteT0.Aspherical.AbelianDecomposition
section _Consolidated_004

/-!
# Free and finite factors of a finitely generated abelian group

The classification of finitely generated abelian groups gives a product of
a finite power of the integers with a finite group. We lift both factors to
the universe of the original group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

universe u

/-- A finitely generated commutative group splits as a finite power of the integers
times a finite commutative group. Both factors can be taken in the original universe. -/
theorem exists_mulEquiv_prod_integer_finite (G : Type u) [CommGroup G] [Group.FG G] :
    ∃ (r : ℕ) (F : Type u) (_ : CommGroup F) (_ : Finite F),
      Nonempty (G ≃* ULift.{u} (Fin r → Multiplicative ℤ) × F) := by
  classical
  obtain ⟨ι, j, hι, hj, p, hp, e, ⟨g⟩⟩ := CommGroup.equiv_free_prod_prod_multiplicative_zmod G
  let (i : ι) : NeZero (p i ^ e i) := ⟨pow_ne_zero _ (hp i).ne_zero⟩
  let F := ULift.{u} ((i : ι) → Multiplicative (ZMod (p i ^ e i)))
  refine ⟨Fintype.card j, F, inferInstance, inferInstance, ⟨g.trans ?_⟩⟩
  exact ((MulEquiv.arrowCongr (Fintype.equivFin j) (MulEquiv.refl _)).trans
    MulEquiv.ulift.symm).prodCongr MulEquiv.ulift.symm


namespace FiniteT0

variable {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
variable [hAb : AbelianFundamentalGroupSpace X]

/-- The abelian fundamental group of a path-connected finite T₀ space is
finitely generated. -/
theorem groupFG_fundamentalGroup_of_abelian (x : X) : Group.FG (FundamentalGroup X x) := by
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let H := SingularHomology ℤ X 1
  have hm : H.isModule = AddCommGroup.toIntModule (↑H : Type u) := Subsingleton.elim _ _
  have hf : @Module.Finite ℤ H _ _ H.isModule := moduleFinite_firstHomology
  have hf' : @Module.Finite ℤ H _ _ (AddCommGroup.toIntModule _) := hm ▸ hf
  let : Group.FG (Multiplicative H) :=
    AddGroup.fg_iff_mul_fg.mp (Module.Finite.iff_addGroup_fg.mp hf')
  let e := Group.Abelianization.equivOfComm.trans (hurewiczH1 x)
  exact Group.fg_of_surjective (f := e.symm.toMonoidHom) e.symm.surjective

/-- The abelian fundamental group of a path-connected finite T₀ space is a
finite-rank integer lattice times a finite commutative group. -/
theorem exists_fundamentalGroup_mulEquiv_prod_integer_finite (x : X) :
    ∃ (r : ℕ) (F : Type u) (_ : CommGroup F) (_ : Finite F),
      Nonempty (FundamentalGroup X x ≃* ULift.{u} (Fin r → Multiplicative ℤ) × F) := by
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let : Group.FG (FundamentalGroup X x) := groupFG_fundamentalGroup_of_abelian x
  exact exists_mulEquiv_prod_integer_finite (FundamentalGroup X x)

end FiniteT0

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Slices.FiniteT0.BouquetClassifyingMap
section _Consolidated_005

/-!
# Maps out of bouquets representing a free fundamental group

A family of based loops defines a map out of a bouquet of circles. The
effect on fundamental groups is computed by lifting the petals to the
Cayley tree. This gives a continuous map inducing any chosen free basis
of a fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open scoped unitInterval

namespace TopologyByExample.Bouquet

universe u v

variable {ι : Type u} {X : Type v} [TopologicalSpace X] {x : X}

/-- The standard path winding once along a petal, based at the common vertex. -/
def petalLoop (i : ι) : Path (center : Bouquet ι) center where
  toFun := petal i
  continuous_toFun := continuous_petal i
  source' := petal_zero i
  target' := petal_one i

/-- The Cayley-tree fundamental-group equivalence sends a positive petal to the inverse
generator, with the convention that monodromy gives a group opposite. -/
theorem fundamentalGroupMulEquiv_petal (i : ι) :
    fundamentalGroupMulEquiv (.fromPath (.mk (petalLoop i))) = (FreeGroup.of i)⁻¹ := by
  let : ContractibleSpace (CayleyTree ι) := CayleyTree.contractibleSpace
  let : SimplyConnectedSpace (CayleyTree ι) := CWComplexes.contractible_simplyConnected
  let edge : C(I, CayleyTree ι) := ⟨CayleyTree.edge 1 i, CayleyTree.continuous_edge 1 i⟩
  have hlift : CayleyTree.proj ∘ edge = petalLoop i := by
    funext t
    exact CayleyTree.proj_edge 1 i t
  have h0 : edge 0 = CayleyTree.vertex 1 := CayleyTree.edge_zero 1 i
  have h1 : edge 1 = FreeGroup.of i • CayleyTree.vertex 1 := by
    simp only [ContinuousMap.coe_mk, CayleyTree.edge_one, one_mul, CayleyTree.smul_vertex, mul_one,
        edge]
  let b : (CayleyTree.proj (ι := ι)) ⁻¹' {center} := ⟨CayleyTree.vertex 1, rfl⟩
  have he :=
    CayleyTree.isQuotientCoveringMap_proj.fundamentalGroupToMulOpposite_apply_mk_eq
      (e := b) (g := FreeGroup.of i) hlift h0 h1
  exact congrArg (mulOppositeInvEquiv (FreeGroup ι)) he

/-- The function specified by looping along each petal. -/
@[expose] def loopValues (loops : ι → Path x x) : Bouquet ι → X
  | center => x
  | pt i r => loops i ⟨r, r.property.1.le, r.property.2.le⟩

private theorem loopValues_petal (loops : ι → Path x x) (i : ι) (t : I) :
    loopValues loops (petal i t) = loops i t := by
  by_cases ht : 0 < t.val ∧ t.val < 1
  · rw [petal_of_mem_Ioo i ht.1 ht.2]; rfl
  · rw [petal_of_not_mem_Ioo i ht]
    rcases not_and_or.mp ht with h0 | h1
    · have h : t = 0 := Subtype.ext (le_antisymm (le_of_not_gt h0) t.property.1)
      subst t
      exact (loops i).source.symm
    · have h : t = 1 := Subtype.ext (le_antisymm t.property.2 (le_of_not_gt h1))
      subst t
      exact (loops i).target.symm

/-- Map a bouquet into any based space by sending each petal along a specified loop. -/
@[expose] def mapLoops (loops : ι → Path x x) : C(Bouquet ι, X) where
  toFun := loopValues loops
  continuous_toFun := (continuous_iff _).mpr fun i ↦ by
    have h : loopValues loops ∘ petal i = loops i := funext (loopValues_petal loops i)
    rw [h]
    exact (loops i).continuous

/-- The bouquet map preserves the vertex as basepoint. -/
theorem mapLoops_center (loops : ι → Path x x) : mapLoops loops center = x := rfl

/-- On petals the bouquet map recovers the specified loops. -/
theorem mapLoops_petal (loops : ι → Path x x) (i : ι) (t : I) :
    mapLoops loops (petal i t) = loops i t :=
  loopValues_petal loops i t

/-- The induced pointed fundamental-group homomorphism sends petal classes to the specified
loop classes. -/
theorem mapOfEq_mapLoops_petal (loops : ι → Path x x) (i : ι) :
    FundamentalGroup.mapOfEq (mapLoops loops) (mapLoops_center loops)
        (.fromPath (.mk (petalLoop i))) = .fromPath (.mk (loops i)) := by
  rw [FundamentalGroup.mapOfEq_apply]
  congr 1
  apply congrArg Path.Homotopic.Quotient.mk
  ext t
  exact mapLoops_petal loops i t

/-- Given a free basis of the target fundamental group, a based bouquet map induces the
chosen group isomorphism. -/
theorem exists_map_inducing_fundamentalGroup_equiv
    (e : FreeGroup ι ≃* FundamentalGroup X x) :
    ∃ (f : C(Bouquet ι, X)) (hf : f center = x),
      FundamentalGroup.mapOfEq f hf = (fundamentalGroupMulEquiv.trans e).toMonoidHom := by
  classical
  have reps (i : ι) :
      ∃ l : Path x x, FundamentalGroup.fromPath (.mk l) = (e (FreeGroup.of i))⁻¹ := by
    obtain ⟨l, hl⟩ := Quotient.exists_rep ((e (FreeGroup.of i))⁻¹).asHom
    refine ⟨l, ?_⟩
    change FundamentalGroup.fromPath (.mk l) =
      FundamentalGroup.fromPath ((e (FreeGroup.of i))⁻¹).asHom
    exact congrArg FundamentalGroup.fromPath hl
  choose loops hloops using reps
  refine ⟨mapLoops loops, mapLoops_center loops, ?_⟩
  let b := fundamentalGroupMulEquiv (ι := ι)
  have h : (FundamentalGroup.mapOfEq (mapLoops loops) (mapLoops_center loops)).comp
      b.symm.toMonoidHom = e.toMonoidHom := by
    apply FreeGroup.ext_hom
    intro i
    have hp : b.symm (FreeGroup.of i) = (FundamentalGroup.fromPath (.mk (petalLoop i)))⁻¹ := by
      apply b.injective
      rw [map_inv, MulEquiv.apply_symm_apply]
      change FreeGroup.of i = (fundamentalGroupMulEquiv (.fromPath (.mk (petalLoop i))))⁻¹
      rw [fundamentalGroupMulEquiv_petal, inv_inv]
    change FundamentalGroup.mapOfEq (mapLoops loops) (mapLoops_center loops)
        (b.symm (FreeGroup.of i)) = e (FreeGroup.of i)
    rw [hp, map_inv, mapOfEq_mapLoops_petal, hloops, inv_inv]
  apply MonoidHom.ext
  intro g
  have he := DFunLike.congr_fun h (b g)
  change FundamentalGroup.mapOfEq (mapLoops loops) (mapLoops_center loops)
    (b.symm (b g)) = e (b g) at he
  simpa only [MulEquiv.toMonoidHom_eq_coe, MulEquiv.toMonoidHom_trans, MonoidHom.coe_comp,
      MonoidHom.coe_ofClass, Function.comp_apply, MulEquiv.symm_apply_apply] using he

end TopologyByExample.Bouquet

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- The map on cubical homotopy classes induced by a pointed continuous map. -/
def pointedHomotopyGroupMap (f : C(X, Y)) {x : X} {y : Y} (h : f x = y) (n : ℕ) :
    HomotopyGroup.Pi n X x → HomotopyGroup.Pi n Y y :=
  Quotient.map (fun l ↦ ⟨f.comp l.val, fun t ht ↦
    (congrArg f (l.property t ht)).trans h⟩) fun _ _ hl ↦ hl.map (·.compContinuousMap f)

/-- The singular-homology invariance statement for weak homotopy equivalences of
path-connected aspherical spaces. -/
def AsphericalWeakComparisonHomology : Prop :=
  ∀ (A B : Type u) [TopologicalSpace A] [TopologicalSpace B]
    [PathConnectedSpace A] [PathConnectedSpace B],
    AsphericalSpace A → AsphericalSpace B →
    ∀ f : C(A, B), (∀ z, Function.Bijective (FundamentalGroup.map f z)) →
      (∀ z n, 2 ≤ n → Function.Bijective (pointedHomotopyGroupMap f (x := z) rfl n)) →
      ∀ (R : Type) [CommRing R] (n : ℕ),
        Function.Bijective (singularHomologyMap R f n)

/-- An isomorphism on fundamental groups transports along any change of source basepoint
by a path. -/
theorem fundamentalGroupMap_bijective_of_path (f : C(X, Y)) {x x' : X}
    (p : Path x x') (h : Function.Bijective (FundamentalGroup.map f x)) :
    Function.Bijective (FundamentalGroup.map f x') := by
  let α : FundamentalGroupoid.mk x ≅ FundamentalGroupoid.mk x' :=
    (CategoryTheory.Groupoid.isoEquivHom _ _).symm ⟦p⟧
  let F := FundamentalGroupoid.map f
  let e := α.conj
  let e' := (F.mapIso α).conj
  have he : ⇑(FundamentalGroup.map f x') =
      e' ∘ FundamentalGroup.map f x ∘ e.symm := by
    funext g
    apply CategoryTheory.End.ext
    change F.map g.asHom = (e' (F.mapEnd _ (e.symm g))).asHom
    simpa only [e, e', MulEquiv.apply_symm_apply] using
      F.map_conj α (e.symm g)
  rw [he]
  exact e'.bijective.comp (h.comp e.symm.bijective)

/-- A free fundamental group of a path-connected finite space has a finite free basis. -/
theorem FiniteT0.finite_freeFundamentalGroupGenerators [Finite X] [T0Space X]
    [PathConnectedSpace X] (x : X) [IsFreeGroup (FundamentalGroup X x)] :
    Finite (IsFreeGroup.Generators (FundamentalGroup X x)) := by
  let : Module.Finite ℤ (SingularHomology ℤ X 1) := FiniteT0.moduleFinite_firstHomology
  let e := (hurewiczH1 x).symm.trans
    ((IsFreeGroup.mulEquiv (FundamentalGroup X x)).symm.abelianizationCongr.trans
      (freeGroupAbelianizationEquiv _))
  let e' : SingularHomology ℤ X 1 ≃ₗ[ℤ]
      (IsFreeGroup.Generators (FundamentalGroup X x) →₀ ℤ) :=
    e.toAdditive.toIntLinearEquiv
  let : Module.Finite ℤ (IsFreeGroup.Generators (FundamentalGroup X x) →₀ ℤ) :=
    Module.Finite.equiv e'
  let b : Module.Basis (IsFreeGroup.Generators (FundamentalGroup X x)) ℤ
      (IsFreeGroup.Generators (FundamentalGroup X x) →₀ ℤ) := Finsupp.basisSingleOne
  exact b.finite_index_of_rank_lt_aleph0 (Module.rank_lt_aleph0 ℤ _)

/-- A based map from the bouquet on a free basis to an aspherical space induces bijections
on the fundamental group and all the higher homotopy groups at the displayed basepoint. -/
theorem Bouquet.exists_map_with_homotopyGroup_bijective {ι : Type v} (x : X)
    (ha : AsphericalSpace X) (e : FreeGroup ι ≃* FundamentalGroup X x) :
    ∃ (f : C(Bouquet ι, X)) (hf : f center = x),
      Function.Bijective (FundamentalGroup.mapOfEq f hf) ∧
        ∀ n, 2 ≤ n → Function.Bijective (pointedHomotopyGroupMap f hf n) := by
  obtain ⟨f, hf, he⟩ := exists_map_inducing_fundamentalGroup_equiv e
  refine ⟨f, hf, ?_, fun n hn ↦ ?_⟩
  · rw [he]
    exact (fundamentalGroupMulEquiv.trans e).bijective
  · let : Subsingleton (HomotopyGroup.Pi n (Bouquet ι) center) :=
      (asphericalSpace (ι := ι)).out center n hn
    let : Subsingleton (HomotopyGroup.Pi n X x) := ha.out x n hn
    exact ⟨fun _ _ _ ↦ Subsingleton.elim _ _, fun _ ↦ ⟨default, Subsingleton.elim _ _⟩⟩

/-- For an aspherical space with a chosen free fundamental group, the bouquet comparison
induces isomorphisms on all positive homotopy groups at every source basepoint. -/
theorem Bouquet.exists_weakComparison {ι : Type v} (x : X)
    (ha : AsphericalSpace X) (e : FreeGroup ι ≃* FundamentalGroup X x) :
    ∃ (f : C(Bouquet ι, X)), f center = x ∧
      (∀ z, Function.Bijective (FundamentalGroup.map f z)) ∧
      (∀ z n, 2 ≤ n → Function.Bijective (pointedHomotopyGroupMap f (x := z) rfl n)) := by
  obtain ⟨f, hf, h₁, _⟩ := exists_map_with_homotopyGroup_bijective x ha e
  refine ⟨f, hf, fun z ↦ ?_, fun z n hn ↦ ?_⟩
  · apply fundamentalGroupMap_bijective_of_path f (PathConnectedSpace.somePath center z)
    let c := (CategoryTheory.eqToIso (congrArg FundamentalGroupoid.mk hf)).conj
    have hc : ⇑(FundamentalGroup.map f center) = c.symm ∘ FundamentalGroup.mapOfEq f hf := by
      funext g
      change _ = c.symm (c (FundamentalGroup.map f center g))
      rw [MulEquiv.symm_apply_apply]
    rw [hc]
    exact c.symm.bijective.comp h₁
  · let : Subsingleton (HomotopyGroup.Pi n (Bouquet ι) z) :=
      (asphericalSpace (ι := ι)).out z n hn
    let : Subsingleton (HomotopyGroup.Pi n X (f z)) := ha.out (f z) n hn
    exact ⟨fun _ _ _ ↦ Subsingleton.elim _ _, fun _ ↦ ⟨default, Subsingleton.elim _ _⟩⟩

/-- Weak homotopy invariance would identify the homology of a path-connected
aspherical space with the homology of the bouquet on a free basis. -/
theorem Bouquet.exists_homologyEquiv_of_weakComparisonHomology
    (invariance : AsphericalWeakComparisonHomology.{u})
    [PathConnectedSpace X] {ι : Type u} (x : X) (ha : AsphericalSpace X)
    (e : FreeGroup ι ≃* FundamentalGroup X x) :
    ∀ (R : Type) [CommRing R] (n : ℕ),
      Nonempty (SingularHomology R (Bouquet ι) n ≃ₗ[R] SingularHomology R X n) := by
  obtain ⟨f, _, h₁, h₂⟩ := exists_weakComparison x ha e
  intro R _ n
  exact ⟨LinearEquiv.ofBijective _ (invariance (Bouquet ι) X asphericalSpace ha f h₁ h₂ R n)⟩

/-- Weak homotopy invariance for path-connected aspherical spaces implies the
acyclicity of a simply connected aspherical space by comparison with a point. -/
theorem acyclic_of_simplyConnected_aspherical_of_weakComparisonHomology
    (invariance : AsphericalWeakComparisonHomology.{u})
    [SimplyConnectedSpace X] (ha : AsphericalSpace X) : AcyclicSpace X := by
  let x : X := Classical.choice (inferInstance : Nonempty X)
  let f : C(PUnit.{u + 1}, X) := ContinuousMap.const _ x
  let : SimplyConnectedSpace PUnit.{u + 1} := CWComplexes.contractible_simplyConnected
  have ha' : AsphericalSpace PUnit.{u + 1} := CWComplexes.contractible_aspherical
  have h₁ (z : PUnit.{u + 1}) : Function.Bijective (FundamentalGroup.map f z) :=
    ⟨fun _ _ _ ↦ Subsingleton.elim _ _, fun _ ↦ ⟨1, Subsingleton.elim _ _⟩⟩
  have h₂ (z : PUnit.{u + 1}) (n : ℕ) (hn : 2 ≤ n) :
      Function.Bijective (pointedHomotopyGroupMap f (x := z) rfl n) := by
    let : Subsingleton (HomotopyGroup.Pi n PUnit.{u + 1} z) := ha'.out z n hn
    let : Subsingleton (HomotopyGroup.Pi n X (f z)) := ha.out (f z) n hn
    exact ⟨fun _ _ _ ↦ Subsingleton.elim _ _, fun _ ↦ ⟨default, Subsingleton.elim _ _⟩⟩
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  let : Subsingleton (SingularHomology ℤ PUnit.{u + 1} n) :=
    contractible_singularHomology_subsingleton ℤ hn
  exact (invariance _ X ha' ha f h₁ h₂ ℤ n).surjective.subsingleton

assert_standard_axioms FiniteT0.finite_freeFundamentalGroupGenerators
assert_standard_axioms Bouquet.exists_weakComparison
assert_standard_axioms Bouquet.exists_homologyEquiv_of_weakComparisonHomology
assert_standard_axioms acyclic_of_simplyConnected_aspherical_of_weakComparisonHomology

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Slices.FiniteT0.Euler
section _Consolidated_006

/-!
# The Euler characteristic of a finite T₀ space

The rational Euler characteristic of a finite T₀ space is the alternating count of the
nonempty chains of its specialization order.

The proof inducts on the number of points. For a minimal point `b`, the principal upper set
`U = [b, ∞)` is open and contractible, and `V = X ∖ {b}` is open; Mayer–Vietoris for this cover,
with `U ∩ V = (b, ∞)`, gives `χ(X) = χ(V) + 1 - χ((b, ∞))`, which is also the recursion obeyed by
the chain count. The additivity of Euler characteristics along the Mayer–Vietoris sequence is a
rank–nullity computation (Mathlib's `Module.sum_neg_one_pow_finrank_eq_zero_of_exact` concerns
sequences indexed by `Fin`, which does not match the three-periodic indexing here).

## Main definitions and results

* `TopologyByExample.FiniteT0.eulerNumber`: one minus the signed count of the chains of the
  specialization order, that is the alternating count of its nonempty chains.
* `TopologyByExample.FiniteT0.ratEulerSum_eq_eulerNumber`: for a bound at least the number of
  points, the alternating sum of the rational Betti numbers is the Euler number.
* `TopologyByExample.FiniteT0.eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero`.
* `TopologyByExample.FiniteT0.eulerNumber_eq_sum_upHeight`: the closed formula
  `χ(X) = ∑_b h(b)` with `h(b) = 1 - ∑_{c > b} h(c)` (`upHeight_eq`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Module

namespace TopologyByExample.FiniteT0

universe u

/-! ### Euler characteristics of exact sequences -/

section ExactSequence

variable {K : Type*} [DivisionRing K]
  {A B C : ℕ → Type*} [∀ n, AddCommGroup (A n)] [∀ n, Module K (A n)]
  [∀ n, AddCommGroup (B n)] [∀ n, Module K (B n)]
  [∀ n, AddCommGroup (C n)] [∀ n, Module K (C n)]
  [∀ n, Module.Finite K (A n)] [∀ n, Module.Finite K (B n)] [∀ n, Module.Finite K (C n)]

/-- In a long exact sequence `⋯ → A n → B n → C n → A (n - 1) → ⋯ → C 0 → 0` of
finite-dimensional vector spaces whose term `C N` vanishes, the alternating sum of
`dim A n - dim B n + dim C n` over the degrees below `N` vanishes. -/
theorem sum_alternating_finrank_of_exact
    (f : ∀ n, A n →ₗ[K] B n) (g : ∀ n, B n →ₗ[K] C n) (d : ∀ n, C (n + 1) →ₗ[K] A n)
    (hfg : ∀ n, Function.Exact (f n) (g n)) (hgd : ∀ n, Function.Exact (g (n + 1)) (d n))
    (hdf : ∀ n, Function.Exact (d n) (f n)) (hg : Function.Surjective (g 0))
    (N : ℕ) (hN : Subsingleton (C N)) :
    ∑ n ∈ Finset.range N, (-1 : ℤ) ^ n *
      ((finrank K (A n) : ℤ) - finrank K (B n) + finrank K (C n)) = 0 := by
  let r n := finrank K (LinearMap.range (d n))
  let p n := finrank K (LinearMap.range (f n))
  let q n := finrank K (LinearMap.range (g n))
  have hA n : finrank K (A n) = p n + r n := by
    rw [← (f n).finrank_range_add_finrank_ker, LinearMap.exact_iff.mp (hdf n)]
  have hB n : finrank K (B n) = q n + p n := by
    rw [← (g n).finrank_range_add_finrank_ker, LinearMap.exact_iff.mp (hfg n)]
  have hC₀ : finrank K (C 0) = q 0 := by
    change _ = finrank K (LinearMap.range (g 0))
    rw [LinearMap.range_eq_top.mpr hg, finrank_top]
  have hC n : finrank K (C (n + 1)) = r n + q (n + 1) := by
    rw [← (d n).finrank_range_add_finrank_ker, LinearMap.exact_iff.mp (hgd n)]
  have key : ∀ M, ∑ n ∈ Finset.range (M + 1), (-1 : ℤ) ^ n *
      ((finrank K (A n) : ℤ) - finrank K (B n) + finrank K (C n)) = (-1) ^ M * (r M : ℤ) := by
    intro M
    induction M with
    | zero =>
      rw [Finset.sum_range_one, hA, hB, hC₀]
      push_cast
      ring
    | succ M ih =>
      rw [Finset.sum_range_succ, ih, hA, hB, hC]
      push_cast
      ring
  cases N with
  | zero => simp only [Finset.range_zero, Int.reduceNeg, Finset.sum_empty]
  | succ M =>
    rw [key]
    have : r M = 0 := by
      have h1 : r M ≤ finrank K (C (M + 1)) := (d M).finrank_range_le
      rw [finrank_zero_of_subsingleton] at h1
      omega
    simp only [Int.reduceNeg, this, CharP.cast_eq_zero, mul_zero]

end ExactSequence

/-! ### The rational Euler sum and Mayer–Vietoris -/

/-- The alternating sum of the rational Betti numbers in the degrees below `N`. -/
noncomputable def ratEulerSum (X : Type u) [TopologicalSpace X] (N : ℕ) : ℤ :=
  ∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (finrank ℚ (SingularHomology ℚ X n) : ℤ)

/-- Mayer–Vietoris for the rational Euler sum of an open cover, when every rational homology
group involved is finite-dimensional and the homology of the whole space vanishes in degree
`N`. -/
theorem ratEulerSum_mayerVietoris {X : Type u} [TopologicalSpace X] {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [hfX : ∀ n, Module.Finite ℚ (SingularHomology ℚ X n)]
    [hfU : ∀ n, Module.Finite ℚ (SingularHomology ℚ U n)]
    [hfV : ∀ n, Module.Finite ℚ (SingularHomology ℚ V n)]
    [hfI : ∀ n, Module.Finite ℚ (SingularHomology ℚ (U ∩ V : Set X) n)]
    (N : ℕ) (hN : Subsingleton (SingularHomology ℚ X N)) :
    ratEulerSum X N = ratEulerSum U N + ratEulerSum V N - ratEulerSum (U ∩ V : Set X) N := by
  have h := sum_alternating_finrank_of_exact (K := ℚ)
    (A := fun n ↦ SingularHomology ℚ (U ∩ V : Set X) n)
    (B := fun n ↦ SingularHomology ℚ U n × SingularHomology ℚ V n)
    (C := fun n ↦ SingularHomology ℚ X n)
    (fun n ↦ mayerVietorisIn ℚ U V n) (fun n ↦ mayerVietorisOut ℚ U V n)
    (fun n ↦ mayerVietorisBoundary ℚ hU hV hUV n)
    (mayerVietoris_exact_mid ℚ hU hV hUV) (mayerVietoris_exact_right ℚ hU hV hUV)
    (mayerVietoris_exact_left ℚ hU hV hUV) (mayerVietoris_surjective_zero ℚ hU hV hUV) N hN
  simp only [finrank_prod] at h
  unfold ratEulerSum
  rw [← sub_eq_zero, ← h, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib,
    ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun n _ ↦ ?_
  push_cast
  ring

/-- The rational Euler sum of a contractible space is `1` in every positive bound. -/
theorem ratEulerSum_of_contractible (X : Type u) [TopologicalSpace X] [ContractibleSpace X]
    {N : ℕ} (hN : 1 ≤ N) : ratEulerSum X N = 1 := by
  obtain ⟨M, rfl⟩ := Nat.exists_eq_add_of_le' hN
  unfold ratEulerSum
  rw [Finset.sum_range_succ']
  have h0 : finrank ℚ (SingularHomology ℚ X 0) = 1 := by
    rw [(pathConnectedSingularHomologyZeroEquiv ℚ (X := X)).finrank_eq, finrank_self]
  have hpos (n : ℕ) : finrank ℚ (SingularHomology ℚ X (n + 1)) = 0 := by
    have := contractible_singularHomology_subsingleton ℚ (X := X) (n := n + 1) (by omega)
    exact finrank_zero_of_subsingleton
  simp only [Int.reduceNeg, hpos, CharP.cast_eq_zero, mul_zero, Finset.sum_const_zero, pow_zero,
      h0, Nat.cast_one, mul_one, zero_add]

/-- The rational Euler sum vanishes on any space whose homology vanishes below the bound. -/
theorem ratEulerSum_of_subsingleton (X : Type u) [TopologicalSpace X] (N : ℕ)
    (h : ∀ n, Subsingleton (SingularHomology ℚ X n)) : ratEulerSum X N = 0 := by
  unfold ratEulerSum
  refine Finset.sum_eq_zero fun n _ ↦ ?_
  have := h n
  simp only [Int.reduceNeg, finrank_zero_of_subsingleton, CharP.cast_eq_zero, mul_zero]

/-! ### Finite-dimensionality of rational homology -/

section FiniteDimensional

private theorem moduleFinite_ratHomology_zero {X : Type u} [TopologicalSpace X] [Finite X] :
    Module.Finite ℚ (SingularHomology ℚ X 0) := by
  let J := ZerothHomotopy (TopCat.of X)
  let : Finite J := Finite.of_surjective ZerothHomotopy.mk ZerothHomotopy.mk_surjective
  let e : SingularHomology ℚ X 0 ≅ ModuleCat.of ℚ (J →₀ ℚ) :=
    (TopCat.of X).singularHomology₀Iso (ModuleCat.of ℚ (ULift.{u} ℚ)) ≪≫ sigmaULiftIsoFinsupp ℚ J
  exact Module.Finite.equiv e.toLinearEquiv.symm

/-- A nonempty finite space with an upper set topology has a minimal point `b`; its principal
upper set and the complement of `{b}` form an open cover. -/
theorem exists_minimal_openCover {Y : Type u} [TopologicalSpace Y]
    [PartialOrder Y] [Topology.IsUpperSet Y] [Finite Y] [Nonempty Y] :
    ∃ b : Y, (∀ x, x ≤ b → x = b) ∧ IsOpen (Ici b) ∧ IsOpen ({b}ᶜ : Set Y) ∧
      Ici b ∪ {b}ᶜ = univ := by
  classical
  obtain ⟨x⟩ := (inferInstance : Nonempty Y)
  obtain ⟨a, _, ha⟩ := Finite.exists_le_maximal
    (α := Yᵒᵈ) (p := fun _ ↦ True) (a := OrderDual.toDual x) trivial
  let b : Y := OrderDual.ofDual a
  have hb : IsMin b := fun _ h ↦ ha.2 trivial h
  refine ⟨b, fun y hy ↦ le_antisymm hy (hb hy), Topology.IsUpperSet.isOpen_iff_isUpperSet.2
    (IsUpperSet.Ici b), ((isClosed_singleton_iff_isMin b).2 hb).isOpen_compl,
    eq_univ_of_forall ?_⟩
  intro y
  by_cases h : y = b
  · subst y
    exact Or.inl (mem_Ici.mpr le_rfl)
  · exact Or.inr (by simpa only [mem_compl_iff, mem_singleton_iff] using h)

/-- Every rational homology group of a finite T₀ space is finite-dimensional. -/
theorem moduleFinite_ratHomology {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    (n : ℕ) : Module.Finite ℚ (SingularHomology ℚ X n) := by
  classical
  let P (m : ℕ) := ∀ (Y : Type u) [TopologicalSpace Y] [Finite Y] [T0Space Y],
    Nat.card Y = m → ∀ k, Module.Finite ℚ (SingularHomology ℚ Y k)
  suffices h : ∀ m, P m by exact h (Nat.card X) X rfl n
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro Y _ _ _ hm
    rintro (_ | k)
    · exact moduleFinite_ratHomology_zero
    cases isEmpty_or_nonempty Y with
    | inl hE =>
      let _ := hE
      let _ := isEmpty_singularHomology_subsingleton ℚ (X := Y) (k + 1)
      infer_instance
    | inr hN =>
      let _ := hN
      let _ := specializationOrder Y
      let _ := isUpperSet_specializationOrder Y
      obtain ⟨b, -, hU, hV, hUV⟩ := exists_minimal_openCover (Y := Y)
      let U := Ici b
      let V : Set Y := {b}ᶜ
      let : ContractibleSpace U := FinitePoset.contractibleSpace_Ici b
      let : Subsingleton (SingularHomology ℚ U (k + 1)) :=
        contractible_singularHomology_subsingleton ℚ (Nat.succ_pos _)
      let _ := Fintype.ofFinite Y
      let _ := Fintype.ofFinite V
      let _ := Fintype.ofFinite (U ∩ V : Set Y)
      have hcard : Nat.card V < m := by
        rw [← hm, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
        exact Fintype.card_subtype_lt (show b ∉ V by simp [V])
      have hcardUV : Nat.card (U ∩ V : Set Y) < m := by
        rw [← hm, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
        exact Fintype.card_subtype_lt (show b ∉ (U ∩ V : Set Y) by simp [V])
      let _ := ih (Nat.card V) hcard V rfl (k + 1)
      let _ := ih (Nat.card (U ∩ V : Set Y)) hcardUV (U ∩ V : Set Y) rfl k
      let : Module ℚ (SingularHomology ℚ U (k + 1) × SingularHomology ℚ V (k + 1)) :=
        Prod.instModule
      let _ := isNoetherian_of_range_eq_ker (mayerVietorisOut ℚ U V (k + 1))
        (mayerVietorisBoundary ℚ hU hV hUV k)
        ((LinearMap.exact_iff.mp (mayerVietoris_exact_right ℚ hU hV hUV k)).symm)
      infer_instance

end FiniteDimensional

/-! ### Signed counts of chains -/

section Chains

variable {α β : Type*}

open Classical in
/-- The signed count of the chains of a relation `r` inside a finite set `s`, the empty chain
included: a chain `t` contributes `(-1) ^ t.card`. This is one minus the Euler characteristic of
the order complex of `s`. -/
noncomputable def chainSum (r : α → α → Prop) (s : Finset α) : ℤ :=
  ∑ t ∈ s.powerset, if IsChain r (t : Set α) then (-1) ^ t.card else 0

/-- The empty set has only the empty chain. -/
@[simp]
theorem chainSum_empty (r : α → α → Prop) : chainSum r ∅ = 1 := by
  simp only [chainSum, Finset.powerset_empty, IsChain, Int.reduceNeg, Finset.sum_singleton,
      Finset.coe_empty, pairwise_empty, ↓reduceIte, Finset.card_empty, pow_zero]

/-- One minus the chain sum is the alternating count of the nonempty chains, a chain with `k`
points counting `(-1) ^ (k + 1)`. -/
theorem one_sub_chainSum_eq (r : α → α → Prop) (s : Finset α) [DecidablePred fun t : Finset α ↦
    t.Nonempty ∧ IsChain r (t : Set α)] :
    1 - chainSum r s = ∑ t ∈ s.powerset.filter (fun t : Finset α ↦
      t.Nonempty ∧ IsChain r (t : Set α)), (-1) ^ (t.card + 1) := by
  classical
  rw [Finset.sum_filter]
  have hsum : chainSum r s + ∑ t ∈ s.powerset,
      (if t.Nonempty ∧ IsChain r (t : Set α) then (-1 : ℤ) ^ (t.card + 1) else 0) =
      ∑ t ∈ s.powerset, if (∅ : Finset α) = t then (1 : ℤ) else 0 := by
    unfold chainSum
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun t _ ↦ ?_
    rcases t.eq_empty_or_nonempty with rfl | ht
    · simp only [IsChain, Finset.coe_empty, pairwise_empty, ↓reduceIte, Int.reduceNeg,
        Finset.card_empty, pow_zero, Finset.not_nonempty_empty, and_true, add_zero]
    · have hne : (∅ : Finset α) ≠ t := ht.ne_empty.symm
      by_cases hc : IsChain r (t : Set α) <;> simp [hc, ht, hne, pow_succ]
  rw [Finset.sum_ite_eq, ite_eq_left (Finset.empty_mem_powerset s)] at hsum
  linarith

/-- Chain sums depend only on the relation through its chains. -/
theorem chainSum_congr {r r' : α → α → Prop} (h : ∀ x y, r x y ↔ r' x y) (s : Finset α) :
    chainSum r s = chainSum r' s := by
  have : r = r' := funext fun x ↦ funext fun y ↦ propext (h x y)
  subst this
  rfl

/-- Transport chain sums along an embedding. -/
theorem chainSum_map (r : α → α → Prop) (e : β ↪ α) (s : Finset β) :
    chainSum r (s.map e) = chainSum (fun x y ↦ r (e x) (e y)) s := by
  classical
  unfold chainSum
  symm
  refine Finset.sum_bij (fun t _ ↦ t.map e) (fun t ht ↦ ?_) (fun t _ u _ h ↦ ?_)
    (fun u hu ↦ ?_) (fun t _ ↦ ?_)
  · exact Finset.mem_powerset.mpr (Finset.map_subset_map.mpr (Finset.mem_powerset.mp ht))
  · exact Finset.map_injective e h
  · obtain ⟨t, ht, rfl⟩ := Finset.subset_map_iff.mp (Finset.mem_powerset.mp hu)
    exact ⟨t, Finset.mem_powerset.mpr ht, rfl⟩
  · have hc : IsChain r ((t.map e : Finset α) : Set α) ↔
        IsChain (fun x y ↦ r (e x) (e y)) (t : Set β) := by
      rw [Finset.coe_map]
      exact e.injective.injOn.pairwise_image
    simp only [Finset.card_map, hc]

/-- The chain sum of the whole of a subtype is the chain sum of the corresponding subset. -/
theorem chainSum_univ_subtype [Fintype α] (r : α → α → Prop) (p : α → Prop)
    [Fintype (Subtype p)] [DecidablePred p] :
    chainSum (fun x y : Subtype p ↦ r x y) Finset.univ = chainSum r (Finset.univ.filter p) := by
  refine (chainSum_map r (Function.Embedding.subtype p) Finset.univ).symm.trans ?_
  congr 1
  ext x
  simp only [Finset.mem_map, Finset.mem_univ, true_and, Function.Embedding.subtype_apply,
    Finset.mem_filter]
  exact ⟨fun ⟨y, hy⟩ ↦ hy ▸ y.property, fun hx ↦ ⟨⟨x, hx⟩, rfl⟩⟩

/-- Removing a point `b` that is minimal in `s` (no `x ≠ b` with `r b x`): chains through `b`
are `b` together with a chain of points `x` with `r x b`. -/
theorem chainSum_eq_erase [DecidableEq α] (r : α → α → Prop) {s : Finset α} {b : α}
    (hb : b ∈ s) (hmin : ∀ x ∈ s, r b x → x = b) [DecidablePred fun x ↦ r x b] :
    chainSum r s =
      chainSum r (s.erase b) - chainSum r ((s.erase b).filter fun x ↦ r x b) := by
  classical
  have hnot : b ∉ s.erase b := Finset.notMem_erase b s
  conv_lhs => rw [← Finset.insert_erase hb]
  unfold chainSum
  rw [Finset.sum_powerset_insert hnot, sub_eq_add_neg, ← Finset.sum_neg_distrib]
  congr 1
  have hchain (t : Finset α) (ht : t ⊆ s.erase b) : IsChain r ((insert b t : Finset α) : Set α) ↔
      IsChain r (t : Set α) ∧ ∀ x ∈ t, r x b := by
    rw [Finset.coe_insert]
    unfold IsChain
    rw [Set.pairwise_insert]
    refine and_congr Iff.rfl ⟨fun h x hx ↦ ?_, fun h x hx hne ↦ ?_⟩
    · have hxs := Finset.mem_erase.mp (ht hx)
      rcases (h x hx (Ne.symm hxs.1)).1 with h' | h'
      · exact absurd (hmin x hxs.2 h') hxs.1
      · exact h'
    · exact ⟨Or.inr (h x hx), Or.inl (h x hx)⟩
  rw [← Finset.sum_subset
    (Finset.powerset_mono.mpr (Finset.filter_subset (fun x ↦ r x b) (s.erase b)))]
  · refine Finset.sum_congr rfl fun t ht ↦ ?_
    have ht' : t ⊆ s.erase b := (Finset.mem_powerset.mp ht).trans (Finset.filter_subset _ _)
    have hall : ∀ x ∈ t, r x b := fun x hx ↦
      (Finset.mem_filter.mp (Finset.mem_powerset.mp ht hx)).2
    have hbt : b ∉ t := fun h ↦ hnot (ht' h)
    rw [if_congr (hchain t ht') rfl rfl]
    by_cases hc : IsChain r (t : Set α)
    · rw [ite_eq_left ⟨hc, hall⟩, ite_eq_left hc, Finset.card_insert_of_notMem hbt, pow_succ]
      ring
    · rw [ite_eq_right fun h ↦ hc h.1, ite_eq_right hc, neg_zero]
  · intro t ht hnt
    have ht' : t ⊆ s.erase b := Finset.mem_powerset.mp ht
    have hall : ¬ ∀ x ∈ t, r x b := fun h ↦ hnt (Finset.mem_powerset.mpr fun x hx ↦
      Finset.mem_filter.mpr ⟨ht' hx, h x hx⟩)
    exact ite_eq_right fun h ↦ hall ((hchain t ht').mp h).2

end Chains

/-! ### The combinatorial Euler number -/

/-- The combinatorial Euler number of a finite space: the alternating count of the nonempty
chains of its specialization order, a chain with `k` points counting `(-1) ^ (k + 1)`. -/
noncomputable def eulerNumber (X : Type u) [TopologicalSpace X] [Finite X] : ℤ :=
  letI := Fintype.ofFinite X
  1 - chainSum (fun x y : X ↦ x ⤳ y) Finset.univ

/-- The Euler number for any `Fintype` structure. -/
theorem eulerNumber_eq (X : Type u) [TopologicalSpace X] [Fintype X] :
    eulerNumber X = 1 - chainSum (fun x y : X ↦ x ⤳ y) Finset.univ := by
  change 1 - chainSum _ (@Finset.univ X (Fintype.ofFinite X)) = _
  rw [Subsingleton.elim (Fintype.ofFinite X) ‹Fintype X›]

/-- The Euler number of the subspace on a set `S`, as a chain sum in the ambient space. -/
theorem eulerNumber_subtype {X : Type u} [TopologicalSpace X] [Fintype X] (S : Set X)
    [DecidablePred (· ∈ S)] :
    eulerNumber S = 1 - chainSum (fun x y : X ↦ x ⤳ y) (Finset.univ.filter (· ∈ S)) := by
  let _ := Fintype.ofFinite S
  rw [eulerNumber_eq, ← chainSum_univ_subtype]
  congr 1
  exact chainSum_congr (fun x y ↦ subtype_specializes_iff x y) _

/-- One-point removal for the Euler number: for a minimal point `b` of a finite T₀ space,
`χ(X) = χ(X ∖ {b}) + 1 - χ(U_b ∖ {b})`. -/
theorem eulerNumber_removal {X : Type u} [TopologicalSpace X] [Finite X]
    [PartialOrder X] [Topology.IsUpperSet X] {b : X} (hb : ∀ x, x ≤ b → x = b) :
    eulerNumber X = eulerNumber ({b}ᶜ : Set X) + 1 - eulerNumber (Ici b ∩ {b}ᶜ : Set X) := by
  classical
  let _ := Fintype.ofFinite X
  rw [eulerNumber_eq, eulerNumber_subtype, eulerNumber_subtype,
    chainSum_eq_erase _ (Finset.mem_univ b) (fun x _ h ↦ hb x
      (Topology.IsUpperSet.specializes_iff_le.mp h))]
  have h1 : Finset.univ.filter (· ∈ ({b}ᶜ : Set X)) = Finset.univ.erase b := by
    ext x; simp only [mem_compl_iff, mem_singleton_iff, Finset.mem_filter, Finset.mem_univ,
        true_and, Finset.mem_erase, ne_eq, and_true]
  have h2 : Finset.univ.filter (· ∈ (Ici b ∩ {b}ᶜ : Set X)) =
      (Finset.univ.erase b).filter fun x ↦ x ⤳ b := by
    ext x
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_erase, mem_inter_iff,
      mem_Ici, mem_compl_iff, mem_singleton_iff, Topology.IsUpperSet.specializes_iff_le]
    tauto
  rw [h1, h2]
  ring

/-! ### The Euler characteristic of a finite T₀ space -/

/-- Rational homology of a finite T₀ space vanishes from the degree equal to its number of
points, and below any bound at least that, its rational Euler sum is the Euler number. -/
theorem ratEulerSum_eq_eulerNumber {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    {N : ℕ} (hN : Nat.card X ≤ N) : ratEulerSum X N = eulerNumber X := by
  classical
  let P (m : ℕ) := ∀ (Y : Type u) [TopologicalSpace Y] [Finite Y] [T0Space Y],
    Nat.card Y = m → ∀ N, m ≤ N → ratEulerSum Y N = eulerNumber Y
  suffices h : ∀ m, P m by exact h _ X rfl N hN
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro Y _ _ _ hm N hN
    cases isEmpty_or_nonempty Y with
    | inl hE =>
      let _ := Fintype.ofFinite Y
      rw [ratEulerSum_of_subsingleton Y N (isEmpty_singularHomology_subsingleton ℚ),
        eulerNumber_eq, Finset.univ_eq_empty, chainSum_empty, sub_self]
    | inr hNe =>
      let _ := specializationOrder Y
      let _ := isUpperSet_specializationOrder Y
      obtain ⟨b, hb, hU, hV, hUV⟩ := exists_minimal_openCover (Y := Y)
      let U := Ici b
      let V : Set Y := {b}ᶜ
      let : ContractibleSpace U := FinitePoset.contractibleSpace_Ici b
      let _ := Fintype.ofFinite Y
      have card_lt (S : Set Y) (hs : b ∉ S) : Nat.card S < m := by
        let _ := Fintype.ofFinite S
        rw [← hm, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
        exact Fintype.card_subtype_lt hs
      have hVcard := card_lt V (by simp [V])
      have hIcard := card_lt (U ∩ V) (by simp [V])
      have hm1 : 1 ≤ m := hm ▸ Nat.card_pos
      have hVY : Subsingleton (SingularHomology ℚ Y N) :=
        singularHomology_subsingleton_of_card_le ℚ N (hm ▸ hN)
      have := ratEulerSum_mayerVietoris (X := Y) hU hV hUV
        (hfX := fun n ↦ moduleFinite_ratHomology n) (hfU := fun n ↦ moduleFinite_ratHomology n)
        (hfV := fun n ↦ moduleFinite_ratHomology n) (hfI := fun n ↦ moduleFinite_ratHomology n)
        N hVY
      rw [this, ratEulerSum_of_contractible U (by omega),
        ih _ hVcard V rfl N (by omega), ih _ hIcard (U ∩ V : Set Y) rfl N (by omega),
        eulerNumber_removal hb]
      ring

/-- The rational Euler sum up to the number of points computes the Euler number. -/
theorem ratEulerSum_card_eq_eulerNumber (X : Type u) [TopologicalSpace X] [Finite X]
    [T0Space X] : ratEulerSum X (Nat.card X) = eulerNumber X :=
  ratEulerSum_eq_eulerNumber le_rfl

private theorem ratEulerSum_eq_of_vanish {X : Type u} [TopologicalSpace X] {N M : ℕ}
    (hNM : N ≤ M) (h : ∀ n, N ≤ n → Subsingleton (SingularHomology ℚ X n)) :
    ratEulerSum X M = ratEulerSum X N := by
  unfold ratEulerSum
  symm
  refine Finset.sum_subset (Finset.range_subset_range.mpr hNM) fun n _ hn ↦ ?_
  have := h n (by simpa only [Finset.mem_range, not_lt] using hn)
  simp only [Int.reduceNeg, finrank_zero_of_subsingleton, CharP.cast_eq_zero, mul_zero]

/-- **Euler characteristic of a finite T₀ space.** A finite T₀ space has vanishing Euler
characteristic if and only if the alternating count of the nonempty chains of its specialization
order vanishes. -/
theorem eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero (X : Type u) [TopologicalSpace X]
    [Finite X] [T0Space X] : EulerCharacteristicZeroSpace X ↔ eulerNumber X = 0 := by
  constructor
  · rintro ⟨N, hvan, -, hsum⟩
    rw [← ratEulerSum_eq_eulerNumber (le_max_right N (Nat.card X)),
      ratEulerSum_eq_of_vanish (le_max_left N (Nat.card X)) hvan]
    exact hsum
  · intro h
    refine ⟨⟨Nat.card X, fun n hn ↦ singularHomology_subsingleton_of_card_le ℚ n hn,
      fun n ↦ moduleFinite_ratHomology n, ?_⟩⟩
    rw [← h, ← ratEulerSum_card_eq_eulerNumber]
    rfl

/-! ### The closed formula -/

section ClosedFormula

variable {α : Type*}

/-- Chains do not see the direction of a relation. -/
theorem chainSum_swap (r : α → α → Prop) (s : Finset α) :
    chainSum (fun x y ↦ r y x) s = chainSum r s := by
  classical
  unfold chainSum
  refine Finset.sum_congr rfl fun t _ ↦ if_congr ?_ rfl rfl
  exact ⟨fun h _ hx _ hy hne ↦ (h hx hy hne).symm, fun h _ hx _ hy hne ↦ (h hx hy hne).symm⟩

variable [PartialOrder α]

/-- Grouping the nonempty chains of a finite subset of a partial order by their least points:
`χ(s) = ∑_{b ∈ s} (1 - χ(s ∩ (b, ∞)))`. -/
theorem one_sub_chainSum_eq_sum [DecidableRel (α := α) (· < ·)]
    (s : Finset α) :
    1 - chainSum (· ≤ ·) s = ∑ b ∈ s, chainSum (· ≤ ·) (s.filter (b < ·)) := by
  classical
  induction s using Finset.strongInduction with
  | H s ih =>
  rcases s.eq_empty_or_nonempty with rfl | hne
  · simp only [chainSum_empty, sub_self, Finset.filter_empty, Finset.sum_const, Finset.card_empty,
      zero_nsmul]
  obtain ⟨b, hb, hmin⟩ := s.exists_minimal hne
  have hmin' (x : α) (hx : x ∈ s) (hxb : x ≤ b) : x = b := le_antisymm hxb (hmin hx hxb)
  have hrem := chainSum_eq_erase (fun x y : α ↦ y ≤ x) hb (fun x hx h ↦ hmin' x hx h)
  have hsw (t : Finset α) : chainSum (fun x y : α ↦ y ≤ x) t = chainSum (· ≤ ·) t :=
    chainSum_swap (· ≤ ·) t
  rw [hsw, hsw, hsw] at hrem
  have hT : (s.erase b).filter (fun x ↦ b ≤ x) = s.filter (b < ·) := by
    ext x
    simp only [Finset.mem_filter, Finset.mem_erase, lt_iff_le_and_ne, ne_comm]
    tauto
  have hrest : ∀ x ∈ s.erase b, (s.erase b).filter (x < ·) = s.filter (x < ·) := by
    intro x hx
    ext y
    simp only [Finset.mem_filter, Finset.mem_erase]
    refine ⟨fun h ↦ ⟨h.1.2, h.2⟩, fun h ↦ ⟨⟨fun hyb ↦ ?_, h.1⟩, h.2⟩⟩
    subst hyb
    exact (Finset.mem_erase.mp hx).1 (hmin' x (Finset.mem_erase.mp hx).2 h.2.le)
  rw [hrem, hT, ← Finset.add_sum_erase s _ hb,
    ← Finset.sum_congr rfl fun x hx ↦ congrArg (chainSum (· ≤ ·)) (hrest x hx),
    ← ih _ (Finset.erase_ssubset hb)]
  ring

/-- The height function of the closed formula: the signed count of all chains strictly above a
point, the empty chain included. -/
noncomputable def upHeight [Fintype α] [DecidableRel (α := α) (· < ·)] (b : α) : ℤ :=
  chainSum (· ≤ ·) (Finset.univ.filter (b < ·))

/-- The recursion for the height: `h(b) = 1 - ∑_{c > b} h(c)`. -/
theorem upHeight_eq [Fintype α] [DecidableRel (α := α) (· < ·)] (b : α) :
    upHeight b = 1 - ∑ c ∈ Finset.univ.filter (b < ·), upHeight c := by
  classical
  unfold upHeight
  rw [eq_sub_iff_add_eq, ← eq_sub_iff_add_eq', one_sub_chainSum_eq_sum]
  refine Finset.sum_congr rfl fun c hc ↦ congrArg _ ?_
  have hbc : b < c := (Finset.mem_filter.mp hc).2
  ext y
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨fun h ↦ ⟨hbc.trans h, h⟩, fun h ↦ h.2⟩

/-- The chain formula for the Euler number of a finite partial order as the sum of its
heights. -/
theorem one_sub_chainSum_univ_eq_sum_upHeight [Fintype α] [DecidableRel (α := α) (· < ·)] :
    1 - chainSum (· ≤ ·) (Finset.univ : Finset α) = ∑ b : α, upHeight b :=
  one_sub_chainSum_eq_sum _

/-- The Euler number of a finite partial order with the upper set topology counts the chains of
the order. -/
theorem eulerNumber_eq_chainSum_le {X : Type u} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] [Fintype X] :
    eulerNumber X = 1 - chainSum (· ≤ ·) (Finset.univ : Finset X) := by
  rw [eulerNumber_eq, ← chainSum_swap]
  congr 2
  exact funext fun _ ↦ funext fun _ ↦ propext Topology.IsUpperSet.specializes_iff_le

/-- The Euler number of a finite partial order with the upper set topology is the sum of the
heights of its points. -/
theorem eulerNumber_eq_sum_upHeight {X : Type u} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] [Fintype X] [DecidableRel (α := X) (· < ·)] :
    eulerNumber X = ∑ b : X, upHeight b := by
  rw [eulerNumber_eq_chainSum_le, one_sub_chainSum_univ_eq_sum_upHeight]

end ClosedFormula

end TopologyByExample.FiniteT0

end

end _Consolidated_006

-- Source: TopologyByExample.Slices.FiniteT0.EulerCode
section _Consolidated_007

/-!
# Computing the Euler characteristic of a poset code

For a poset code labelled along a linear extension, the heights `h(i) = 1 - ∑_{j > i} h(j)` are
computed from the top label down, each in one pass over the masks above it. Their sum is the
Euler number of the space of the code, so the rational Euler characteristic of the space
vanishes exactly when this sum does; `decide +kernel` evaluates it.

## Main definitions and results

* `TopologyByExample.FinitePoset.Code.euler`: the computed Euler number of a code.
* `TopologyByExample.FinitePoset.Code.eulerNumber_space`: it is the Euler number of the space.
* `TopologyByExample.FinitePoset.Code.eulerCharacteristicZeroSpace_iff`: the space has
  vanishing Euler characteristic if and only if `c.euler = 0`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open TopologyByExample.FiniteT0

/-- `eulerWeight i rows hs` sums the entries of `hs` whose matching mask in `rows` contains
the bit `i`. -/
def eulerWeight (i : ℕ) (rows : List ℕ) : List ℤ → ℤ :=
  rows.rec (fun _ ↦ 0) fun r _ ih hs ↦ hs.casesOn 0 fun a l ↦
    bif bit r i then Int.add a (ih l) else ih l

private theorem eulerWeight_cons (i r : ℕ) (rs : List ℕ) (a : ℤ) (l : List ℤ) :
    eulerWeight i (r :: rs) (a :: l) =
      (bif r.testBit i then a else 0) + eulerWeight i rs l := by
  change (bif bit r i then a + eulerWeight i rs l else eulerWeight i rs l) = _
  rw [bit_eq_testBit]
  cases r.testBit i <;> simp

/-- The heights of the labels `k, k + 1, …` of the masks `rows` (the masks of these labels):
`h(k) = 1 - ∑_{j > k, k ≤ j} h(j)`. -/
def eulerHeights : List ℕ → ℕ → List ℤ
  | [], _ => []
  | _ :: rs, k =>
    let l := eulerHeights rs (k + 1)
    (1 - eulerWeight k rs l) :: l

namespace Code

/-- The computed Euler number of a code: the sum of its heights. -/
def euler (c : Code) : ℤ := (eulerHeights c.rows 0).sum

private theorem sum_map_range' (h : ℕ → ℤ) (m d : ℕ) :
    ((List.range' m d).map h).sum = ∑ j ∈ Finset.Ico m (m + d), h j := by
  induction d generalizing m with
  | zero => simp only [List.range'_zero, List.map_nil, List.sum_nil, add_zero, Std.le_refl,
      Finset.Ico_eq_empty_of_le, Finset.sum_empty]
  | succ d ih =>
    rw [List.range'_succ, List.map_cons, List.sum_cons, ih, show m + (d + 1) = m + 1 + d by omega,
      Finset.sum_eq_sum_Ico_succ_bot (show m < m + 1 + d by omega)]

variable (c : Code)

private theorem drop_eq_cons {m : ℕ} (hm : m < c.n) :
    c.rows.drop m = c.row m :: c.rows.drop (m + 1) := by
  rw [List.drop_eq_getElem_cons hm, c.row_eq_getElem hm]

private theorem eulerWeight_spec (i : ℕ) (h : ℕ → ℤ) :
    ∀ d m, m + d = c.n → eulerWeight i (c.rows.drop m) ((List.range' m d).map h) =
      ∑ j ∈ Finset.Ico m (m + d), bif (c.row j).testBit i then h j else 0 := by
  intro d
  induction d with
  | zero =>
    intro m _
    cases c.rows.drop m <;> simp [eulerWeight]
  | succ d ih =>
    intro m hm
    rw [c.drop_eq_cons (m := m) (by omega), List.range'_succ, List.map_cons,
      eulerWeight_cons, ih (m + 1) (by omega), show m + (d + 1) = m + 1 + d by omega,
      Finset.sum_eq_sum_Ico_succ_bot (show m < m + 1 + d by omega)]

private theorem eulerHeights_spec (h : ℕ → ℤ)
    (hrec : ∀ k < c.n, h k =
      1 - ∑ j ∈ Finset.Ico (k + 1) c.n, bif (c.row j).testBit k then h j else 0) :
    ∀ d k, k + d = c.n → eulerHeights (c.rows.drop k) k = (List.range' k d).map h := by
  intro d
  induction d with
  | zero =>
    intro k hk
    rw [List.drop_of_length_le (by change c.n ≤ k; omega)]
    rfl
  | succ d ih =>
    intro k hk
    rw [c.drop_eq_cons (m := k) (by omega), List.range'_succ, List.map_cons, eulerHeights]
    simp only
    rw [ih (k + 1) (by omega), c.eulerWeight_spec k h d (k + 1) (by omega),
      hrec k (by omega), show k + 1 + d = c.n by omega]

variable {c}

/-- Sums over the space of a code are sums over its labels. -/
private theorem sum_space (f : c.Space → ℤ) :
    ∑ x, f x = ∑ j ∈ Finset.range c.n, if hj : j < c.n then f ⟨j, hj⟩ else 0 := by
  refine Finset.sum_bij' (fun x _ ↦ x.val) (fun j hj ↦ ⟨j, Finset.mem_range.mp hj⟩)
    (fun x _ ↦ Finset.mem_range.mpr x.lt) (fun _ _ ↦ Finset.mem_univ _) (fun _ _ ↦ rfl)
    (fun _ _ ↦ rfl) (fun x _ ↦ ?_)
  rw [dite_eq_left x.lt]

/-- The heights of the points of a code satisfy the recursion read off its masks. -/
private theorem upHeight_label [DecidableRel (α := c.Space) (· < ·)] (k : ℕ) (hk : k < c.n) :
    upHeight (⟨k, hk⟩ : c.Space) = 1 - ∑ j ∈ Finset.Ico (k + 1) c.n,
      bif (c.row j).testBit k then
        (if hj : j < c.n then upHeight (⟨j, hj⟩ : c.Space) else 0) else 0 := by
  rw [upHeight_eq]
  congr 1
  rw [Finset.sum_filter, sum_space]
  rw [Finset.range_eq_Ico, ← Finset.sum_Ico_consecutive _ (Nat.zero_le (k + 1)) (by omega)]
  rw [Finset.sum_eq_zero (s := Finset.Ico 0 (k + 1)), zero_add]
  · refine Finset.sum_congr rfl fun j hj ↦ ?_
    have hj' := Finset.mem_Ico.mp hj
    rw [dite_eq_left hj'.2, dite_eq_left hj'.2]
    have hlt : (⟨k, hk⟩ : c.Space) < ⟨j, hj'.2⟩ ↔ (c.row j).testBit k = true := by
      rw [lt_iff_le_and_ne, le_iff_testBit]
      refine ⟨fun h ↦ h.1, fun h ↦ ⟨h, fun he ↦ ?_⟩⟩
      have := congrArg Space.val he
      simp only at this
      omega
    by_cases hb : (c.row j).testBit k = true
    · rw [ite_eq_left (hlt.mpr hb), hb]; rfl
    · rw [ite_eq_right (fun h ↦ hb (hlt.mp h)), Bool.eq_false_iff.mpr hb]; rfl
  · intro j hj
    have hj' := Finset.mem_Ico.mp hj
    split_ifs with h1 h2
    · exfalso
      have := val_le_of_le h2.le
      have hne := h2.ne
      simp only at this
      exact hne (Space.ext (by simp only; omega))
    · rfl
    · rfl

/-- The computed Euler number of a code is the Euler number of its space. -/
theorem eulerNumber_space (c : Code) : eulerNumber c.Space = c.euler := by
  classical
  let h : ℕ → ℤ := fun j ↦ if hj : j < c.n then upHeight (⟨j, hj⟩ : c.Space) else 0
  have hrec : ∀ k < c.n, h k =
      1 - ∑ j ∈ Finset.Ico (k + 1) c.n, bif (c.row j).testBit k then h j else 0 := by
    intro k hk
    simp only [h, dite_eq_left hk]
    exact upHeight_label k hk
  have hs := c.eulerHeights_spec h hrec c.n 0 (by omega)
  rw [List.drop_zero] at hs
  rw [euler, hs, sum_map_range', eulerNumber_eq_sum_upHeight, sum_space, Finset.range_eq_Ico,
    zero_add]

/-- **Euler characteristic of a code.** The space of a code has vanishing rational Euler
characteristic if and only if its computed Euler number vanishes. -/
theorem eulerCharacteristicZeroSpace_iff (c : Code) :
    EulerCharacteristicZeroSpace c.Space ↔ c.euler = 0 := by
  rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, eulerNumber_space]

end Code

/-! ### Examples -/

/-- A fourteen-point poset with a least point (the reverse face poset of a tree with a least
point added), so a contractible space. -/
def rootedTreeCode : Code :=
  ⟨[1, 3, 7, 9, 27, 33, 105, 129, 385, 513, 1665, 2049, 6145, 10785], by decide +kernel⟩

example : circleModelCode.euler = 0 := by decide +kernel

example : rootedTreeCode.euler = 1 := by decide +kernel

example : pseudocircleCode.euler = 0 := by decide +kernel

example : sierpinskiCode.euler = 1 := by decide +kernel

example : discrete3Code.euler = 3 := by decide +kernel

example : EulerCharacteristicZeroSpace circleModelCode.Space :=
  (Code.eulerCharacteristicZeroSpace_iff _).mpr (by decide +kernel)

example : ¬ EulerCharacteristicZeroSpace rootedTreeCode.Space := by
  rw [Code.eulerCharacteristicZeroSpace_iff]
  decide +kernel

assert_standard_axioms FiniteT0.eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero
assert_standard_axioms Code.eulerNumber_space
assert_standard_axioms Code.eulerCharacteristicZeroSpace_iff

end TopologyByExample.FinitePoset

end

end _Consolidated_007

-- Source: TopologyByExample.Slices.FiniteT0.LefschetzHopf
section _Consolidated_008

/-!
# The Hopf trace formula for exact complexes

Let `⋯ → V 2 → V 1 → V 0 → 0` be an exact sequence of finite-dimensional vector spaces, with
differentials `d n : V (n + 1) → V n`, the last of them surjective, and with `V N = 0` for some
`N`. For every chain endomorphism `φ` (so `d n ∘ φ (n + 1) = φ n ∘ d n`), the alternating sum of
the traces `∑ n < N, (-1) ^ n tr (φ n)` vanishes. This is the case of an acyclic complex of the
Hopf trace formula, the linear-algebra half of the Lefschetz fixed-point theorem.

The proof picks generalized inverses `σ n : V n → V (n + 1)`, with `d n ∘ σ n ∘ d n = d n`, and
writes `a n = tr (φ (n + 1) ∘ σ n ∘ d n)`. Then `tr (φ 0) = a 0` and
`tr (φ (n + 1)) = a (n + 1) + a n`, so the alternating sum telescopes to `± a (N - 1)`, which is
a trace on `V N = 0`.

## Main results

* `FiniteT0.Lefschetz.exists_comp_comp_eq`: generalized inverses of linear maps.
* `FiniteT0.Lefschetz.sum_alternating_trace_eq_zero`: the trace formula for exact
  complexes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Module LinearMap

namespace TopologyByExample.FiniteT0.Lefschetz

variable {K : Type*} [Field K]

/-- Every linear map between vector spaces has a generalized inverse `σ`, with
`f ∘ σ ∘ f = f`. -/
theorem exists_comp_comp_eq {V W : Type*} [AddCommGroup V] [Module K V] [AddCommGroup W]
    [Module K W] (f : V →ₗ[K] W) : ∃ σ : W →ₗ[K] V, f ∘ₗ σ ∘ₗ f = f := by
  obtain ⟨r, hr⟩ := f.rangeRestrict.exists_rightInverse_of_surjective f.range_rangeRestrict
  obtain ⟨l, hl⟩ := (LinearMap.range f).subtype.exists_leftInverse_of_injective
    (Submodule.ker_subtype _)
  refine ⟨r ∘ₗ l, LinearMap.ext fun x ↦ ?_⟩
  have h1 : l (f x) = f.rangeRestrict x := by
    have := congr($hl (f.rangeRestrict x))
    simpa only [coe_comp, Submodule.coe_subtype, Function.comp_apply, codRestrict_apply, id_coe,
        id_eq] using this
  have h2 : f.rangeRestrict (r (f.rangeRestrict x)) = f.rangeRestrict x := congr($hr _)
  have h3 := congrArg Subtype.val h2
  simpa only [coe_comp, Function.comp_apply, h1, codRestrict_apply] using h3

variable {V : ℕ → Type*} [∀ n, AddCommGroup (V n)] [∀ n, Module K (V n)]
  [∀ n, FiniteDimensional K (V n)]

/-- **Hopf trace formula, acyclic case.** For an exact sequence
`⋯ → V 2 → V 1 → V 0 → 0` of finite-dimensional vector spaces with `V N = 0`, and a chain
endomorphism `φ`, the alternating sum of the traces of `φ n` over `n < N` is zero. -/
theorem sum_alternating_trace_eq_zero (d : ∀ n, V (n + 1) →ₗ[K] V n)
    (hd₀ : Function.Surjective (d 0))
    (hex : ∀ n, LinearMap.ker (d n) ≤ LinearMap.range (d (n + 1)))
    (hdd : ∀ n, d n ∘ₗ d (n + 1) = 0)
    (φ : ∀ n, Module.End K (V n)) (hφ : ∀ n, d n ∘ₗ φ (n + 1) = φ n ∘ₗ d n)
    (N : ℕ) (hN : Subsingleton (V N)) :
    ∑ n ∈ Finset.range N, (-1 : K) ^ n * trace K (V n) (φ n) = 0 := by
  choose σ hσ using fun n ↦ exists_comp_comp_eq (d n)
  let a : ℕ → K := fun n ↦ trace K (V (n + 1)) (φ (n + 1) ∘ₗ σ n ∘ₗ d n)
  -- `tr (φ n ∘ d n ∘ σ n) = a n`
  have hP (n : ℕ) : trace K (V n) (φ n ∘ₗ d n ∘ₗ σ n) = a n := by
    have : φ n ∘ₗ d n ∘ₗ σ n = d n ∘ₗ (φ (n + 1) ∘ₗ σ n) := by
      rw [← LinearMap.comp_assoc, ← hφ, LinearMap.comp_assoc]
    rw [this, ← trace_comp_comm', LinearMap.comp_assoc]
  have h₀ : trace K (V 0) (φ 0) = a 0 := by
    have hds : d 0 ∘ₗ σ 0 = LinearMap.id := by
      ext x
      obtain ⟨y, rfl⟩ := hd₀ x
      exact congr($(hσ 0) y)
    rw [← hP, hds, LinearMap.comp_id]
  have hsucc (n : ℕ) : trace K (V (n + 1)) (φ (n + 1)) = a (n + 1) + a n := by
    set P := d (n + 1) ∘ₗ σ (n + 1)
    set Q := σ n ∘ₗ d n
    have hPQ : (LinearMap.id - P) ∘ₗ Q = LinearMap.id - P := by
      ext x
      have hx : x - Q x ∈ LinearMap.range (d (n + 1)) := by
        apply hex
        simp only [LinearMap.mem_ker, map_sub, Q, LinearMap.comp_apply]
        rw [show d n (σ n (d n x)) = d n x from congr($(hσ n) x), sub_self]
      obtain ⟨y, hy⟩ := hx
      have hPy : P (d (n + 1) y) = d (n + 1) y := congr($(hσ (n + 1)) y)
      rw [hy, map_sub] at hPy
      simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.id_apply]
      linear_combination (norm := module) hPy
    have hQφP : Q ∘ₗ φ (n + 1) ∘ₗ P = 0 := by
      ext x
      simp only [Q, P, LinearMap.comp_apply, LinearMap.zero_apply]
      have h1 : d n (φ (n + 1) (d (n + 1) (σ (n + 1) x))) =
          φ n (d n (d (n + 1) (σ (n + 1) x))) := congr($(hφ n) _)
      have h2 : d n (d (n + 1) (σ (n + 1) x)) = 0 := congr($(hdd n) _)
      rw [h1, h2, map_zero, map_zero]
    have hsplit : φ (n + 1) = φ (n + 1) ∘ₗ P + φ (n + 1) ∘ₗ (LinearMap.id - P) := by
      rw [← LinearMap.comp_add, add_sub_cancel, LinearMap.comp_id]
    have hrest : trace K (V (n + 1)) (φ (n + 1) ∘ₗ (LinearMap.id - P)) = a n := by
      calc trace K (V (n + 1)) (φ (n + 1) ∘ₗ (LinearMap.id - P))
          = trace K (V (n + 1)) ((φ (n + 1) ∘ₗ (LinearMap.id - P)) ∘ₗ Q) := by
            rw [LinearMap.comp_assoc, hPQ]
        _ = trace K (V (n + 1)) (Q ∘ₗ φ (n + 1) ∘ₗ (LinearMap.id - P)) := by
            rw [trace_comp_comm']
        _ = trace K (V (n + 1)) (Q ∘ₗ φ (n + 1)) := by
            rw [LinearMap.comp_sub, LinearMap.comp_sub, LinearMap.comp_id, hQφP, sub_zero]
        _ = a n := by
            rw [← trace_comp_comm']
    rw [hsplit, map_add, hP, hrest]
  have key (M : ℕ) : ∑ n ∈ Finset.range (M + 1), (-1 : K) ^ n * trace K (V n) (φ n) =
      (-1) ^ M * a M := by
    induction M with
    | zero => simp only [zero_add, Finset.range_one, Finset.sum_singleton, pow_zero, h₀, one_mul]
    | succ M ih =>
      rw [Finset.sum_range_succ, ih, hsucc, pow_succ]
      ring
  cases N with
  | zero => simp only [Finset.range_zero, Finset.sum_empty]
  | succ M =>
    rw [key]
    have : a M = 0 := by
      have h0 : φ (M + 1) ∘ₗ σ M ∘ₗ d M = 0 := Subsingleton.elim _ _
      simp only [a, h0, map_zero]
    simp only [this, mul_zero]

end TopologyByExample.FiniteT0.Lefschetz

end

end _Consolidated_008

-- Source: TopologyByExample.Slices.FiniteT0.Lefschetz
section _Consolidated_009

/-!
# The Lefschetz fixed-point theorem for finite partial orders

The *order complex* of a finite partial order `α` is the simplicial complex whose simplices are
the finite chains of `α`. Its augmented rational chain complex has, in degree `k`, the rational
vector space `ChainSpace α k` with basis the chains with `k` elements (degree `0` is spanned by
the empty chain and carries the augmentation). The boundary of a chain `s` is
`∑ x ∈ s, (-1) ^ #{y ∈ s | y < x} • (s \ {x})`, the sign recording the position of `x` in `s`.
The partial order is *rationally acyclic* (`OrderComplexAcyclic`) when this augmented complex is
exact, that is when the order complex is nonempty and has vanishing reduced rational homology.

A monotone map `f` induces a chain map `chainMap f k`, sending a chain `s` to `f '' s` when `f`
is injective on `s` and to `0` otherwise. No sign is needed: a monotone map injective on a chain
is strictly monotone on it, so it preserves the positions of the points.

The theorem (`exists_fixedPoint_of_orderComplexAcyclic`): every monotone self-map of a rationally
acyclic finite partial order has a fixed point. If `f` had none, it would map no nonempty chain
onto itself (the least point of such a chain is fixed), so its trace on `ChainSpace α k`, the
number of chains `f` maps onto themselves, is `0` for `k ≥ 1` and `1` for `k = 0`; the
alternating sum of the traces would be `1`, while the Hopf trace formula for exact complexes
(`FiniteT0.Lefschetz.sum_alternating_trace_eq_zero`) makes it `0`.

The result is due to Baclawski and Björner (*Fixed points in partially ordered sets*, Adv. Math.
31 (1979), not checked against the source); it is also presented in Barmak's *Algebraic Topology
of Finite Topological Spaces and Applications* (Lecture Notes in Math. 2032, not checked against
the source).

## Main definitions and results

* `FiniteT0.Lefschetz.ChainSpace`, `boundary`, `chainMap`: the augmented rational chain
  complex of the order complex and the chain map of a monotone map.
* `FiniteT0.Lefschetz.boundary_comp_boundary`: `∂ ∘ ∂ = 0`.
* `FiniteT0.Lefschetz.boundary_comp_chainMap`: monotone maps give chain maps.
* `FiniteT0.Lefschetz.trace_chainMap`: the trace of `chainMap f k` is the number of
  `k`-chains mapped onto themselves.
* `FiniteT0.Lefschetz.OrderComplexAcyclic`: vanishing reduced rational homology of the
  order complex; `OrderComplexAcyclic.of_homotopy` certifies it by a contracting homotopy.
* `FiniteT0.Lefschetz.exists_fixedPoint_of_orderComplexAcyclic`: the fixed-point
  theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Module

namespace TopologyByExample.FiniteT0.Lefschetz

/-- The chains of a partial order with `k` elements. -/
@[ext]
structure Chain (α : Type*) [PartialOrder α] (k : ℕ) where
  /-- The points of the chain. -/
  carrier : Finset α
  /-- Any two points of the chain are comparable. -/
  isChain : IsChain (· ≤ ·) (carrier : Set α)
  /-- The chain has `k` points. -/
  card_eq : carrier.card = k

/-- The degree-`k` term of the augmented rational chain complex of the order complex: the
rational vector space with basis the chains with `k` elements. -/
abbrev ChainSpace (α : Type*) [PartialOrder α] (k : ℕ) : Type _ := Chain α k →₀ ℚ

variable {α : Type*} [PartialOrder α]

instance [Finite α] (k : ℕ) : Finite (Chain α k) :=
  Finite.of_injective (fun s : Chain α k ↦ s.carrier) fun _ _ h ↦ Chain.ext h

noncomputable instance [Finite α] (k : ℕ) : Fintype (Chain α k) := Fintype.ofFinite _

/-- The only chain with no points is the empty chain. -/
instance : Unique (Chain α 0) where
  default := ⟨∅, by simp only [Finset.coe_empty, IsChain.empty], by simp only [Finset.card_empty]⟩
  uniq s := Chain.ext (Finset.card_eq_zero.mp s.card_eq)

open Classical in
/-- The basis vector of a finite set, `0` unless it is a chain with `k` elements. -/
noncomputable def vec (k : ℕ) (t : Finset α) : ChainSpace α k :=
  if h : IsChain (· ≤ ·) (t : Set α) ∧ t.card = k then Finsupp.single ⟨t, h.1, h.2⟩ 1 else 0

open Classical in
/-- The sign `(-1) ^ #{y ∈ s | y < x}` of the face of `s` opposite `x`. -/
noncomputable def sign (s : Finset α) (x : α) : ℚ := (-1) ^ (s.filter (· < x)).card

open Classical in
/-- The boundary map `ChainSpace α (k + 1) → ChainSpace α k` of the augmented chain complex of
the order complex: `∂ s = ∑ x ∈ s, (-1) ^ #{y ∈ s | y < x} • (s \ {x})`. -/
noncomputable def boundary (α : Type*) [PartialOrder α] (k : ℕ) :
    ChainSpace α (k + 1) →ₗ[ℚ] ChainSpace α k :=
  Finsupp.linearCombination ℚ fun s ↦
    ∑ x ∈ s.carrier, sign s.carrier x • vec k (s.carrier.erase x)

open Classical in
/-- The map induced on `ChainSpace α k` by a map `f`: a chain goes to its image if this still
has `k` elements, and to `0` otherwise. -/
noncomputable def chainMap (f : α → α) (k : ℕ) : Module.End ℚ (ChainSpace α k) :=
  Finsupp.linearCombination ℚ fun s ↦ vec k (s.carrier.image f)

/-! ### Basic lemmas -/

theorem vec_eq_single {k : ℕ} (s : Chain α k) : vec k s.carrier = Finsupp.single s 1 := by
  unfold vec
  rw [dite_eq_left ⟨s.isChain, s.card_eq⟩]

theorem vec_eq_zero_of_card_ne {k : ℕ} {t : Finset α} (h : t.card ≠ k) : vec k t = 0 := by
  unfold vec
  rw [dite_eq_right (fun h' ↦ h h'.2)]

open Classical in
theorem vec_apply {k : ℕ} (t : Finset α) (s : Chain α k) :
    vec k t s = if s.carrier = t then 1 else 0 := by
  by_cases hst : s.carrier = t
  · subst hst
    rw [vec_eq_single, ite_eq_left rfl, Finsupp.single_eq_same]
  · rw [ite_eq_right hst]
    unfold vec
    split_ifs with h
    · rw [Finsupp.single_apply, ite_eq_right]
      rintro rfl
      exact hst rfl
    · rfl

open Classical in
theorem boundary_single {k : ℕ} (s : Chain α (k + 1)) :
    boundary α k (Finsupp.single s 1) =
      ∑ x ∈ s.carrier, sign s.carrier x • vec k (s.carrier.erase x) := by
  simp only [boundary, Finsupp.linearCombination_single, one_smul]

open Classical in
theorem chainMap_single (f : α → α) {k : ℕ} (s : Chain α k) :
    chainMap f k (Finsupp.single s 1) = vec k (s.carrier.image f) := by
  simp only [chainMap, Finsupp.linearCombination_single, one_smul]

open Classical in
theorem chainMap_vec (f : α → α) {k : ℕ} {t : Finset α}
    (ht : IsChain (· ≤ ·) (t : Set α)) (hk : t.card = k) :
    chainMap f k (vec k t) = vec k (t.image f) := by
  rw [show t = (⟨t, ht, hk⟩ : Chain α k).carrier from rfl, vec_eq_single, chainMap_single]

open Classical in
theorem boundary_vec {k : ℕ} {t : Finset α}
    (ht : IsChain (· ≤ ·) (t : Set α)) (hk : t.card = k + 1) :
    boundary α k (vec (k + 1) t) = ∑ x ∈ t, sign t x • vec k (t.erase x) := by
  rw [show t = (⟨t, ht, hk⟩ : Chain α (k + 1)).carrier from rfl, vec_eq_single, boundary_single]

open Classical in
/-- Removing a point `x` of a chain changes the sign of the face opposite `y ≠ x` exactly when
`x < y`. -/
theorem sign_erase {s : Finset α} {x y : α} (hx : x ∈ s) :
    sign (s.erase x) y = if x < y then -sign s y else sign s y := by
  unfold sign
  have : (s.erase x).filter (· < y) = (s.filter (· < y)).erase x := by
    ext z
    simp only [Finset.mem_filter, Finset.mem_erase]
    tauto
  rw [this]
  split_ifs with h
  · have hmem : x ∈ s.filter (· < y) := Finset.mem_filter.mpr ⟨hx, h⟩
    rw [Finset.card_erase_of_mem hmem]
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_lt (Finset.card_pos.mpr ⟨x, hmem⟩)
    rw [hm]
    simp only [zero_add, add_tsub_cancel_right, pow_succ, mul_neg, mul_one, neg_neg]
  · rw [Finset.erase_eq_of_notMem (s := s.filter (· < y)) (a := x)
      (fun h' ↦ h (Finset.mem_filter.mp h').2)]

/-! ### `∂ ∘ ∂ = 0` -/

theorem boundary_boundary_single {k : ℕ} (s : Chain α (k + 2)) :
    boundary α k (boundary α (k + 1) (Finsupp.single s 1)) = 0 := by
  classical
  rw [boundary_single, map_sum]
  have hterm (x : α) (hx : x ∈ s.carrier) :
      boundary α k (sign s.carrier x • vec (k + 1) (s.carrier.erase x)) =
      ∑ y ∈ s.carrier, if y = x then 0 else
        (sign s.carrier x * sign (s.carrier.erase x) y) •
          vec k ((s.carrier.erase x).erase y) := by
    rw [map_smul, boundary_vec (s.isChain.mono (by simp))
      (by rw [Finset.card_erase_of_mem hx, s.card_eq]; rfl),
      Finset.smul_sum, ← Finset.sum_erase_add _ _ hx, ite_eq_left rfl, add_zero]
    refine Finset.sum_congr rfl fun y hy ↦ ?_
    rw [ite_eq_right (Finset.ne_of_mem_erase hy), smul_smul]
  rw [Finset.sum_congr rfl hterm]
  set G : α → α → ChainSpace α k := fun x y ↦ if y = x then 0 else
    (sign s.carrier x * sign (s.carrier.erase x) y) • vec k ((s.carrier.erase x).erase y)
  have hanti (x y : α) (hx : x ∈ s.carrier) (hy : y ∈ s.carrier) : G x y = -G y x := by
    simp only [G]
    by_cases hxy : y = x
    · subst hxy
      simp only [↓reduceIte, neg_zero]
    rw [ite_eq_right hxy, ite_eq_right (Ne.symm hxy), sign_erase hx, sign_erase hy,
      Finset.erase_right_comm]
    rcases s.isChain.total hx hy with h | h
    · have hlt : x < y := lt_of_le_of_ne h (Ne.symm hxy)
      rw [ite_eq_left hlt, ite_eq_right (not_lt_of_gt hlt), ← neg_smul]
      congr 1
      ring
    · have hlt : y < x := lt_of_le_of_ne h hxy
      rw [ite_eq_right (not_lt_of_gt hlt), ite_eq_left hlt, ← neg_smul]
      congr 1
      ring
  have hS : ∑ x ∈ s.carrier, ∑ y ∈ s.carrier, G x y =
      -∑ x ∈ s.carrier, ∑ y ∈ s.carrier, G x y := by
    conv_lhs => rw [Finset.sum_comm]
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun y hy ↦ ?_
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun x hx ↦ hanti x y hx hy
  have h2 : (2 : ℚ) • ∑ x ∈ s.carrier, ∑ y ∈ s.carrier, G x y = 0 := by
    rw [two_smul]
    nth_rewrite 1 [hS]
    exact neg_add_cancel _
  exact (smul_eq_zero.mp h2).resolve_left two_ne_zero

/-- The boundary of a boundary is zero. -/
theorem boundary_comp_boundary (k : ℕ) : boundary α k ∘ₗ boundary α (k + 1) = 0 := by
  ext s
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.zero_apply]
  rw [boundary_boundary_single]

/-! ### Monotone maps induce chain maps -/

section ChainMap

variable {f : α → α}

/-- The image of a chain under a monotone map is a chain. -/
theorem isChain_image [DecidableEq α] (hf : Monotone f) {t : Finset α}
    (ht : IsChain (· ≤ ·) (t : Set α)) : IsChain (· ≤ ·) ((t.image f : Finset α) : Set α) := by
  rw [Finset.coe_image]
  exact ht.image_of_map_rel _ _ f fun _ _ h ↦ hf h

omit [PartialOrder α] in
/-- If `f y = f x` for a point `y ≠ x` of `s`, removing `x` does not change the image. -/
theorem image_erase_eq [DecidableEq α] {s : Finset α} {x y : α} (hy : y ∈ s) (hne : y ≠ x)
    (h : f y = f x) : (s.erase x).image f = s.image f := by
  ext z
  simp only [Finset.mem_image, Finset.mem_erase]
  constructor
  · rintro ⟨w, ⟨_, hw⟩, rfl⟩
    exact ⟨w, hw, rfl⟩
  · rintro ⟨w, hw, rfl⟩
    by_cases hwx : w = x
    · subst hwx
      exact ⟨y, ⟨hne, hy⟩, h⟩
    · exact ⟨w, ⟨hwx, hw⟩, rfl⟩

/-- A monotone map injective on a chain is strictly monotone on it. -/
theorem lt_iff_of_injOn (hf : Monotone f) {s : Finset α} (hs : IsChain (· ≤ ·) (s : Set α))
    (hinj : Set.InjOn f s) {x y : α} (hx : x ∈ s) (hy : y ∈ s) : f y < f x ↔ y < x := by
  constructor
  · intro h
    have hne : y ≠ x := fun hyx ↦ h.ne (congrArg f hyx)
    rcases hs.total hy hx with h' | h'
    · exact lt_of_le_of_ne h' hne
    · exact absurd (hf h') (not_le_of_gt h)
  · intro h
    exact lt_of_le_of_ne (hf h.le) fun hfe ↦ h.ne (hinj hy hx hfe)

open Classical in
/-- The chain-map identity on a chain on which `f` is injective. -/
theorem boundary_chainMap_single_of_injOn (hf : Monotone f) {k : ℕ} (s : Chain α (k + 1))
    (hinj : Set.InjOn f s.carrier) :
    boundary α k (vec (k + 1) (s.carrier.image f)) =
      ∑ x ∈ s.carrier, sign s.carrier x • vec k ((s.carrier.erase x).image f) := by
  have hcard : (s.carrier.image f).card = k + 1 := by
    rw [Finset.card_image_of_injOn hinj, s.card_eq]
  rw [boundary_vec (isChain_image hf s.isChain) hcard, Finset.sum_image fun x hx y hy h ↦
    hinj hx hy h]
  refine Finset.sum_congr rfl fun x hx ↦ ?_
  have himg : (s.carrier.image f).erase (f x) = (s.carrier.erase x).image f := by
    ext z
    simp only [Finset.mem_erase, Finset.mem_image]
    constructor
    · rintro ⟨hz, w, hw, rfl⟩
      exact ⟨w, ⟨fun hwx ↦ hz (hwx ▸ rfl), hw⟩, rfl⟩
    · rintro ⟨w, ⟨hwx, hw⟩, rfl⟩
      exact ⟨fun h ↦ hwx (hinj hw hx h), w, hw, rfl⟩
  have hsign : sign (s.carrier.image f) (f x) = sign s.carrier x := by
    unfold sign
    have : (s.carrier.image f).filter (· < f x) = (s.carrier.filter (· < x)).image f := by
      ext z
      simp only [Finset.mem_filter, Finset.mem_image]
      constructor
      · rintro ⟨⟨w, hw, rfl⟩, hlt⟩
        exact ⟨w, ⟨hw, (lt_iff_of_injOn hf s.isChain hinj hx hw).mp hlt⟩, rfl⟩
      · rintro ⟨w, ⟨hw, hlt⟩, rfl⟩
        exact ⟨⟨w, hw, rfl⟩, (lt_iff_of_injOn hf s.isChain hinj hx hw).mpr hlt⟩
    rw [this, Finset.card_image_of_injOn (hinj.mono fun z hz ↦ (Finset.mem_filter.mp hz).1)]
  rw [himg, hsign]

open Classical in
/-- The chain-map identity when two points `a < b` of the chain have the same image: the two
faces opposite `a` and `b` cancel, and every other face is collapsed by `f`. -/
theorem sum_sign_vec_image_eq_zero (hf : Monotone f) {k : ℕ} (s : Chain α (k + 1)) {a b : α}
    (ha : a ∈ s.carrier) (hb : b ∈ s.carrier) (hab : a < b) (hfab : f a = f b) :
    ∑ x ∈ s.carrier, sign s.carrier x • vec k ((s.carrier.erase x).image f) = 0 := by
  have hcardk (x : α) (hx : x ∈ s.carrier) : (s.carrier.erase x).card = k := by
    rw [Finset.card_erase_of_mem hx, s.card_eq]; rfl
  have hzero (x : α) (hx : x ∈ s.carrier) (hxa : x ≠ a ∧ x ≠ b) :
      sign s.carrier x • vec k ((s.carrier.erase x).image f) = 0 := by
    rw [vec_eq_zero_of_card_ne, smul_zero]
    intro hk
    have hinj : Set.InjOn f (s.carrier.erase x : Set α) :=
      Finset.card_image_iff.mp (hk.trans (hcardk x hx).symm)
    exact hab.ne (hinj (Finset.mem_erase.mpr ⟨hxa.1.symm, ha⟩)
      (Finset.mem_erase.mpr ⟨hxa.2.symm, hb⟩) hfab)
  rw [Finset.sum_eq_add_of_mem a b ha hb hab.ne hzero,
    image_erase_eq hb hab.ne' hfab.symm, image_erase_eq ha hab.ne hfab, ← add_smul]
  by_cases hc : (s.carrier.image f).card = k
  · -- no point of `s` lies strictly between `a` and `b`
    have hbetween : ∀ c ∈ s.carrier, a < c → ¬ c < b := by
      intro c hc' hac hcb
      have hfc : f c = f a := le_antisymm (hfab ▸ hf hcb.le) (hf hac.le)
      have h1 : ((s.carrier.erase a).erase c).image f = s.carrier.image f := by
        rw [image_erase_eq (Finset.mem_erase.mpr ⟨hab.ne', hb⟩) hcb.ne'
          (hfab.symm.trans hfc.symm),
          image_erase_eq hb hab.ne' hfab.symm]
      have h2 := Finset.card_image_le (s := (s.carrier.erase a).erase c) (f := f)
      rw [h1, hc, Finset.card_erase_of_mem (Finset.mem_erase.mpr ⟨hac.ne', hc'⟩),
        Finset.card_erase_of_mem ha, s.card_eq] at h2
      have h3 : 1 < s.carrier.card := Finset.one_lt_card.mpr ⟨a, ha, b, hb, hab.ne⟩
      rw [s.card_eq] at h3
      omega
    have hfilter : s.carrier.filter (· < b) = insert a (s.carrier.filter (· < a)) := by
      ext y
      simp only [Finset.mem_filter, Finset.mem_insert]
      constructor
      · rintro ⟨hy, hyb⟩
        rcases s.isChain.total hy ha with h | h
        · rcases eq_or_lt_of_le h with h | h
          · exact Or.inl h
          · exact Or.inr ⟨hy, h⟩
        · rcases eq_or_lt_of_le h with h | h
          · exact Or.inl h.symm
          · exact absurd hyb (hbetween y hy h)
      · rintro (rfl | ⟨hy, hya⟩)
        · exact ⟨ha, hab⟩
        · exact ⟨hy, hya.trans hab⟩
    have hsign : sign s.carrier a + sign s.carrier b = 0 := by
      unfold sign
      rw [hfilter, Finset.card_insert_of_notMem (by simp), pow_succ]
      ring
    rw [hsign, zero_smul]
  · rw [vec_eq_zero_of_card_ne hc, smul_zero]

/-- A monotone map induces a chain map of the augmented chain complex of the order complex. -/
theorem boundary_comp_chainMap (hf : Monotone f) (k : ℕ) :
    boundary α k ∘ₗ chainMap f (k + 1) = chainMap f k ∘ₗ boundary α k := by
  classical
  ext s : 2
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply]
  rw [chainMap_single, boundary_single, map_sum]
  have hrhs : ∀ x ∈ s.carrier, chainMap f k (sign s.carrier x • vec k (s.carrier.erase x)) =
      sign s.carrier x • vec k ((s.carrier.erase x).image f) := by
    intro x hx
    rw [map_smul, chainMap_vec f (s.isChain.mono (by simp))
      (by rw [Finset.card_erase_of_mem hx, s.card_eq]; rfl)]
  rw [Finset.sum_congr rfl hrhs]
  by_cases hinj : Set.InjOn f s.carrier
  · exact boundary_chainMap_single_of_injOn hf s hinj
  · rw [vec_eq_zero_of_card_ne, map_zero]
    · simp only [Set.InjOn, not_forall] at hinj
      obtain ⟨a, ha, b, hb, hfab, hne⟩ := hinj
      rcases s.isChain.total ha hb with h | h
      · exact (sum_sign_vec_image_eq_zero hf s ha hb (lt_of_le_of_ne h hne) hfab).symm
      · exact (sum_sign_vec_image_eq_zero hf s hb ha (lt_of_le_of_ne h (Ne.symm hne))
          hfab.symm).symm
    · intro hk
      exact hinj (Finset.card_image_iff.mp (hk.trans s.card_eq.symm))

end ChainMap

/-! ### Traces -/

section Trace

variable [Finite α]

open Classical in
/-- The trace of `chainMap f k` is the number of `k`-chains that `f` maps onto themselves. -/
theorem trace_chainMap (f : α → α) (k : ℕ) :
    LinearMap.trace ℚ (ChainSpace α k) (chainMap f k) =
      ((Finset.univ.filter fun s : Chain α k ↦ s.carrier.image f = s.carrier).card : ℚ) := by
  rw [LinearMap.trace_eq_matrix_trace ℚ Finsupp.basisSingleOne, Matrix.trace]
  simp only [Matrix.diag, LinearMap.toMatrix_apply, Finsupp.coe_basisSingleOne,
    Finsupp.basisSingleOne_repr, LinearEquiv.refl_apply, chainMap_single, vec_apply]
  rw [Finset.sum_boole]
  congr 2
  ext s
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, eq_comm]

/-- A monotone map sending a nonempty chain onto itself has a fixed point: the least point of the
chain. -/
theorem exists_fixedPoint_of_image_eq [DecidableEq α] {f : α → α} (hf : Monotone f)
    {s : Finset α} (hs : IsChain (· ≤ ·) (s : Set α)) (hne : s.Nonempty)
    (himg : s.image f = s) : ∃ x, f x = x := by
  obtain ⟨m, hm⟩ := exists_minimal_of_wellFoundedLT (· ∈ s) hne
  have hmin : ∀ y ∈ s, m ≤ y := by
    intro y hy
    rcases hs.total hm.prop hy with h | h
    · exact h
    · exact hm.2 hy h
  refine ⟨m, le_antisymm ?_ (hmin _ (himg ▸ Finset.mem_image_of_mem f hm.prop))⟩
  have hm' : m ∈ s.image f := himg.symm ▸ hm.prop
  obtain ⟨x, hx, hfx⟩ := Finset.mem_image.mp hm'
  calc f m ≤ f x := hf (hmin x hx)
    _ = m := hfx

/-- Without fixed points, the trace of the chain map vanishes in every positive degree. -/
theorem trace_chainMap_eq_zero {f : α → α} (hf : Monotone f) (hfix : ∀ x, f x ≠ x) (k : ℕ) :
    LinearMap.trace ℚ (ChainSpace α (k + 1)) (chainMap f (k + 1)) = 0 := by
  classical
  rw [trace_chainMap]
  norm_cast
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro s _ himg
  have hne : s.carrier.Nonempty := by
    rw [← Finset.card_pos, s.card_eq]
    exact k.succ_pos
  obtain ⟨x, hx⟩ := exists_fixedPoint_of_image_eq hf s.isChain hne (by convert himg)
  exact hfix x hx

/-- The trace of the chain map in degree `0` is `1`. -/
theorem trace_chainMap_zero (f : α → α) :
    LinearMap.trace ℚ (ChainSpace α 0) (chainMap f 0) = 1 := by
  classical
  rw [trace_chainMap]
  norm_cast
  rw [Finset.card_eq_one]
  refine ⟨default, ?_⟩
  ext s
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
  constructor
  · exact fun _ ↦ Subsingleton.elim _ _
  · rintro rfl
    have : (default : Chain α 0).carrier = ∅ := Finset.card_eq_zero.mp (default : Chain α 0).card_eq
    convert (Finset.image_empty f).trans this.symm

end Trace

/-! ### The fixed-point theorem -/

/-- A partial order is *rationally acyclic* if the augmented rational chain complex of its order
complex is exact: the augmentation `ChainSpace α 1 → ChainSpace α 0` is surjective (the order is
nonempty) and every cycle is a boundary. Equivalently, the order complex is nonempty and its
reduced rational homology vanishes. -/
structure OrderComplexAcyclic (α : Type*) [PartialOrder α] : Prop where
  /-- The augmentation is surjective: the partial order is nonempty. -/
  surjective_boundary_zero : Function.Surjective (boundary α 0)
  /-- Every cycle is a boundary. -/
  ker_le_range : ∀ k, LinearMap.ker (boundary α k) ≤ LinearMap.range (boundary α (k + 1))

/-- A contracting homotopy of the augmented chain complex, maps `h k : ChainSpace α k →
ChainSpace α (k + 1)` with `∂ ∘ h + h ∘ ∂ = id`, certifies that the order complex is rationally
acyclic. -/
theorem OrderComplexAcyclic.of_homotopy (h : ∀ k, ChainSpace α k →ₗ[ℚ] ChainSpace α (k + 1))
    (h₀ : boundary α 0 ∘ₗ h 0 = LinearMap.id)
    (hsucc : ∀ k, boundary α (k + 1) ∘ₗ h (k + 1) + h k ∘ₗ boundary α k = LinearMap.id) :
    OrderComplexAcyclic α where
  surjective_boundary_zero y := ⟨h 0 y, congr($h₀ y)⟩
  ker_le_range k x hx := by
    refine ⟨h (k + 1) x, ?_⟩
    have := congr($(hsucc k) x)
    rw [LinearMap.mem_ker] at hx
    simpa only [LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply, hx, map_zero,
        add_zero, LinearMap.id_coe, id_eq] using this

/-- There are no chains with more points than the partial order. -/
theorem isEmpty_chain_of_lt [Fintype α] {k : ℕ} (hk : Fintype.card α < k) :
    IsEmpty (Chain α k) :=
  ⟨fun s ↦ absurd (s.card_eq ▸ Finset.card_le_univ s.carrier) (not_le_of_gt hk)⟩

/-- **Lefschetz fixed-point theorem for finite partial orders** (Baclawski–Björner): every
monotone self-map of a finite partial order whose order complex is rationally acyclic has a fixed
point. -/
theorem exists_fixedPoint_of_orderComplexAcyclic [Finite α] (h : OrderComplexAcyclic α)
    {f : α → α} (hf : Monotone f) : ∃ x, f x = x := by
  by_contra hno
  simp only [not_exists] at hno
  have := Fintype.ofFinite α
  have : Subsingleton (ChainSpace α (Fintype.card α + 1)) := by
    have := isEmpty_chain_of_lt (α := α) (Nat.lt_succ_self (Fintype.card α))
    infer_instance
  have hsum := sum_alternating_trace_eq_zero (V := ChainSpace α) (boundary α)
    h.surjective_boundary_zero h.ker_le_range boundary_comp_boundary (chainMap f)
    (boundary_comp_chainMap hf) (Fintype.card α + 1) this
  rw [Finset.sum_range_succ'] at hsum
  simp only [trace_chainMap_eq_zero hf hno, mul_zero, Finset.sum_const_zero, zero_add,
    trace_chainMap_zero, pow_zero, mul_one] at hsum
  exact one_ne_zero hsum

end TopologyByExample.FiniteT0.Lefschetz

end

end _Consolidated_009

-- Source: TopologyByExample.Slices.FiniteT0.HomologyChains
section _Consolidated_010

/-!
# The order complex inside the singular chains of a finite space

Let `P` be a partial order carrying the upper-set topology (the open sets are the upper sets), for
example a finite T₀ space with its specialization order. A chain `x₀ < x₁ < ⋯ < xₙ` of `P` gives a
singular `n`-simplex of `P`: a point `t` of the standard simplex goes to `x_j`, where `j` is the
largest index with `t_j > 0`. This map is continuous because open sets are upper sets, and its
`i`-th face is the singular simplex of the chain with `x_i` removed. Sending each chain to its
simplex is therefore a chain map from the (non-augmented) rational chain complex of the order
complex of `P` to the singular chain complex of `P` (`OrderHomology.comparison`). It is natural for
strictly monotone continuous maps (`OrderHomology.comparison_naturality`).

This chain map is the classical comparison between the order complex of a finite space and its
singular chains, due to McCord (*Singular homology groups and homotopy groups of finite
topological spaces*, Duke Math. J. 33 (1966), not checked against the source); see also Barmak,
*Algebraic Topology of Finite Topological Spaces and Applications*, Lecture Notes in Math. 2032,
§1.4 (not checked against the source). That it is a quasi-isomorphism is proved in
`TopologyByExample.Slices.FiniteT0.HomologyGluing`.

## Main definitions

* `OrderHomology.Chain.vertex`: the points of a chain in increasing order.
* `OrderHomology.simplex`: the singular simplex of a chain.
* `OrderHomology.orderChainComplex`: the rational chain complex of the order complex, with the
  chains of `n + 1` points in degree `n`.
* `OrderHomology.orderChainMap`: the chain map induced by a strictly monotone map.
* `OrderHomology.comparison`: the chain map from order chains to concrete singular chains.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Convexity Set Topology

namespace TopologyByExample.OrderHomology

open TopologyByExample.FiniteT0.Lefschetz

universe u

/-! ### Subspaces of upper-set topologies -/

/-- A subspace of a space with the upper-set topology carries the upper-set topology of the
induced order. -/
instance isUpperSet_subtype {Y : Type u} [Preorder Y] [TopologicalSpace Y]
    [Topology.IsUpperSet Y] (W : Set Y) : Topology.IsUpperSet W := by
  refine ⟨TopologicalSpace.ext (funext fun U ↦ propext ?_)⟩
  change IsOpen U ↔ IsUpperSet U
  rw [isOpen_induced_iff]
  constructor
  · rintro ⟨O, hO, rfl⟩
    exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hO).preimage fun _ _ h ↦ h
  · intro hU
    refine ⟨upperClosure (Subtype.val '' U),
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (upperClosure _).upper, ?_⟩
    ext w
    simp only [mem_preimage, SetLike.mem_coe, mem_upperClosure, mem_image]
    constructor
    · rintro ⟨_, ⟨v, hv, rfl⟩, h⟩
      exact hU (show v ≤ w from h) hv
    · intro hw
      exact ⟨w, ⟨w, hw, rfl⟩, le_rfl⟩

end TopologyByExample.OrderHomology

/-! ### Ranks and the vertices of a chain -/

namespace TopologyByExample.FiniteT0.Lefschetz

universe u

variable {P Q : Type u} [PartialOrder P] [PartialOrder Q]

open Classical in
/-- The number of points of `s` strictly below `x`. -/
def rankIn (s : Finset P) (x : P) : ℕ := (s.filter (· < x)).card

theorem sign_eq_rankIn (s : Finset P) (x : P) : sign s x = (-1) ^ rankIn s x := rfl

theorem rankIn_lt_card {s : Finset P} {x : P} (hx : x ∈ s) : rankIn s x < s.card := by
  classical
  unfold rankIn
  refine Finset.card_lt_card ((Finset.ssubset_iff_of_subset (Finset.filter_subset _ _)).2
    ⟨x, hx, fun h ↦ lt_irrefl x (Finset.mem_filter.mp h).2⟩)

theorem rankIn_lt_rankIn {s : Finset P} {x y : P} (hx : x ∈ s) (hxy : x < y) :
    rankIn s x < rankIn s y := by
  classical
  unfold rankIn
  refine Finset.card_lt_card ((Finset.ssubset_iff_of_subset fun z hz ↦ ?_).2
    ⟨x, Finset.mem_filter.mpr ⟨hx, hxy⟩, fun h ↦ lt_irrefl x (Finset.mem_filter.mp h).2⟩)
  rw [Finset.mem_filter] at hz ⊢
  exact ⟨hz.1, hz.2.trans hxy⟩

namespace Chain

variable {k n : ℕ}

theorem rank_injOn (s : Chain P k) : Set.InjOn (rankIn s.carrier) s.carrier := by
  intro x hx y hy h
  by_contra hne
  rcases s.isChain.total hx hy with hxy | hxy
  · exact (rankIn_lt_rankIn hx (lt_of_le_of_ne hxy hne)).ne h
  · exact (rankIn_lt_rankIn hy (lt_of_le_of_ne hxy (Ne.symm hne))).ne h.symm

theorem exists_rank_eq (s : Chain P k) (j : Fin k) :
    ∃ x ∈ s.carrier, rankIn s.carrier x = j := by
  obtain ⟨x, hx, h⟩ := Finset.surj_on_of_inj_on_of_card_le (s := s.carrier)
    (t := Finset.range k) (fun x _ ↦ rankIn s.carrier x)
    (fun x hx ↦ Finset.mem_range.mpr (lt_of_lt_of_eq (rankIn_lt_card hx) s.card_eq))
    (fun x y hx hy h ↦ rank_injOn s hx hy h) (by simp [s.card_eq]) j
    (Finset.mem_range.mpr j.isLt)
  exact ⟨x, hx, h.symm⟩

/-- The `j`-th point of a chain, counting from the bottom. -/
def vertex (s : Chain P k) (j : Fin k) : P := (exists_rank_eq s j).choose

theorem vertex_mem (s : Chain P k) (j : Fin k) : s.vertex j ∈ s.carrier :=
  (exists_rank_eq s j).choose_spec.1

theorem rank_vertex (s : Chain P k) (j : Fin k) : rankIn s.carrier (s.vertex j) = j :=
  (exists_rank_eq s j).choose_spec.2

theorem vertex_injective (s : Chain P k) : Function.Injective s.vertex := fun i j h ↦
  Fin.ext (by rw [← rank_vertex s i, h, rank_vertex])

/-- The points of a chain, listed from the bottom, increase strictly. -/
theorem vertex_strictMono (s : Chain P k) : StrictMono s.vertex := by
  intro i j hij
  have hne : s.vertex i ≠ s.vertex j := (vertex_injective s).ne hij.ne
  rcases s.isChain.total (s.vertex_mem i) (s.vertex_mem j) with h | h
  · exact lt_of_le_of_ne h hne
  · have := rankIn_lt_rankIn (s.vertex_mem j) (lt_of_le_of_ne h hne.symm)
    rw [rank_vertex, rank_vertex] at this
    exact absurd this (not_lt.mpr hij.le)

open Classical in
theorem carrier_eq_image (s : Chain P k) : s.carrier = Finset.univ.image s.vertex := by
  classical
  refine (Finset.eq_of_subset_of_card_le (fun x hx ↦ ?_) ?_).symm
  · obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hx
    exact s.vertex_mem j
  · rw [Finset.card_image_of_injective _ (vertex_injective s), s.card_eq, Finset.card_univ,
      Fintype.card_fin]

/-- A strictly increasing enumeration of points of a chain is its list of vertices. -/
theorem eq_vertex {s : Chain P k} {f : Fin k → P} (hf : StrictMono f)
    (hfs : ∀ j, f j ∈ s.carrier) : f = s.vertex := by
  classical
  have himage : s.carrier = Finset.univ.image f := by
    refine (Finset.eq_of_subset_of_card_le (fun x hx ↦ ?_) ?_).symm
    · obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hx
      exact hfs j
    · rw [Finset.card_image_of_injective _ hf.injective, s.card_eq, Finset.card_univ,
        Fintype.card_fin]
  funext j
  refine rank_injOn s (hfs j) (s.vertex_mem j) ?_
  rw [rank_vertex]
  have hfilter : s.carrier.filter (· < f j) = (Finset.Iio j).image f := by
    ext x
    rw [himage]
    simp only [Finset.mem_filter, Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_Iio]
    constructor
    · rintro ⟨⟨i, rfl⟩, h⟩
      exact ⟨i, hf.lt_iff_lt.mp h, rfl⟩
    · rintro ⟨i, hi, rfl⟩
      exact ⟨⟨i, rfl⟩, hf hi⟩
  unfold rankIn
  convert (Finset.card_image_of_injective _ hf.injective).trans (Fin.card_Iio j) using 2

theorem sum_carrier {M : Type*} [AddCommMonoid M] (s : Chain P k) (F : P → M) :
    ∑ x ∈ s.carrier, F x = ∑ j, F (s.vertex j) := by
  classical
  rw [carrier_eq_image, Finset.sum_image fun i _ j _ h ↦ vertex_injective s h]

open Classical in
/-- The face of a chain opposite its `i`-th point. -/
def face (s : Chain P (k + 1)) (i : Fin (k + 1)) : Chain P k where
  carrier := s.carrier.erase (s.vertex i)
  isChain := s.isChain.mono (by simp)
  card_eq := by rw [Finset.card_erase_of_mem (s.vertex_mem i), s.card_eq, Nat.add_sub_cancel]

theorem vertex_face (s : Chain P (k + 1)) (i : Fin (k + 1)) :
    (s.face i).vertex = s.vertex ∘ i.succAbove := by
  classical
  exact (eq_vertex ((vertex_strictMono s).comp (Fin.strictMono_succAbove i)) fun j ↦
    Finset.mem_erase.mpr ⟨(vertex_injective s).ne (Fin.succAbove_ne i j), s.vertex_mem _⟩).symm

/-- The image of a chain under an order embedding. -/
def map (f : P ↪o Q) (s : Chain P k) : Chain Q k where
  carrier := s.carrier.map f.toEmbedding
  isChain := by
    rw [Finset.coe_map]
    exact s.isChain.image_of_map_rel _ _ f fun _ _ h ↦ f.monotone h
  card_eq := by rw [Finset.card_map, s.card_eq]

theorem vertex_map (f : P ↪o Q) (s : Chain P k) : (s.map f).vertex = f ∘ s.vertex :=
  (eq_vertex (f.strictMono.comp (vertex_strictMono s)) fun j ↦
    Finset.mem_map_of_mem f.toEmbedding (s.vertex_mem j)).symm

theorem map_map {R : Type u} [PartialOrder R] (f : P ↪o Q) (g : Q ↪o R) (s : Chain P k) :
    (s.map f).map g = s.map (f.trans g) :=
  Chain.ext (by simp only [map, Finset.map_map]; rfl)

theorem map_refl (s : Chain P k) : s.map (RelEmbedding.refl (α := P) (· ≤ ·)) = s :=
  Chain.ext (by simp only [map]; exact Finset.map_refl)

end Chain

end TopologyByExample.FiniteT0.Lefschetz

namespace TopologyByExample.OrderHomology

open TopologyByExample.FiniteT0.Lefschetz

universe u

variable {P Q : Type u} [PartialOrder P] [PartialOrder Q]

/-! ### The singular simplex of a chain -/

section Simplex

variable {n : ℕ}

/-- The largest index carrying positive weight at a point of the standard simplex. -/
def lastIndex (t : StdSimplex ℝ (Fin (n + 1))) : Fin (n + 1) :=
  t.weights.support.max' t.support_weights_nonempty

theorem weights_lastIndex_ne_zero (t : StdSimplex ℝ (Fin (n + 1))) : t.weights (lastIndex t) ≠ 0 :=
  Finsupp.mem_support_iff.mp (Finset.max'_mem _ _)

theorem le_lastIndex {t : StdSimplex ℝ (Fin (n + 1))} {j : Fin (n + 1)} (h : t.weights j ≠ 0) :
    j ≤ lastIndex t :=
  Finset.le_max' _ _ (Finsupp.mem_support_iff.mpr h)

theorem lastIndex_stdFaceMap (i : Fin (n + 2)) (t : StdSimplex ℝ (Fin (n + 1))) :
    lastIndex (stdFaceMap i t) = i.succAbove (lastIndex t) := by
  classical
  have key : ∀ (A : Finset (Fin (n + 2))) (hA : A.Nonempty),
      A = t.weights.support.image i.succAbove → A.max' hA = i.succAbove (lastIndex t) := by
    rintro A hA rfl
    exact Finset.max'_image (Fin.strictMono_succAbove i).monotone _ _
  apply key
  change (t.weights.mapDomain i.succAbove).support = _
  exact Finsupp.mapDomain_support_of_injective (Fin.succAbove_right_injective) _

variable [TopologicalSpace P] [Topology.IsUpperSet P]

/-- The singular simplex of a chain `x₀ < ⋯ < xₙ`: a point of the standard simplex goes to the
highest `x_j` with positive weight. -/
def simplex (s : Chain P (n + 1)) : C(StdSimplex ℝ (Fin (n + 1)), P) where
  toFun t := s.vertex (lastIndex t)
  continuous_toFun := by
    rw [continuous_def]
    intro U hU
    have hU' := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU
    have heq : (fun t ↦ s.vertex (lastIndex t)) ⁻¹' U =
        ⋃ j ∈ {j | s.vertex j ∈ U}, {t : StdSimplex ℝ (Fin (n + 1)) | t.weights j ≠ 0} := by
      ext t
      simp only [mem_preimage, mem_ofPred_eq, mem_iUnion, exists_prop]
      constructor
      · intro h
        exact ⟨_, h, weights_lastIndex_ne_zero t⟩
      · rintro ⟨j, hj, ht⟩
        exact hU' ((Chain.vertex_strictMono s).monotone (le_lastIndex ht)) hj
    rw [heq]
    exact isOpen_biUnion fun j _ ↦
      isOpen_ne_fun (StdSimplex.continuous_weights_apply ℝ j) continuous_const

theorem simplex_apply (s : Chain P (n + 1)) (t : StdSimplex ℝ (Fin (n + 1))) :
    simplex s t = s.vertex (lastIndex t) := rfl

/-- The `i`-th face of the simplex of a chain is the simplex of the face of the chain. -/
theorem simplex_comp_stdFaceMap (s : Chain P (n + 2)) (i : Fin (n + 2)) :
    (simplex s).comp (stdFaceMap i) = simplex (s.face i) := by
  ext t
  simp only [ContinuousMap.comp_apply, simplex_apply, lastIndex_stdFaceMap, Chain.vertex_face,
    Function.comp_apply]

theorem comp_simplex [TopologicalSpace Q] [Topology.IsUpperSet Q] (f : P ↪o Q)
    (hf : Continuous f) (s : Chain P (n + 1)) :
    (⟨f, hf⟩ : C(P, Q)).comp (simplex s) = simplex (s.map f) := by
  ext t
  simp only [ContinuousMap.comp_apply, simplex_apply, Chain.vertex_map, Function.comp_apply]
  rfl

end Simplex

/-! ### The chain complex of the order complex -/

section Complex

variable (P) in
/-- The rational chain complex of the order complex of `P`: in degree `n`, the vector space with
basis the chains of `n + 1` points. -/
abbrev orderChainComplex : ChainComplex (ModuleCat.{u} ℚ) ℕ :=
  ChainComplex.of (fun n ↦ ModuleCat.of ℚ (ChainSpace P (n + 1)))
    (fun n ↦ ModuleCat.ofHom (boundary P (n + 1)))
    (fun n ↦ ModuleCat.hom_ext (boundary_comp_boundary (α := P) (n + 1)))

theorem orderChainComplex_d (n : ℕ) :
    (orderChainComplex P).d (n + 1) n = ModuleCat.ofHom (boundary P (n + 1)) :=
  ChainComplex.of_d (fun n ↦ ModuleCat.of ℚ (ChainSpace P (n + 1)))
    (fun n ↦ ModuleCat.ofHom (boundary P (n + 1))) n

theorem sign_map (f : P ↪o Q) (s : Finset P) (x : P) :
    sign (s.map f.toEmbedding) (f x) = sign s x := by
  classical
  rw [sign_eq_rankIn, sign_eq_rankIn]
  congr 1
  unfold rankIn
  rw [Finset.filter_map, Finset.card_map]
  congr 1
  ext y
  simp only [RelEmbedding.coe_toEmbedding, Function.comp_apply, f.lt_iff_lt, Finset.mem_filter]

/-- The map of chain spaces induced by an order embedding. -/
def mapChainSpace (f : P ↪o Q) (k : ℕ) : ChainSpace P k →ₗ[ℚ] ChainSpace Q k :=
  Finsupp.lmapDomain ℚ ℚ (Chain.map f)

theorem mapChainSpace_single (f : P ↪o Q) {k : ℕ} (s : Chain P k) (r : ℚ) :
    mapChainSpace f k (Finsupp.single s r) = Finsupp.single (s.map f) r :=
  Finsupp.mapDomain_single

theorem mapChainSpace_vec (f : P ↪o Q) {k : ℕ} {t : Finset P}
    (ht : IsChain (· ≤ ·) (t : Set P)) (hk : t.card = k) :
    mapChainSpace f k (vec k t) = vec k (t.map f.toEmbedding) := by
  rw [show t = (⟨t, ht, hk⟩ : Chain P k).carrier from rfl, vec_eq_single, mapChainSpace_single]
  exact (vec_eq_single _).symm

theorem boundary_comp_mapChainSpace (f : P ↪o Q) (k : ℕ) :
    boundary Q k ∘ₗ mapChainSpace f (k + 1) = mapChainSpace f k ∘ₗ boundary P k := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single, boundary_single,
    map_sum, map_smul]
  change ∑ y ∈ s.carrier.map f.toEmbedding, _ = _
  rw [Finset.sum_map]
  refine Finset.sum_congr rfl fun x hx ↦ ?_
  change sign (s.carrier.map f.toEmbedding) (f x) •
    vec k ((s.carrier.map f.toEmbedding).erase (f x)) = _
  rw [sign_map, show f x = f.toEmbedding x from rfl, ← Finset.map_erase,
    mapChainSpace_vec f (s.isChain.mono (by simp))
    (by rw [Finset.card_erase_of_mem hx, s.card_eq, Nat.add_sub_cancel])]

/-- The chain map of order complexes induced by an order embedding. -/
def orderChainMap (f : P ↪o Q) : orderChainComplex P ⟶ orderChainComplex Q :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom (mapChainSpace f (n + 1))) fun n ↦ by
    rw [orderChainComplex_d, orderChainComplex_d]
    exact ModuleCat.hom_ext (boundary_comp_mapChainSpace f (n + 1))

theorem orderChainMap_f (f : P ↪o Q) (n : ℕ) :
    (orderChainMap f).f n = ModuleCat.ofHom (mapChainSpace f (n + 1)) := rfl

theorem orderChainMap_comp {R : Type u} [PartialOrder R] (f : P ↪o Q) (g : Q ↪o R) :
    orderChainMap f ≫ orderChainMap g = orderChainMap (f.trans g) := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext ?_
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [HomologicalComplex.comp_f, orderChainMap_f, ModuleCat.hom_comp,
      ConcreteCategory.hom_ofHom, LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
      mapChainSpace_single, Chain.map_map]

theorem orderChainMap_refl : orderChainMap (RelEmbedding.refl (α := P) (· ≤ ·)) = 𝟙 _ := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext ?_
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [orderChainMap_f, ConcreteCategory.hom_ofHom, LinearMap.coe_comp, Function.comp_apply,
      Finsupp.lsingle_apply, mapChainSpace_single, Chain.map_refl, HomologicalComplex.id_f,
      ModuleCat.hom_id, LinearMap.id_comp]

end Complex

/-! ### The comparison chain map -/

section Comparison

variable [TopologicalSpace P] [Topology.IsUpperSet P]

variable (P) in
/-- In degree `n`, the comparison map sends a chain with `n + 1` points to its singular
simplex. -/
def compareChain (n : ℕ) : ChainSpace P (n + 1) →ₗ[ℚ] ConcreteChain ℚ P n :=
  Finsupp.lmapDomain ℚ ℚ simplex

theorem compareChain_single {n : ℕ} (s : Chain P (n + 1)) (r : ℚ) :
    compareChain P n (Finsupp.single s r) = Finsupp.single (simplex s) r :=
  Finsupp.mapDomain_single

theorem concreteBoundary_comp_compareChain (n : ℕ) :
    concreteBoundary ℚ P n ∘ₗ compareChain P (n + 1) = compareChain P n ∘ₗ boundary P (n + 1) := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, compareChain_single,
    concreteBoundary_single, boundary_single, map_sum, map_smul, simplex_comp_stdFaceMap]
  rw [Chain.sum_carrier]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [sign_eq_rankIn, Chain.rank_vertex, show s.carrier.erase (s.vertex i) = (s.face i).carrier
    from rfl, vec_eq_single, compareChain_single]

variable (P) in
/-- The comparison chain map from the chain complex of the order complex to the concrete singular
chain complex: a chain goes to its singular simplex. -/
def comparison : orderChainComplex P ⟶ concreteSingularChainComplex ℚ P :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom (compareChain P n)) fun n ↦ by
    rw [orderChainComplex_d, concreteSingularChainComplex_d_succ]
    exact ModuleCat.hom_ext (concreteBoundary_comp_compareChain n)

theorem comparison_f (n : ℕ) : (comparison P).f n = ModuleCat.ofHom (compareChain P n) := rfl

/-- The comparison chain map is natural for continuous order embeddings. -/
theorem comparison_naturality [TopologicalSpace Q] [Topology.IsUpperSet Q] (f : P ↪o Q)
    (hf : Continuous f) :
    comparison P ≫ concreteSingularChainMap ℚ ⟨f, hf⟩ = orderChainMap f ≫ comparison Q := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext ?_
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp [comparison_f, orderChainMap_f, compareChain_single, mapChainSpace_single,
    concreteMapChain_single, comp_simplex f hf]

end Comparison

end TopologyByExample.OrderHomology

end

end _Consolidated_010

-- Source: TopologyByExample.Slices.FiniteT0.HomologyCone
section _Consolidated_011

/-!
# The comparison map for a finite partial order with a least element

If a partial order `P` has a least element `a`, its order complex is a cone with apex `a`: adding
`a` to chains not containing it is a contracting homotopy of the augmented chain complex
(`FiniteT0.Lefschetz.orderComplexAcyclic_of_bot`). With the upper-set topology `P` is contractible.
Both complexes therefore have the homology of a point, and the comparison chain map of
`TopologyByExample.Slices.FiniteT0.HomologyChains` is a quasi-isomorphism
(`OrderHomology.quasiIso_comparison_of_bot`). In degree `0` this rests on a general criterion,
`OrderHomology.quasiIsoAt_zero_of_bijective`, and on the augmentation, the sum of the coefficients
of a chain, which vanishes on boundaries.

This is the base case of the local-to-global argument of
`TopologyByExample.Slices.FiniteT0.HomologyGluing`, which follows McCord's proof (*Singular homology
groups and homotopy groups of finite topological spaces*, Duke Math. J. 33 (1966), not checked
against the source).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Convexity Set Topology

universe u

/-! ### The cone contraction -/

namespace TopologyByExample.FiniteT0.Lefschetz

variable {P : Type u} [PartialOrder P]

open Classical in
theorem sign_insert_self {a : P} (ha : ∀ x, a ≤ x) (s : Finset P) : sign (insert a s) a = 1 := by
  classical
  rw [sign_eq_rankIn]
  unfold rankIn
  rw [Finset.card_eq_zero.mpr]
  · rfl
  · exact Finset.filter_eq_empty_iff.mpr fun y _ hy ↦ not_le_of_gt hy (ha y)

open Classical in
theorem sign_insert_of_lt {a x : P} {s : Finset P} (has : a ∉ s) (hax : a < x) :
    sign (insert a s) x = -sign s x := by
  classical
  rw [sign_eq_rankIn, sign_eq_rankIn]
  unfold rankIn
  rw [Finset.filter_insert, ite_eq_left hax, Finset.card_insert_of_notMem
    (fun h ↦ has (Finset.mem_filter.mp h).1), pow_succ]
  ring

open Classical in
/-- The cone construction on chains: add the point `a` to each chain not containing it, and send
the other chains to `0`. -/
def coneHom (a : P) (k : ℕ) : ChainSpace P k →ₗ[ℚ] ChainSpace P (k + 1) :=
  Finsupp.linearCombination ℚ fun s ↦ if a ∈ s.carrier then 0 else vec (k + 1) (insert a s.carrier)

open Classical in
theorem isChain_insert {a : P} (ha : ∀ x, a ≤ x) {t : Finset P}
    (ht : IsChain (· ≤ ·) (t : Set P)) : IsChain (· ≤ ·) ((insert a t : Finset P) : Set P) := by
  rw [Finset.coe_insert]
  exact ht.insert fun b _ _ ↦ Or.inl (ha b)

open Classical in
theorem coneHom_vec {a : P} {k : ℕ} {t : Finset P} (ht : IsChain (· ≤ ·) (t : Set P))
    (hk : t.card = k) :
    coneHom a k (vec k t) = if a ∈ t then 0 else vec (k + 1) (insert a t) := by
  rw [show t = (⟨t, ht, hk⟩ : Chain P k).carrier from rfl, vec_eq_single, coneHom,
    Finsupp.linearCombination_single, one_smul]

open Classical in
theorem coneHom_single {a : P} {k : ℕ} (s : Chain P k) :
    coneHom a k (Finsupp.single s 1) =
      if a ∈ s.carrier then 0 else vec (k + 1) (insert a s.carrier) := by
  rw [← vec_eq_single, coneHom_vec s.isChain s.card_eq]

open Classical in
/-- The boundary of the cone on a chain not containing the apex. -/
theorem boundary_vec_insert {a : P} (ha : ∀ x, a ≤ x) {k : ℕ} {t : Finset P}
    (ht : IsChain (· ≤ ·) (t : Set P)) (hk : t.card = k + 1) (hat : a ∉ t) :
    boundary P (k + 1) (vec (k + 2) (insert a t)) =
      vec (k + 1) t - ∑ x ∈ t, sign t x • vec (k + 1) (insert a (t.erase x)) := by
  classical
  rw [boundary_vec (isChain_insert ha ht) (by rw [Finset.card_insert_of_notMem hat, hk]),
    Finset.sum_insert hat, sign_insert_self ha, one_smul, Finset.erase_insert hat,
    sub_eq_add_neg, ← Finset.sum_neg_distrib]
  congr 1
  refine Finset.sum_congr rfl fun x hx ↦ ?_
  have hxa : a ≠ x := fun h ↦ hat (h ▸ hx)
  rw [sign_insert_of_lt hat (lt_of_le_of_ne (ha x) hxa), Finset.erase_insert_of_ne hxa, neg_smul]

theorem coneHom_homotopy_zero {a : P} (ha : ∀ x, a ≤ x) :
    boundary P 0 ∘ₗ coneHom a 0 = LinearMap.id := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.id_apply, coneHom_single]
  have hs : s.carrier = ∅ := Finset.card_eq_zero.mp s.card_eq
  rw [hs, ite_eq_right (Finset.notMem_empty a), Finset.insert_empty,
    boundary_vec (by simp) (by simp), Finset.sum_singleton, Finset.erase_singleton,
    show sign ({a} : Finset P) a = 1 from Finset.insert_empty (a := a) ▸ sign_insert_self ha ∅,
    one_smul, ← hs, vec_eq_single]

theorem coneHom_homotopy_succ {a : P} (ha : ∀ x, a ≤ x) (k : ℕ) :
    boundary P (k + 1) ∘ₗ coneHom a (k + 1) + coneHom a k ∘ₗ boundary P k = LinearMap.id := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.add_apply, LinearMap.comp_apply, Finsupp.lsingle_apply,
    LinearMap.id_apply, coneHom_single, boundary_single, map_sum, map_smul]
  have hface (x : P) (hx : x ∈ s.carrier) : IsChain (· ≤ ·) ((s.carrier.erase x : Finset P) :
      Set P) := s.isChain.mono (by simp)
  have hcard (x : P) (hx : x ∈ s.carrier) : (s.carrier.erase x).card = k := by
    rw [Finset.card_erase_of_mem hx, s.card_eq, Nat.add_sub_cancel]
  by_cases has : a ∈ s.carrier
  · rw [ite_eq_left has, map_zero, zero_add,
      Finset.sum_eq_single_of_mem a has fun x hx hxa ↦ ?_]
    · rw [coneHom_vec (hface a has) (hcard a has), ite_eq_right (Finset.notMem_erase a _),
        Finset.insert_erase has, ← sign_insert_self ha (s.carrier.erase a),
        Finset.insert_erase has, sign_eq_rankIn]
      have : sign s.carrier a = 1 := by
        rw [← Finset.insert_erase has]
        exact sign_insert_self ha _
      rw [← sign_eq_rankIn, this, one_smul, vec_eq_single]
    · rw [coneHom_vec (hface x hx) (hcard x hx),
        ite_eq_left (Finset.mem_erase.mpr ⟨Ne.symm hxa, has⟩), smul_zero]
  · rw [ite_eq_right has, boundary_vec_insert ha s.isChain s.card_eq has, vec_eq_single]
    rw [sub_add_eq_add_sub, add_sub_assoc, add_eq_left, sub_eq_zero]
    refine Finset.sum_congr rfl fun x hx ↦ ?_
    rw [coneHom_vec (hface x hx) (hcard x hx),
      ite_eq_right fun h ↦ has (Finset.mem_of_mem_erase h)]

/-- **A cone is acyclic.** The order complex of a partial order with a least element is
rationally acyclic. -/
theorem orderComplexAcyclic_of_bot {a : P} (ha : ∀ x, a ≤ x) : OrderComplexAcyclic P :=
  .of_homotopy (coneHom a) (coneHom_homotopy_zero ha) (coneHom_homotopy_succ ha)

end TopologyByExample.FiniteT0.Lefschetz

namespace TopologyByExample.OrderHomology

open TopologyByExample.FiniteT0.Lefschetz

variable {P : Type u} [PartialOrder P]

/-! ### Degree zero -/

/-- A chain map of `ℕ`-indexed complexes of rational vector spaces is an isomorphism on `H₀` when
it is bijective in degree `0` and a `0`-chain whose image is a boundary is itself a boundary. -/
theorem quasiIsoAt_zero_of_bijective {K L : ChainComplex (ModuleCat.{u} ℚ) ℕ} (φ : K ⟶ L)
    (hbij : Function.Bijective (φ.f 0))
    (hrange : ∀ x, φ.f 0 x ∈ LinearMap.range (L.d 1 0).hom →
      x ∈ LinearMap.range (K.d 1 0).hom) :
    QuasiIsoAt φ 0 := by
  have hp (M : ChainComplex (ModuleCat.{u} ℚ) ℕ) (x : M.X 0) :
      M.pOpcycles 0 x = 0 ↔ x ∈ LinearMap.range (M.d 1 0).hom := by
    have h := (M.sc 0).moduleCat_pOpcycles_eq_zero_iff x
    have hprev : (ComplexShape.down ℕ).prev 0 = 1 := by simp only [ChainComplex.prev, zero_add]
    change _ ↔ x ∈ LinearMap.range (M.d ((ComplexShape.down ℕ).prev 0) 0).hom at h
    rwa [hprev] at h
  have hcomm (x : K.X 0) : HomologicalComplex.opcyclesMap φ 0 (K.pOpcycles 0 x) =
      L.pOpcycles 0 (φ.f 0 x) := by
    have := HomologicalComplex.p_opcyclesMap φ 0
    exact congr($this x)
  have hsurjK : Function.Surjective (K.pOpcycles 0) :=
    (ModuleCat.epi_iff_surjective _).mp inferInstance
  have hsurjL : Function.Surjective (L.pOpcycles 0) :=
    (ModuleCat.epi_iff_surjective _).mp inferInstance
  have hmono : Mono (HomologicalComplex.opcyclesMap φ 0) := by
    rw [ModuleCat.mono_iff_injective, injective_iff_map_eq_zero]
    intro z hz
    obtain ⟨x, rfl⟩ := hsurjK z
    rw [hcomm, hp] at hz
    exact (hp K x).mpr (hrange x hz)
  have hepi : Epi (HomologicalComplex.opcyclesMap φ 0) := by
    rw [ModuleCat.epi_iff_surjective]
    intro z
    obtain ⟨y, rfl⟩ := hsurjL z
    obtain ⟨x, rfl⟩ := hbij.2 y
    exact ⟨_, hcomm x⟩
  have hiso : IsIso (HomologicalComplex.opcyclesMap φ 0) := isIso_of_mono_of_epi _
  rw [quasiIsoAt_iff_isIso_homologyMap]
  have h := ChainComplex.isoHomologyι₀_inv_naturality φ
  have heq : HomologicalComplex.homologyMap φ 0 = K.isoHomologyι₀.hom ≫
      HomologicalComplex.opcyclesMap φ 0 ≫ L.isoHomologyι₀.inv := by
    rw [← h, Iso.hom_inv_id_assoc]
  rw [heq]
  infer_instance

variable (ι : Type*) in
/-- The augmentation of a free vector space: the sum of the coefficients. -/
def augmentation : (ι →₀ ℚ) →ₗ[ℚ] ℚ := Finsupp.linearCombination ℚ fun _ ↦ 1

theorem augmentation_single {ι : Type*} (i : ι) (r : ℚ) :
    augmentation ι (Finsupp.single i r) = r := by
  simp only [augmentation, Finsupp.linearCombination_single, smul_eq_mul, mul_one]

theorem augmentation_concreteBoundary_zero {X : Type u} [TopologicalSpace X]
    (c : ConcreteChain ℚ X 1) : augmentation _ (concreteBoundary ℚ X 0 c) = 0 := by
  have : augmentation _ ∘ₗ concreteBoundary ℚ X 0 = 0 := by
    refine Finsupp.lhom_ext' fun σ ↦ LinearMap.ext_ring ?_
    simp only [Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
        concreteBoundary_single, Finsupp.smul_single, smul_eq_mul, mul_one, Fin.sum_univ_two,
        Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.zero_mod, pow_zero, Nat.mod_succ, pow_one,
        Finsupp.single_neg, map_add, augmentation_single, map_neg, add_neg_cancel,
        LinearMap.zero_comp, LinearMap.zero_apply]
  exact congr($this c)

theorem boundary_zero_single (s : Chain P 1) :
    boundary P 0 (Finsupp.single s 1) = Finsupp.single default 1 := by
  classical
  rw [boundary_single, Chain.sum_carrier, Fin.sum_univ_one, sign_eq_rankIn, Chain.rank_vertex,
    Fin.val_zero, pow_zero, one_smul,
    show s.carrier.erase (s.vertex 0) = (s.face 0).carrier from rfl, vec_eq_single,
    Subsingleton.elim (s.face 0) default]

theorem boundary_zero_apply (x : ChainSpace P 1) :
    boundary P 0 x = augmentation _ x • Finsupp.single default 1 := by
  have : boundary P 0 = LinearMap.toSpanSingleton ℚ (ChainSpace P 0) (Finsupp.single default 1)
      ∘ₗ augmentation (Chain P 1) := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    simp only [Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
        boundary_zero_single, augmentation_single, LinearMap.toSpanSingleton_apply, one_smul]
  exact congr($this x)

theorem exactAt_orderChainComplex_succ (h : OrderComplexAcyclic P) (m : ℕ) :
    (orderChainComplex P).ExactAt (m + 1) := by
  rw [HomologicalComplex.exactAt_iff' _ (m + 2) (m + 1) m (by simp) (by simp),
    ShortComplex.moduleCat_exact_iff_ker_sub_range]
  change LinearMap.ker ((orderChainComplex P).d (m + 1) m).hom ≤
    LinearMap.range ((orderChainComplex P).d (m + 2) (m + 1)).hom
  rw [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom]
  exact h.ker_le_range (m + 1)

variable [TopologicalSpace P] [Topology.IsUpperSet P]

theorem augmentation_compareChain_zero (x : ChainSpace P 1) :
    augmentation _ (compareChain P 0 x) = augmentation _ x := by
  have : augmentation _ ∘ₗ compareChain P 0 = augmentation _ := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    simp only [Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
        compareChain_single, augmentation_single]
  exact congr($this x)

theorem simplex_zero_apply (s : Chain P 1) (t : StdSimplex ℝ (Fin 1)) :
    simplex s t = s.vertex 0 := by
  rw [simplex_apply, Fin.eq_zero (lastIndex t)]

theorem simplex_zero_bijective :
    Function.Bijective (simplex : Chain P (0 + 1) → C(StdSimplex ℝ (Fin (0 + 1)), P)) := by
  constructor
  · intro s s' h
    have hv : s.vertex 0 = s'.vertex 0 := by
      rw [← simplex_zero_apply s default, ← simplex_zero_apply s' default, h]
    obtain ⟨y, hy⟩ := Finset.card_eq_one.mp s.card_eq
    obtain ⟨y', hy'⟩ := Finset.card_eq_one.mp s'.card_eq
    have h1 : s.vertex 0 = y := Finset.mem_singleton.mp (hy ▸ s.vertex_mem 0)
    have h2 : s'.vertex 0 = y' := Finset.mem_singleton.mp (hy' ▸ s'.vertex_mem 0)
    exact Chain.ext (by rw [hy, hy', ← h1, ← h2, hv])
  · intro σ
    let s : Chain P (0 + 1) := ⟨{σ default}, by simp, by simp⟩
    refine ⟨s, ContinuousMap.ext fun t ↦ ?_⟩
    rw [simplex_zero_apply, Subsingleton.elim t default]
    exact Finset.mem_singleton.mp (s.vertex_mem 0)

/-! ### The base case -/

theorem exactAt_concreteSingularChainComplex {X : Type u} [TopologicalSpace X] (n : ℕ)
    (h : Subsingleton (SingularHomology ℚ X n)) :
    (concreteSingularChainComplex ℚ X).ExactAt n := by
  rw [HomologicalComplex.exactAt_iff_isZero_homology]
  exact (ModuleCat.isZero_of_subsingleton _).of_iso (singularHomologyIsoConcrete ℚ X n).symm

/-- **Base case.** For a finite partial order with a least element, carrying the upper-set
topology, the comparison map from order chains to singular chains is a quasi-isomorphism. -/
theorem quasiIso_comparison_of_bot {a : P} (ha : ∀ x, a ≤ x) : QuasiIso (comparison P) := by
  have hacyc := orderComplexAcyclic_of_bot ha
  have : ContractibleSpace P := FinitePoset.contractibleSpace_of_forall_specializes a fun x ↦
    Topology.IsUpperSet.specializes_iff_le.mpr (ha x)
  rw [quasiIso_iff]
  rintro (_ | m)
  · refine quasiIsoAt_zero_of_bijective _ ?_ fun x hx ↦ ?_
    · change Function.Bijective
        (Finsupp.mapDomain simplex : ChainSpace P 1 → ConcreteChain ℚ P 0)
      exact ⟨Finsupp.mapDomain_injective simplex_zero_bijective.1,
        Finsupp.mapDomain_surjective simplex_zero_bijective.2⟩
    · have hd : (concreteSingularChainComplex ℚ P).d 1 0 =
          ModuleCat.ofHom (concreteBoundary ℚ P 0) := concreteSingularChainComplex_d_succ ℚ P 0
      have hd' : (orderChainComplex P).d 1 0 = ModuleCat.ofHom (boundary P 1) :=
        orderChainComplex_d 0
      rw [hd, ModuleCat.hom_ofHom] at hx
      rw [hd', ModuleCat.hom_ofHom]
      obtain ⟨y, hy⟩ := hx
      have haug : augmentation _ x = 0 := by
        rw [← augmentation_compareChain_zero]
        change augmentation _ ((comparison P).f 0 x) = 0
        rw [← hy]
        exact augmentation_concreteBoundary_zero y
      refine hacyc.ker_le_range 0 ?_
      rw [LinearMap.mem_ker, boundary_zero_apply, haug, zero_smul]
  · rw [quasiIsoAt_iff_exactAt _ _ (exactAt_orderChainComplex_succ hacyc m)]
    exact exactAt_concreteSingularChainComplex _
      (contractible_singularHomology_subsingleton ℚ (by omega))

end TopologyByExample.OrderHomology

end

end _Consolidated_011

-- Source: TopologyByExample.Slices.FiniteT0.LefschetzSpace
section _Consolidated_012

/-!
# Fixed points of finite T₀ spaces with acyclic order complex

A continuous self-map of a T₀ space is monotone for the specialization order, so the Lefschetz
fixed-point theorem for finite partial orders
(`FiniteT0.Lefschetz.exists_fixedPoint_of_orderComplexAcyclic`) gives the fixed-point
property to every finite T₀ space whose specialization order has a rationally acyclic order
complex (`fixedPointProperty_of_specializationOrderComplexAcyclic`).

The project's property *rationally acyclic* (`RationallyAcyclicSpace`) is defined by the singular
rational homology of the space itself. For a finite T₀ space it is equivalent to the rational
acyclicity of the order complex of its specialization order
(`TopologyByExample.FiniteT0.rationallyAcyclicSpace_iff_specializationOrderComplexAcyclic`, in
`Slices/FiniteT0/HomologyBridge.lean`), which therefore proves that rationally acyclic finite T₀
spaces have the fixed-point property
(`TopologyByExample.FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace`).

The theorem is due to Baclawski and Björner (*Fixed points in partially ordered sets*, Adv. Math.
31 (1979), not checked against the source); see also Barmak's *Algebraic Topology of Finite
Topological Spaces and Applications* (Lecture Notes in Math. 2032, not checked against the source).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FiniteT0

open TopologyByExample.FiniteT0.Lefschetz

universe u

/-- The order complex of the specialization order of a T₀ space is rationally acyclic: its
augmented rational chain complex is exact. -/
def SpecializationOrderComplexAcyclic (X : Type u) [TopologicalSpace X] [T0Space X] : Prop :=
  @OrderComplexAcyclic X (specializationOrder X)

/-- A finite T₀ space whose specialization order has a rationally acyclic order complex has the
fixed-point property. -/
theorem fixedPointProperty_of_specializationOrderComplexAcyclic (X : Type u)
    [TopologicalSpace X] [Finite X] [T0Space X] (h : SpecializationOrderComplexAcyclic X) :
    FixedPointProperty X := by
  let _ : PartialOrder X := specializationOrder X
  refine ⟨fun f hf ↦ exists_fixedPoint_of_orderComplexAcyclic h fun x y hxy ↦ ?_⟩
  exact (show y ⤳ x from hxy).map hf

end TopologyByExample.FiniteT0

end

end _Consolidated_012
