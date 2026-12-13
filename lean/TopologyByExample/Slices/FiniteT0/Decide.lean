/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.Paths
public import TopologyByExample.Slices.FiniteT0.Code
public import TopologyByExample.Slices.FiniteT0.DecideOrder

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
      simp [(c.wf_spec x.lt).1]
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
      simpa using he
    · simp at h
  · intro h
    exact ⟨x, by simp [h]⟩

/-- The bits of `nonMaxMask` are the points that are not maximal. -/
theorem testBit_nonMaxMask (x : c.Space) : c.nonMaxMask.testBit x.val = true ↔ ¬IsMax x := by
  rw [nonMaxMask, testBit_orIdx_points, not_isMax_iff]
  constructor
  · rintro ⟨y, h⟩
    rw [Nat.testBit_xor, Nat.testBit_two_pow] at h
    by_cases hyx : y.val = x.val
    · rw [Space.ext hyx] at h
      simp [(c.wf_spec x.lt).1] at h
    · simp only [hyx, decide_false, Bool.xor_false] at h
      exact ⟨y, lt_of_le_of_ne h fun e ↦ hyx (congrArg Space.val e).symm⟩
  · rintro ⟨y, hxy⟩
    refine ⟨y, ?_⟩
    have hne : y.val ≠ x.val := fun e ↦ hxy.ne (Space.ext e).symm
    rw [Nat.testBit_xor, Nat.testBit_two_pow]
    simp [hne, show (c.row y.val).testBit x.val = true from hxy.le]

/-- The bits of `maxMask` are the maximal points. -/
theorem testBit_maxMask (x : c.Space) : c.maxMask.testBit x.val = true ↔ IsMax x := by
  rw [maxMask, testBit_orIdx_points]
  simp only [bit_eq_testBit]
  constructor
  · rintro ⟨y, h⟩
    split_ifs at h with hm
    · simp at h
    · rw [Nat.testBit_two_pow, decide_eq_true_eq] at h
      rw [← Space.ext h]
      by_contra hy
      exact hm ((testBit_nonMaxMask y).mpr hy)
  · intro hx
    refine ⟨x, ?_⟩
    have hn : ¬c.nonMaxMask.testBit x.val = true := fun h ↦ (testBit_nonMaxMask x).mp h hx
    simp [hn]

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
    have hmem : ∀ x, ¬IsMax x ↔ x = p := fun x ↦ by simpa using Finset.ext_iff.mp hp x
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
  · simp [h]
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
      simp
    · have lt := lt_of_le_of_ne hy (fun eq ↦ e (congrArg Space.val eq.symm))
      rw [Bool.eq_false_iff.mpr (mt Nat.beq_eq.mp e), Bool.cond_false,
        Nat.testBit_xor, Nat.testBit_two_pow_sub_one, decide_eq_true x.lt]
      simp [lt, le_iff_testBit]
  · rw [zero.mpr hy, Bool.cond_true]
    simp [show ¬ y < z from fun h ↦ hy h.le]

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
        simp at this
      simp only [Nat.beq_eq]
      split_ifs
      simp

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
    · simp at hw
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
    · simp [hy]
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
