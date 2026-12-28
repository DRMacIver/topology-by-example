/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Guided
public import TopologyByExample.Theorems.FanGuessing.Steps
public import Mathlib.Order.SuccPred.Limit
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Finite information for choosing the levels at a limit stage

The even letters of a path determine increasing ordinals. To use the stage at the ith
ordinal we wait for its finite levels to agree with the earlier stages and for the
estimates with exponent i to hold for the first i fans. Each waiting time depends only
on the even letters seen so far and the stages up to the current ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter
open scoped Finset

namespace TopologyByExample.Capturing.Guided

open OrdinalCombinatorics (OmegaOne)
open Order

/-- The first countable ordinal. -/
scoped instance : OrderBot OmegaOne := WellFoundedLT.toOrderBot OmegaOne

/-- The successor of a countable ordinal is countable. -/
scoped instance : SuccOrder OmegaOne := SuccOrder.ofLinearWellFoundedLT OmegaOne

variable {p q : Path} {R S : Run} {b : OmegaOne} {i j n : ℕ}

/-- The ordinals used by a path. Each step moves beyond the next even letter. -/
@[expose] def stage (p : Path) : ℕ → OmegaOne
  | 0 => ⊥
  | i + 1 => succ (max (stage p i) (p (2 * i)))

theorem stage_strict (p : Path) : StrictMono (stage p) :=
  strictMono_nat_of_lt_succ fun _ ↦ (le_max_left _ _).trans_lt (lt_succ _)

theorem letter_lt (p : Path) (h : j < i) : p (2 * j) < stage p i :=
  ((le_max_right _ _).trans_lt (lt_succ _)).trans_le
    (show succ (max (stage p j) (p (2 * j))) ≤ stage p i from (stage_strict p).monotone h)

theorem Valid.stage_lt {H : OmegaOne → ℕ} {P : Prediction} (hv : Valid H P b) (i : ℕ) :
    stage P.path i < b := by
  induction i with
  | zero => exact (bot_le.trans_lt (hv.below 0))
  | succ i ih =>
    obtain ⟨d, hd, h⟩ := hv.limit _ (max_lt ih (hv.below i))
    exact (succ_le_of_lt h).trans_lt hd

/-- Two paths have the same first `n` even letters. -/
@[expose] def Same (p q : Path) (n : ℕ) : Prop := ∀ j < n, p (2 * j) = q (2 * j)

theorem Same.mono (h : Same p q i) (hj : j ≤ i) : Same p q j :=
  fun l hl ↦ h l (hl.trans_le hj)

theorem Same.stage_eq (h : Same p q i) : stage p i = stage q i := by
  induction i with
  | zero => rfl
  | succ i ih => rw [stage, stage, h i i.lt_succ_self, ih (h.mono i.le_succ)]

/-- The two estimates on a fan, at one index with one exponent. -/
@[expose] def Estimates (R : Run) (d a : OmegaOne) (i k : ℕ) : Prop :=
  let F := (R d).fan k
  (2 ^ #((R a).level F.1 \ (R d).level F.1)) ^ i ≤ k ∧
    ∀ x ∈ points R a, k ^ k ≤ (levels (points R d) (R d).level (R d).level F k x).ncard →
      k ^ i ≤ (levels (points R a) (R d).level (R a).level F k x).ncard

/-- After `z`, the current finite levels agree with the previous ones, leave enough space
and satisfy the estimates at all relevant fan endpoints. -/
@[expose] def Ready (R : Run) (p : Path) (i z : ℕ) : Prop :=
  (∀ n ≥ z, #((R (stage p i)).level n) + i ≤ n) ∧
  (∀ j < i, ∀ n ≥ z, ∀ x, x ∈ (R (stage p j)).level n ↔
    x ∈ (R (stage p i)).level n ∧ x < stage p j) ∧
  ∀ j < i, ∀ k, z ≤ ((R (p (2 * j))).fan k).1 → k ≤ ((R (p (2 * j))).fan k).1 →
    Estimates R (p (2 * j)) (stage p i) i k

private theorem estimates_eq {a d : OmegaOne} {k : ℕ}
    (h : ∀ x ≤ a, R x = S x) (hd : d ≤ a) :
    Estimates R d a i k = Estimates S d a i k := by
  have hc (c : OmegaOne) (hc : c ≤ a) : points R c = points S c := by
    ext x
    exact forall₂_congr fun y hy ↦ by rw [h y (hy.le.trans hc)]
  unfold Estimates
  rw [h d hd, h a le_rfl, hc a le_rfl, hc d hd]

theorem ready_eq (hs : Same p q i) (h : ∀ x ≤ stage p i, R x = S x) :
    Ready R p i n = Ready S q i n := by
  unfold Ready
  rw [← hs.stage_eq, h _ le_rfl]
  congr 1
  refine propext (and_congr (forall₂_congr fun j hj ↦ ?_) (forall₂_congr fun j hj ↦ ?_))
  · rw [← (hs.mono hj.le).stage_eq, h _ ((stage_strict p).monotone hj.le)]
  · have hd := (letter_lt p hj).le
    rw [← hs j hj, h _ hd]
    exact forall_congr' fun k ↦ by rw [estimates_eq h hd]

/-- The first time from which it is safe to use stage `i`. -/
@[expose] def waitAt (R : Run) (p : Path) (i : ℕ) : ℕ :=
  sInf {z | Ready R p i z}

theorem waitAt_eq (hs : Same p q i) (h : ∀ x ≤ stage p i, R x = S x) :
    waitAt R p i = waitAt S q i := by
  unfold waitAt
  congr 1
  exact Set.ext fun _ ↦ Iff.of_eq (ready_eq hs h)

/-- The first safe time exists at every stage of a run. -/
theorem waitAt_ready (h : Continues R (stage p i) (R (stage p i)).level) :
    Ready R p i (waitAt R p i) := by
  classical
  have he (j : ℕ) (hj : j < i) : ∃ z, ∀ k, z ≤ ((R (p (2 * j))).fan k).1 →
      k ≤ ((R (p (2 * j))).fan k).1 → Estimates R (p (2 * j)) (stage p i) i k := by
    have hd := letter_lt p hj
    obtain ⟨m, hm⟩ := eventually_atTop.mp ((h.thin _ hd i).and (h.keeps _ hd i))
    refine ⟨∑ k ∈ Finset.range m, (((R (p (2 * j))).fan k).1 + 1), fun k hk hF ↦ ?_⟩
    have hmk : m ≤ k := by
      by_contra! h'
      have := Finset.single_le_sum (f := fun k ↦ ((R (p (2 * j))).fan k).1 + 1)
        (fun _ _ ↦ Nat.zero_le _) (Finset.mem_range.mpr h')
      exact Nat.not_succ_le_self _ (this.trans hk)
    exact ⟨(hm k hmk).1 hF, (hm k hmk).2⟩
  choose! z hz using he
  obtain ⟨a, ha⟩ := eventually_atTop.mp ((h.slack i).and
    ((eventually_all_finset (Finset.range i)).mpr fun j hj ↦
      h.coheres _ (stage_strict p (Finset.mem_range.mp hj))))
  apply Nat.sInf_mem (s := {t | Ready R p i t})
  refine ⟨a + ∑ j ∈ Finset.range i, z j, fun n hn ↦ (ha n (by omega)).1, fun j hj n hn ↦
    (ha n (by omega)).2 j (Finset.mem_range.mpr hj), fun j hj k hk ↦ hz j hj k ?_⟩
  exact (Finset.single_le_sum (f := z) (fun _ _ ↦ Nat.zero_le _) (Finset.mem_range.mpr hj)).trans
    ((Nat.le_add_left _ _).trans hk)

/-- Successive starting times include room to read the next pair of letters. -/
@[expose] def start (R : Run) (p : Path) : ℕ → ℕ
  | 0 => 0
  | i + 1 => start R p i + 2 + waitAt R p (i + 1)

theorem start_strict (R : Run) (p : Path) : StrictMono (start R p) :=
  strictMono_nat_of_lt_succ fun i ↦ by rw [start]; omega

theorem double_le_start (R : Run) (p : Path) (i : ℕ) : 2 * i ≤ start R p i := by
  induction i with
  | zero => simp
  | succ i ih => rw [start]; omega

theorem waitAt_le_start (R : Run) (p : Path) (hi : 0 < i) : waitAt R p i ≤ start R p i := by
  cases i with
  | zero => contradiction
  | succ i => rw [start]; exact Nat.le_add_left _ _

theorem start_eq (hs : Same p q i) (h : ∀ x ≤ stage p i, R x = S x) :
    start R p i = start S q i := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [start, start, waitAt_eq hs h, ih (hs.mono i.le_succ)
      (fun x hx ↦ h x (hx.trans ((stage_strict p).monotone i.le_succ)))]

/-- The last stage whose starting time is at most `n`. -/
@[expose] def slot (R : Run) (p : Path) (n : ℕ) : ℕ :=
  Nat.findGreatest (fun i ↦ start R p i ≤ n) n

theorem start_slot_le (R : Run) (p : Path) (n : ℕ) : start R p (slot R p n) ≤ n :=
  Nat.findGreatest_spec (P := fun i ↦ start R p i ≤ n) (Nat.zero_le n) (by simp [start])

theorem double_slot_le (R : Run) (p : Path) (n : ℕ) : 2 * slot R p n ≤ n :=
  (double_le_start _ _ _).trans (start_slot_le R p n)

theorem le_slot (h : start R p i ≤ n) : i ≤ slot R p n :=
  Nat.le_findGreatest (P := fun j ↦ start R p j ≤ n) (((start_strict R p).id_le i).trans h) h

theorem slot_mono (R : Run) (p : Path) : Monotone (slot R p) :=
  fun _ _ h ↦ le_slot ((start_slot_le R p _).trans h)

/-- The finite set chosen at length `n` along the path `p`. -/
@[expose] def level (R : Run) (p : Path) (n : ℕ) : Finset OmegaOne :=
  (R (stage p (slot R p n))).level n

theorem level_eq (he : ∀ j, 2 * j < n → p (2 * j) = q (2 * j))
    (h : ∀ i, 2 * i ≤ n → ∀ x ≤ stage p i, R x = S x) :
    level R p n = level S q n := by
  have hs (i : ℕ) (hi : 2 * i ≤ n) : Same p q i := fun j hj ↦ he j (by omega)
  have ht (i : ℕ) (hi : 2 * i ≤ n) := start_eq (hs i hi) (h i hi)
  have ha := double_slot_le R p n
  have hb := double_slot_le S q n
  have hslot : slot R p n = slot S q n :=
    le_antisymm (le_slot ((ht _ ha).symm.trans_le (start_slot_le R p n)))
      (le_slot ((ht _ hb).trans_le (start_slot_le S q n)))
  unfold level
  rw [← hslot, h _ ha _ le_rfl, (hs _ ha).stage_eq]

theorem level_local (R : Run) : Local (level R) := fun _ _ _ he ↦
  level_eq (fun _ h ↦ he _ h) fun _ _ _ _ ↦ rfl

theorem Valid.level_eq {H : OmegaOne → ℕ} {P : Prediction} (hv : Valid H P b)
    (h : ∀ x < b, R x = S x) : level R P.path = level S P.path :=
  funext fun _ ↦ Guided.level_eq (fun _ _ ↦ rfl) fun i _ x hx ↦
    h x (hx.trans_lt (hv.stage_lt i))

end TopologyByExample.Capturing.Guided
