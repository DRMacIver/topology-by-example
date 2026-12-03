/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DuncanCategory
public import TopologyByExample.Theorems.GreedyAverage
public import Mathlib.Data.Nat.Nth

/-!
# Clopen sets of Duncan's space

We show that every nonempty clopen subset of Duncan's space contains a point of density one
(`TopologyByExample.DuncanSpace.exists_density_eq_one_of_isClopen`). Since the points of density
less than one form an open set, Duncan's space is not zero-dimensional.

It is convenient here to describe a point by its set of values rather than by its enumeration.
A point `x` agrees with a set `F` below `n` when `k ∈ range x ↔ k ∈ F` for every `k < n`.

## Main results

* `TopologyByExample.DuncanSpace.ofSet`: the point enumerating an infinite set of positive
  integers with a given asymptotic density.
* `TopologyByExample.DuncanSpace.exists_agree_range_subset`: every neighbourhood of `x` contains
  every point agreeing with the range of `x` below some `M` whose density is close to that of `x`.
* `TopologyByExample.DuncanSpace.tendsto_of_agree_range`: a sequence of points whose `n`th term
  agrees with the range of `x` below `n`, with densities converging to that of `x`, converges
  to `x`.
* `TopologyByExample.DuncanSpace.exists_agree_density`: every finite pattern not containing `0` is
  the initial pattern of a point of any prescribed density in `(0, 1]`.
* `TopologyByExample.DuncanSpace.exists_density_eq_one_of_isClopen`: every nonempty clopen set
  contains a point of density one.

## Implementation notes

The proof of the last result is a greedy construction. Starting from a point `x₀` of a clopen
set `C`, we choose the membership of `0, 1, 2, …` one at a time. Below a threshold `M` we copy
`x₀`; at a later position `n` we take `n` exactly when the proportion of chosen numbers below
`n` is at most `s n`, the supremum of the densities of the points of `C` agreeing with the
choices made so far. The targets `s n` decrease to a limit `t > 0`, and the proportions converge
to `t` (`TopologyByExample.GreedyAverage.tendsto_div`). The resulting set is a point of `C`,
since `C` is closed, and `t = 1`, since `C` is open.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.DuncanSpace

/-! ### Counting the elements of a set -/

/-- Counting below `n + 1` adds one for a member `n`. -/
theorem setCountBelow_succ_of_mem {A : Set ℕ} {n : ℕ} (h : n ∈ A) :
    setCountBelow A (n + 1) = setCountBelow A n + 1 := by
  classical
  simp only [setCountBelow, Finset.range_add_one, Finset.filter_insert, h, ite_true]
  exact Finset.card_insert_of_notMem (by simp)

/-- Counting below `n + 1` adds nothing for a nonmember `n`. -/
theorem setCountBelow_succ_of_notMem {A : Set ℕ} {n : ℕ} (h : n ∉ A) :
    setCountBelow A (n + 1) = setCountBelow A n := by
  classical
  simp only [setCountBelow, Finset.range_add_one, Finset.filter_insert, h, ite_false]

/-- At most `n` numbers lie below `n`. -/
theorem setCountBelow_le (A : Set ℕ) (n : ℕ) : setCountBelow A n ≤ n := by
  classical
  exact (Finset.card_filter_le _ _).trans (Finset.card_range n).le

/-- Counting below `n` sees only membership below `n`. -/
theorem setCountBelow_congr {A B : Set ℕ} {n : ℕ} (h : ∀ k < n, k ∈ A ↔ k ∈ B) :
    setCountBelow A n = setCountBelow B n := by
  classical
  unfold setCountBelow
  congr 1
  exact Finset.filter_congr fun k hk ↦ h k (Finset.mem_range.mp hk)

/-! ### Asymptotic density of a set -/

/-- A set with positive asymptotic density is infinite. -/
theorem HasDensity.infinite {A : Set ℕ} {δ : ℝ} (hA : HasDensity A δ) (hδ : 0 < δ) :
    A.Infinite := by
  intro hfin
  obtain ⟨b, hb⟩ := hfin.bddAbove
  have hcount (n : ℕ) : setCountBelow A n ≤ b + 1 := by
    classical
    unfold setCountBelow
    refine (Finset.card_le_card fun k hk ↦ ?_).trans (Finset.card_range (b + 1)).le
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le (hb (Finset.mem_filter.mp hk).2))
  have hle : δ ≤ 0 :=
    le_of_tendsto_of_tendsto' hA (tendsto_const_div_atTop_nhds_zero_nat ((b + 1 : ℕ) : ℝ))
      fun n ↦ div_le_div_of_nonneg_right (by exact_mod_cast hcount n) (Nat.cast_nonneg n)
  exact hle.not_gt hδ

/-- Asymptotic density is nonnegative. -/
theorem HasDensity.nonneg {A : Set ℕ} {δ : ℝ} (hA : HasDensity A δ) : 0 ≤ δ :=
  ge_of_tendsto' hA fun _ ↦ by positivity

/-- Asymptotic density is at most one. -/
theorem HasDensity.le_one {A : Set ℕ} {δ : ℝ} (hA : HasDensity A δ) : δ ≤ 1 :=
  le_of_tendsto' hA fun n ↦
    div_le_one_of_le₀ (by exact_mod_cast setCountBelow_le A n) (Nat.cast_nonneg n)

/-- The jump points of `k ↦ ⌊r * k⌋₊`, the `k` with `⌊r * k⌋₊ < ⌊r * (k + 1)⌋₊`. -/
def floorJumpSet (r : ℝ) : Set ℕ := {k | ⌊r * k⌋₊ < ⌊r * (k + 1)⌋₊}

/-- For `0 ≤ r ≤ 1`, the jump points of `k ↦ ⌊r * k⌋₊` below `n` number `⌊r * n⌋₊`. -/
theorem setCountBelow_floorJumpSet {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (n : ℕ) :
    setCountBelow (floorJumpSet r) n = ⌊r * n⌋₊ := by
  induction n with
  | zero => simp [setCountBelow]
  | succ n ih =>
    have hn0 : (0 : ℝ) ≤ r * n := by positivity
    have hmono : ⌊r * n⌋₊ ≤ ⌊r * (n + 1)⌋₊ := Nat.floor_le_floor (by nlinarith)
    have hup : ⌊r * (n + 1)⌋₊ ≤ ⌊r * n⌋₊ + 1 := by
      rw [← Nat.floor_add_one hn0]
      exact Nat.floor_le_floor (by nlinarith)
    push_cast
    by_cases hn : n ∈ floorJumpSet r
    · rw [setCountBelow_succ_of_mem hn, ih]
      have : ⌊r * n⌋₊ < ⌊r * (n + 1)⌋₊ := hn
      omega
    · rw [setCountBelow_succ_of_notMem hn, ih]
      have : ¬⌊r * n⌋₊ < ⌊r * (n + 1)⌋₊ := hn
      omega

/-- For `0 ≤ r ≤ 1`, the jump points of `k ↦ ⌊r * k⌋₊` have asymptotic density `r`. -/
theorem hasDensity_floorJumpSet {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r ≤ 1) :
    HasDensity (floorJumpSet r) r := by
  unfold HasDensity
  simp_rw [setCountBelow_floorJumpSet hr0 hr1]
  exact (tendsto_nat_floor_mul_div_atTop hr0).comp tendsto_natCast_atTop_atTop

/-! ### Points described by their sets of values -/

/-- The range of a point of Duncan's space has the point's density. -/
theorem hasDensity_range (x : DuncanSpace) : HasDensity (range x.val.1) x.val.2 :=
  x.property.2.2

/-- The density of a point of Duncan's space lies between zero and one. -/
theorem density_mem_Icc (x : DuncanSpace) : x.val.2 ∈ Icc (0 : ℝ) 1 :=
  ⟨(hasDensity_range x).nonneg, (hasDensity_range x).le_one⟩

/-- No point of Duncan's space takes the value zero. -/
theorem zero_notMem_range (x : DuncanSpace) : 0 ∉ range x.val.1 := by
  rintro ⟨i, hi⟩
  exact (x.property.2.1 i).ne' hi

/-- An infinite set is the range of its enumeration. -/
private theorem range_nth_mem {A : Set ℕ} (hA : A.Infinite) :
    range (Nat.nth fun k ↦ k ∈ A) = A :=
  (Nat.range_nth_of_infinite (p := fun k ↦ k ∈ A) hA).trans Set.ofPred_mem_eq

/-- The point of Duncan's space enumerating an infinite set of positive integers with
asymptotic density `δ`. -/
def ofSet (A : Set ℕ) (h0 : 0 ∉ A) (hA : A.Infinite) (δ : ℝ) (hδ : HasDensity A δ) :
    DuncanSpace :=
  ⟨(Nat.nth fun k ↦ k ∈ A, δ), Nat.nth_strictMono (p := fun k ↦ k ∈ A) hA,
    fun i ↦ Nat.pos_of_ne_zero fun h ↦
      h0 (h ▸ Nat.nth_mem_of_infinite (p := fun k ↦ k ∈ A) hA i), by
      change HasDensity (range (Nat.nth fun k ↦ k ∈ A)) δ
      rwa [range_nth_mem hA]⟩

/-- The point enumerating `A` has range `A`. -/
theorem range_ofSet {A : Set ℕ} {h0 : 0 ∉ A} {hA : A.Infinite} {δ : ℝ} {hδ : HasDensity A δ} :
    range (ofSet A h0 hA δ hδ).val.1 = A :=
  range_nth_mem hA

/-- The point enumerating `A` has density `δ`. -/
theorem density_ofSet {A : Set ℕ} {h0 : 0 ∉ A} {hA : A.Infinite} {δ : ℝ} {hδ : HasDensity A δ} :
    (ofSet A h0 hA δ hδ).val.2 = δ :=
  rfl

/-- Two strictly increasing sequences whose ranges agree up to `x N` agree up to index `N`. -/
theorem eq_of_agree_range {x y : ℕ → ℕ} (hx : StrictMono x) (hy : StrictMono y) {N : ℕ}
    (h : ∀ k ≤ x N, k ∈ range y ↔ k ∈ range x) {i : ℕ} (hi : i ≤ N) : y i = x i := by
  have hle : x i ≤ x N := hx.monotone hi
  obtain ⟨j, hj⟩ := (h _ hle).mpr (mem_range_self i)
  have hcount : sequenceCountBelow y (x i) = sequenceCountBelow x (x i) :=
    setCountBelow_congr fun k hk ↦ h k (by omega)
  rw [countBelow_at_term x hx i, ← hj, countBelow_at_term y hy j] at hcount
  subst hcount
  exact hj

/-- Every neighbourhood of `x` contains every point whose range agrees with that of `x` below
some `M` and whose density is close to that of `x`. -/
theorem exists_agree_range_subset {x : DuncanSpace} {U : Set DuncanSpace} (hU : U ∈ 𝓝 x) :
    ∃ M : ℕ, ∃ ε > 0, ∀ y : DuncanSpace,
      (∀ k < M, k ∈ range y.val.1 ↔ k ∈ range x.val.1) → |y.val.2 - x.val.2| < ε → y ∈ U := by
  obtain ⟨N, ε, hε, hsub⟩ := exists_prefix_density_subset hU
  refine ⟨x.val.1 N + 1, ε, hε, fun y hy hδ ↦ hsub y (fun i hi ↦ ?_) hδ⟩
  exact eq_of_agree_range x.property.1 y.property.1 (fun k hk ↦ hy k (Nat.lt_succ_of_le hk)) hi.le

/-- A sequence of points `y n` whose `n`th term has range agreeing with that of `x` below `n`,
and whose densities converge to that of `x`, converges to `x`. -/
theorem tendsto_of_agree_range {y : ℕ → DuncanSpace} {x : DuncanSpace}
    (h : ∀ n, ∀ k < n, k ∈ range (y n).val.1 ↔ k ∈ range x.val.1)
    (hδ : Tendsto (fun n ↦ (y n).val.2) atTop (𝓝 x.val.2)) : Tendsto y atTop (𝓝 x) := by
  apply tendsto_subtype_rng.mpr
  apply Filter.Tendsto.prodMk_nhds _ hδ
  apply tendsto_pi_nhds.mpr
  intro i
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop (x.val.1 i)] with n hn
  exact (eq_of_agree_range x.property.1 (y n).property.1 (N := i)
    (fun k hk ↦ h n k (by omega)) le_rfl).symm

/-- The set agreeing with `A` below `n` and with `B` from `n` on. -/
private def splice (A B : Set ℕ) (n : ℕ) : Set ℕ := {k | k < n ∧ k ∈ A ∨ n ≤ k ∧ k ∈ B}

/-- Below `n`, a splice agrees with its first set. -/
private theorem mem_splice_of_lt {A B : Set ℕ} {n k : ℕ} (hk : k < n) :
    k ∈ splice A B n ↔ k ∈ A := by
  simp only [splice, mem_ofPred_eq, hk, true_and, not_le.mpr hk, false_and, or_false]

/-- From `n` on, a splice agrees with its second set. -/
private theorem mem_splice_of_le {A B : Set ℕ} {n k : ℕ} (hk : n ≤ k) :
    k ∈ splice A B n ↔ k ∈ B := by
  simp only [splice, mem_ofPred_eq, hk, true_and, not_lt.mpr hk, false_and, false_or]

/-- Every finite pattern of membership below `n > 0` not containing `0` is the initial pattern
of a point of Duncan's space of any prescribed density in `(0, 1]`. -/
theorem exists_agree_density (A : Set ℕ) (h0 : 0 ∉ A) (n : ℕ) (hn : 0 < n) {r : ℝ}
    (hr0 : 0 < r) (hr1 : r ≤ 1) :
    ∃ y : DuncanSpace, (∀ k < n, k ∈ range y.val.1 ↔ k ∈ A) ∧ y.val.2 = r := by
  have hS : HasDensity (splice A (floorJumpSet r) n) r :=
    (hasDensity_floorJumpSet hr0.le hr1).of_agree_above n fun k hk ↦ (mem_splice_of_le hk).symm
  have h0S : 0 ∉ splice A (floorJumpSet r) n := fun h ↦ h0 ((mem_splice_of_lt hn).mp h)
  refine ⟨ofSet _ h0S (hS.infinite hr0) r hS, fun k hk ↦ ?_, rfl⟩
  rw [range_ofSet]
  exact mem_splice_of_lt hk

/-! ### The greedy construction -/

/-- The points of `C` whose ranges agree with `F` below `n`. -/
private def extensions (C : Set DuncanSpace) (F : Set ℕ) (n : ℕ) : Set DuncanSpace :=
  {y | y ∈ C ∧ ∀ k < n, k ∈ range y.val.1 ↔ k ∈ F}

/-- Extensions depend only on the pattern below `n`. -/
private theorem extensions_congr {C : Set DuncanSpace} {F G : Set ℕ} {n : ℕ}
    (h : ∀ k < n, k ∈ F ↔ k ∈ G) : extensions C F n = extensions C G n := by
  ext y
  simp only [extensions, mem_ofPred_eq]
  exact and_congr_right fun _ ↦ forall₂_congr fun k hk ↦ iff_congr Iff.rfl (h k hk)

/-- Agreeing on a longer initial segment is more restrictive. -/
private theorem extensions_anti {C : Set DuncanSpace} {F : Set ℕ} {m n : ℕ} (hmn : m ≤ n) :
    extensions C F n ⊆ extensions C F m :=
  fun _ hy ↦ ⟨hy.1, fun k hk ↦ hy.2 k (hk.trans_le hmn)⟩

/-- The supremum of the densities of the points of `C` agreeing with `F` below `n` (meaningful
when there is such a point). -/
private def supDensity (C : Set DuncanSpace) (F : Set ℕ) (n : ℕ) : ℝ :=
  sSup ((fun y : DuncanSpace ↦ y.val.2) '' extensions C F n)

/-- The densities of extensions are bounded above by one. -/
private theorem bddAbove_density (C : Set DuncanSpace) (F : Set ℕ) (n : ℕ) :
    BddAbove ((fun y : DuncanSpace ↦ y.val.2) '' extensions C F n) :=
  ⟨1, by rintro _ ⟨y, -, rfl⟩; exact (density_mem_Icc y).2⟩

/-- The density of an extension is at most the supremum. -/
private theorem le_supDensity {C : Set DuncanSpace} {F : Set ℕ} {n : ℕ} {y : DuncanSpace}
    (hy : y ∈ extensions C F n) : y.val.2 ≤ supDensity C F n :=
  le_csSup (bddAbove_density C F n) ⟨y, hy, rfl⟩

/-- When there are extensions, the supremum of their densities is at most one. -/
private theorem supDensity_le_one {C : Set DuncanSpace} {F : Set ℕ} {n : ℕ}
    (hne : (extensions C F n).Nonempty) : supDensity C F n ≤ 1 :=
  csSup_le (hne.image _) (by rintro _ ⟨y, -, rfl⟩; exact (density_mem_Icc y).2)

/-- When there are always extensions, the supremum of their densities decreases. -/
private theorem supDensity_anti {C : Set DuncanSpace} {F : Set ℕ}
    (hne : ∀ n, (extensions C F n).Nonempty) : Antitone (supDensity C F) :=
  fun m n hmn ↦ csSup_le_csSup (bddAbove_density C F m) ((hne n).image _)
    (image_mono (extensions_anti hmn))

/-- The greedy rule deciding whether to take `n`, given the set `F` of numbers taken below `n`:
below `M`, copy `P`; from `M` on, take `n` when the number of elements of `F` below `n` is at
most `n` times the supremum of the densities of the points of `C` agreeing with `F` below
`n`. -/
private def GreedyRule (C : Set DuncanSpace) (P : Set ℕ) (M : ℕ) (F : Set ℕ) (n : ℕ) : Prop :=
  n < M ∧ n ∈ P ∨ M ≤ n ∧ (setCountBelow F n : ℝ) ≤ supDensity C F n * n

/-- The greedy rule at `n` depends only on the pattern below `n`. -/
private theorem greedyRule_congr {C : Set DuncanSpace} {P : Set ℕ} {M : ℕ} {F G : Set ℕ}
    {n : ℕ} (h : ∀ k < n, k ∈ F ↔ k ∈ G) : GreedyRule C P M F n ↔ GreedyRule C P M G n := by
  simp only [GreedyRule, supDensity, setCountBelow_congr h, extensions_congr h]

/-- The numbers below `n` taken by the greedy rule. -/
private def greedyWord (C : Set DuncanSpace) (P : Set ℕ) (M : ℕ) : ℕ → Set ℕ
  | 0 => ∅
  | n + 1 => {k | k ∈ greedyWord C P M n ∨ k = n ∧ GreedyRule C P M (greedyWord C P M n) n}

/-- The set of numbers taken by the greedy rule. -/
private def greedySet (C : Set DuncanSpace) (P : Set ℕ) (M : ℕ) : Set ℕ :=
  {k | k ∈ greedyWord C P M (k + 1)}

/-- The greedy word of length `n` lies below `n`. -/
private theorem lt_of_mem_greedyWord {C : Set DuncanSpace} {P : Set ℕ} {M : ℕ} {n k : ℕ}
    (hk : k ∈ greedyWord C P M n) : k < n := by
  induction n with
  | zero => exact absurd hk (notMem_empty k)
  | succ n ih =>
    rcases hk with hk | ⟨rfl, -⟩
    · exact (ih hk).trans (Nat.lt_succ_self n)
    · exact Nat.lt_succ_self k

/-- The greedy word of length `n` is the greedy set below `n`. -/
private theorem mem_greedyWord_iff {C : Set DuncanSpace} {P : Set ℕ} {M : ℕ} {n k : ℕ}
    (hk : k < n) : k ∈ greedyWord C P M n ↔ k ∈ greedySet C P M := by
  induction n with
  | zero => exact absurd hk (Nat.not_lt_zero k)
  | succ n ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hkn | rfl
    · change k ∈ greedyWord C P M n ∨ k = n ∧ _ ↔ _
      rw [← ih hkn]
      exact or_iff_left fun h ↦ hkn.ne h.1
    · rfl

/-- The greedy set takes `n` exactly when the greedy rule says so. -/
private theorem mem_greedySet_iff {C : Set DuncanSpace} {P : Set ℕ} {M : ℕ} (n : ℕ) :
    n ∈ greedySet C P M ↔ GreedyRule C P M (greedySet C P M) n := by
  change n ∈ greedyWord C P M n ∨ n = n ∧ GreedyRule C P M (greedyWord C P M n) n ↔ _
  rw [greedyRule_congr fun k hk ↦ mem_greedyWord_iff hk]
  simp only [true_and, or_iff_right fun h ↦ (lt_of_mem_greedyWord h).false]

/-- Below `M` the greedy set copies `P`. -/
private theorem mem_greedySet_of_lt {C : Set DuncanSpace} {P : Set ℕ} {M k : ℕ} (hk : k < M) :
    k ∈ greedySet C P M ↔ k ∈ P := by
  rw [mem_greedySet_iff, GreedyRule]
  simp only [hk, true_and, not_le.mpr hk, false_and, or_false]

/-- From `M` on, the count of the greedy set grows by one exactly when the proportion of the
greedy set below `n` is at most its target. -/
private theorem setCountBelow_greedySet_succ {C : Set DuncanSpace} {P : Set ℕ} {M n : ℕ}
    (hn : M ≤ n) :
    (setCountBelow (greedySet C P M) (n + 1) : ℝ) =
      if (setCountBelow (greedySet C P M) n : ℝ) ≤ supDensity C (greedySet C P M) n * n then
        (setCountBelow (greedySet C P M) n : ℝ) + 1
      else (setCountBelow (greedySet C P M) n : ℝ) := by
  have hmem : n ∈ greedySet C P M ↔
      (setCountBelow (greedySet C P M) n : ℝ) ≤ supDensity C (greedySet C P M) n * n := by
    rw [mem_greedySet_iff, GreedyRule]
    simp only [not_lt.mpr hn, false_and, hn, true_and, false_or]
  by_cases h : (setCountBelow (greedySet C P M) n : ℝ) ≤ supDensity C (greedySet C P M) n * n
  · rw [setCountBelow_succ_of_mem (hmem.mpr h), Nat.cast_succ, ite_eq_left h]
  · rw [setCountBelow_succ_of_notMem (mt hmem.mp h), ite_eq_right h]

/-- Near a point `x` of an open set `U` there is a density `r ∈ (0, 1]`, larger than that of `x`
when that is less than one, such that every pattern agreeing with `x` below some `M > 0`
extends below every `n` to a point of `U` of density `r`. -/
private theorem exists_extension_of_mem_nhds {x : DuncanSpace} {U : Set DuncanSpace}
    (hU : U ∈ 𝓝 x) :
    ∃ M : ℕ, 0 < M ∧ ∃ r : ℝ, r ∈ Ioc (0 : ℝ) 1 ∧ (x.val.2 < 1 → x.val.2 < r) ∧
      ∀ G : Set ℕ, 0 ∉ G → (∀ k < M, k ∈ G ↔ k ∈ range x.val.1) → ∀ n : ℕ,
        ∃ y ∈ extensions U G n, y.val.2 = r := by
  obtain ⟨M₀, ε, hε, hM₀⟩ := exists_agree_range_subset hU
  have hδ := density_mem_Icc x
  set r := min (x.val.2 + ε / 2) 1
  have hr0 : 0 < r := lt_min (by linarith [hδ.1]) one_pos
  have hr1 : r ≤ 1 := min_le_right _ _
  refine ⟨M₀ + 1, M₀.succ_pos, r, ⟨hr0, hr1⟩, fun hx1 ↦ lt_min (by linarith) hx1,
    fun G hG0 hGx n ↦ ?_⟩
  obtain ⟨y, hy, hyr⟩ := exists_agree_density G hG0 (max n (M₀ + 1)) (by omega) hr0 hr1
  refine ⟨y, ⟨hM₀ y (fun k hk ↦ (hy k (by omega)).trans (hGx k (by omega))) ?_,
    fun k hk ↦ hy k (by omega)⟩, hyr⟩
  rw [hyr, abs_lt]
  constructor
  · linarith [le_min (show x.val.2 ≤ x.val.2 + ε / 2 by linarith) hδ.2]
  · linarith [min_le_left (x.val.2 + ε / 2) 1]

/-- If a closed set `C` has extensions of `G` below every `n`, and the suprema of their densities
converge to the density `t` of `G`, then the point enumerating `G` lies in `C`. -/
private theorem ofSet_mem_of_isClosed {C : Set DuncanSpace} (hC : IsClosed C) {G : Set ℕ}
    {h0 : 0 ∉ G} {hG : G.Infinite} {t : ℝ} {hGt : HasDensity G t}
    (hne : ∀ n, (extensions C G n).Nonempty) (hst : Tendsto (supDensity C G) atTop (𝓝 t)) :
    ofSet G h0 hG t hGt ∈ C := by
  have hB (n : ℕ) : ∃ y ∈ extensions C G n, supDensity C G n - 1 / ((n : ℝ) + 1) < y.val.2 := by
    have : 0 < 1 / ((n : ℝ) + 1) := by positivity
    obtain ⟨_, ⟨y, hy, rfl⟩, hlt⟩ := exists_lt_of_lt_csSup ((hne n).image _)
      (show supDensity C G n - 1 / ((n : ℝ) + 1) < supDensity C G n by linarith)
    exact ⟨y, hy, hlt⟩
  choose B hB using hB
  have hlow : Tendsto (fun n : ℕ ↦ supDensity C G n - 1 / ((n : ℝ) + 1)) atTop (𝓝 t) := by
    simpa only [sub_zero] using hst.sub tendsto_one_div_add_atTop_nhds_zero_nat
  have hBδ : Tendsto (fun n ↦ (B n).val.2) atTop (𝓝 t) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le hlow hst (fun n ↦ (hB n).2.le)
      fun n ↦ le_supDensity (hB n).1
  refine hC.mem_of_tendsto (tendsto_of_agree_range (fun n k hk ↦ ?_) hBδ)
    (Eventually.of_forall fun n ↦ (hB n).1.1)
  rw [range_ofSet]
  exact (hB n).1.2 k hk

/-! ### Clopen sets -/

/-- **Clopen sets of Duncan's space.** Every nonempty clopen subset of Duncan's space contains a
point of density one. -/
theorem exists_density_eq_one_of_isClopen {C : Set DuncanSpace} (hC : IsClopen C)
    (hne : C.Nonempty) : ∃ x ∈ C, x.val.2 = 1 := by
  obtain ⟨x₀, hx₀⟩ := hne
  obtain ⟨M, hM, α, ⟨hα0, -⟩, -, hext⟩ := exists_extension_of_mem_nhds (hC.isOpen.mem_nhds hx₀)
  -- The greedy set, copying `x₀` below `M`.
  set G := greedySet C (range x₀.val.1) M
  have hG0 : 0 ∉ G := fun h ↦ zero_notMem_range x₀ ((mem_greedySet_of_lt hM).mp h)
  have hextG := hext G hG0 fun k hk ↦ mem_greedySet_of_lt hk
  have hne (n : ℕ) : (extensions C G n).Nonempty :=
    let ⟨y, hy, _⟩ := hextG n; ⟨y, hy⟩
  -- The targets decrease to `t ≥ α > 0`, and the greedy set has density `t`.
  set s := supDensity C G
  have hαs (n : ℕ) : α ≤ s n :=
    let ⟨_, hy, hyα⟩ := hextG n; hyα ▸ le_supDensity hy
  have hsbdd : BddBelow (range s) := ⟨α, by rintro _ ⟨n, rfl⟩; exact hαs n⟩
  set t := ⨅ n, s n
  have hst : Tendsto s atTop (𝓝 t) := tendsto_atTop_ciInf (supDensity_anti hne) hsbdd
  have ht0 : 0 < t := hα0.trans_le (le_ciInf hαs)
  have ht1 : t ≤ 1 := (ciInf_le hsbdd 0).trans (supDensity_le_one (hne 0))
  have hG : HasDensity G t :=
    GreedyAverage.tendsto_div hst ht0.le ht1 fun _ hn ↦ setCountBelow_greedySet_succ hn
  -- The point enumerating `G` lies in `C`, since `C` is closed.
  set p := ofSet G hG0 (hG.infinite ht0) t hG
  have hpC : p ∈ C := ofSet_mem_of_isClosed hC.isClosed hne hst
  -- Its density `t` is one, since `C` is open: otherwise every target would be at least some
  -- `r > t`.
  refine ⟨p, hpC, ?_⟩
  by_contra hp1
  obtain ⟨_, -, r, -, htr, hextp⟩ := exists_extension_of_mem_nhds (hC.isOpen.mem_nhds hpC)
  have hrt : r ≤ t := le_ciInf fun n ↦ by
    obtain ⟨_, hy, hyr⟩ := hextp G hG0 (fun k _ ↦ by rw [range_ofSet]) n
    exact hyr ▸ le_supDensity hy
  exact (htr (lt_of_le_of_ne ht1 hp1)).not_ge hrt

end TopologyByExample.DuncanSpace
