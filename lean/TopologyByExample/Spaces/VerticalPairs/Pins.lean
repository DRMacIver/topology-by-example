/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Data.Fintype.Pi
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.UniformSpace.UniformApproximation
import Mathlib.Tactic.Linarith

/-!
# Reserved pairs and diagonal avoidance

At each branch mark the next bit produces two different heights.
Every infinite continuation with that bit passes through the same
point. A partial selection can be avoided by choosing the other child
at each successive node.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function

namespace TopologyByExample.VerticalPairs

/-! ## Marked verticals and Cantor branches

At each level choose one distinct vertical for each word of that
length, together with upper and lower test verticals. Every nonempty
open set contains an entire level.
-/

/-- Infinite sequence of choices. -/
abbrev Branch := ℕ → Bool

/-- A finite sequence of choices. -/
abbrev Word (n : ℕ) := Fin n → Bool

/-- Marks of two kinds, the branching sites and the upper and lower tests. -/
abbrev Mark := (Σ n, Word n) ⊕ (ℕ × Bool)

/-- Level of a mark. -/
def level : Mark → ℕ
  | .inl s => s.1
  | .inr q => q.1

/-- First n bits. -/
def word (t : Branch) (n : ℕ) : Word n := fun i ↦ t i.val

/-- Node at level n on a given branch. -/
def node (t : Branch) (n : ℕ) : Mark := .inl ⟨n, word t n⟩

/-- Choose one branch through each child of a given node. -/
def child {n : ℕ} (w : Word n) (b : Bool) : Branch :=
  fun i ↦ if h : i < n then w ⟨i, h⟩ else b

@[simp]
theorem child_last {n : ℕ} (w : Word n) (b : Bool) : child w b n = b := by
  simp [child]

@[simp]
theorem child_word {n : ℕ} (w : Word n) (b : Bool) : word (child w b) n = w := by
  funext i
  exact dite_eq_left i.isLt

theorem exists_branch (b : ∀ n, Word n → Bool) :
    ∃ t : Branch, ∀ n, t n = b n (word t n) := by
  let f := fun n (g : ∀ i : ℕ, i < n → Bool) ↦ b n (fun i ↦ g i.val i.isLt)
  exact ⟨fun n ↦ Nat.strongRecOn n f, fun n ↦ Nat.strongRecOn_eq f n⟩

/-- An assignment of distinct positions whose complete levels meet every open set. -/
structure Layout where
  /-- Abscissa assigned to the mark. -/
  pos : Mark ↪ ℝ
  /-- Every nonempty open set contains all marks at some level. -/
  full : ∀ U : Set ℝ, IsOpen U → U.Nonempty → ∃ n, ∀ s, level s = n → pos s ∈ U

private theorem choose_seq (U : ℕ → Set ℝ) (hU : ∀ n, (U n).Infinite) :
    ∃ f : ℕ ↪ ℝ, ∀ n, f n ∈ U n := by
  have h (n : ℕ) (g : ∀ i, i < n → ℝ) :
      ∃ x ∈ U n, ∀ i (hi : i < n), x ≠ g i hi := by
    let r := fun i : Fin n ↦ g i.val i.isLt
    obtain ⟨x, hx, he⟩ := (hU n).exists_notMem_finite (finite_range r)
    exact ⟨x, hx, fun i hi hx' ↦ he ⟨⟨i, hi⟩, hx'.symm⟩⟩
  let F := fun n g ↦ (h n g).choose
  let f : ℕ → ℝ := fun n ↦ Nat.strongRecOn n F
  have spec (n : ℕ) : f n ∈ U n ∧ ∀ i < n, f n ≠ f i := by
    rw [show f n = F n (fun i _ ↦ f i) from Nat.strongRecOn_eq F n]
    exact (h n _).choose_spec
  have hi : Injective f := by
    intro n m he
    rcases lt_trichotomy n m with h' | h' | h'
    · exact ((spec m).2 n h' he.symm).elim
    · exact h'
    exact ((spec n).2 m h' he).elim
  exact ⟨⟨f, hi⟩, fun n ↦ (spec n).1⟩

theorem exists_layout : Nonempty Layout := by
  classical
  obtain ⟨B, hb⟩ := TopologicalSpace.exists_seq_basis ℝ
  let U := fun n ↦ if (B n).Nonempty then B n else univ
  have hu : ∀ n, (U n).Infinite := by
    intro n
    unfold U
    split
    · rename_i hn
      obtain ⟨a, b, hab, ha⟩ := (hb.isOpen (mem_range_self n)).exists_Ioo_subset hn
      exact (Ioo_infinite hab).mono ha
    exact infinite_univ
  obtain ⟨e, he⟩ := Countable.exists_injective_nat Mark
  have : Nonempty Mark := ⟨.inr (0, true)⟩
  obtain ⟨f, hf⟩ := choose_seq (fun i ↦ U (level (invFun e i))) fun _ ↦ hu _
  refine ⟨⟨⟨f ∘ e, f.injective.comp he⟩, ?_⟩⟩
  intro O hO h
  obtain ⟨_, ⟨n, rfl⟩, hn, hsub⟩ := hb.exists_nonempty_subset h hO
  refine ⟨n, fun s hs ↦ hsub ?_⟩
  have hh := hf (e s)
  rw [leftInverse_invFun he s, hs, show U n = B n from ite_eq_left hn] at hh
  exact hh

/-! ## Continuous curves with prescribed coincidences

Each bit chooses the left or right third of the current interval.
Shrink that third in proportion to the distance to the node's mark.
On the marked vertical the new interval becomes a point.
-/

namespace Layout

variable (M : Layout) (t : Branch) (x : ℝ)

/-- The width of the interval after n steps. -/
def width : ℕ → ℝ
  | 0 => 1
  | n + 1 => width n * min 1 |x - M.pos (node t n)| / 3

/-- Left endpoint of the interval after n steps. -/
def lo : ℕ → ℝ
  | 0 => 0
  | n + 1 => lo n + (if t n then 2 else 0) * M.width t x n / 3

/-- Height of a curve. -/
def height := ⨆ n, M.lo t x n

theorem width_nonneg (n : ℕ) : 0 ≤ M.width t x n := by
  induction n with
  | zero => simp [width]
  | succ n ih =>
    rw [width]
    exact div_nonneg (mul_nonneg ih (le_min zero_le_one (abs_nonneg _))) (by norm_num)

theorem width_next (n : ℕ) : M.width t x (n + 1) ≤ M.width t x n / 3 := by
  rw [width]
  exact div_le_div_of_nonneg_right
    (mul_le_of_le_one_right (M.width_nonneg _ _ _) (min_le_left _ _)) (by norm_num)

theorem width_bound (n : ℕ) : M.width t x n ≤ (1 / 3 : ℝ) ^ n := by
  induction n with
  | zero => simp [width]
  | succ n ih =>
    rw [pow_succ]
    linarith [M.width_next t x n]

theorem lo_mono : Monotone (M.lo t x) := by
  apply monotone_nat_of_le_succ
  intro n
  rw [lo]
  exact le_add_of_nonneg_right (div_nonneg (mul_nonneg (by split <;> norm_num)
    (M.width_nonneg _ _ _)) (by norm_num))

theorem hi_anti : Antitone (fun n ↦ M.lo t x n + M.width t x n) := by
  apply antitone_nat_of_succ_le
  intro n
  rw [lo]
  split <;> linarith [M.width_next t x n, M.width_nonneg t x n]

theorem bounds (n : ℕ) :
    M.height t x ∈ Icc (M.lo t x n) (M.lo t x n + M.width t x n) := by
  have he (m : ℕ) : M.lo t x m ≤ M.lo t x n + M.width t x n := by
    rcases le_total m n with h | h
    · exact (M.lo_mono t x h).trans (le_add_of_nonneg_right (M.width_nonneg _ _ _))
    exact (le_add_of_nonneg_right (M.width_nonneg _ _ _)).trans (M.hi_anti t x h)
  have h : BddAbove (range (M.lo t x)) := ⟨_, by rintro _ ⟨m, rfl⟩; exact he m⟩
  exact ⟨le_ciSup h n, ciSup_le he⟩

theorem unit (t : Branch) (x : ℝ) : M.height t x ∈ Icc (0 : ℝ) 1 := by
  simpa only [lo, width, zero_add] using M.bounds t x 0

theorem width_cont (n : ℕ) : Continuous (fun q : Branch × ℝ ↦ M.width q.1 q.2 n) := by
  induction n with
  | zero => simp only [width]; exact continuous_const
  | succ n ih =>
    have h₁ : Continuous (fun q : Branch × ℝ ↦ word q.1 n) :=
      continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_fst
    have h₂ : Continuous (fun w : Word n ↦ M.pos (.inl ⟨n, w⟩)) :=
      continuous_of_discreteTopology
    simp only [width]
    exact (ih.mul (continuous_const.min (continuous_snd.sub (h₂.comp h₁)).abs)).div_const _

theorem lo_cont (n : ℕ) : Continuous (fun q : Branch × ℝ ↦ M.lo q.1 q.2 n) := by
  induction n with
  | zero => simp only [lo]; exact continuous_const
  | succ n ih =>
    have h₁ : Continuous (fun b : Bool ↦ if b then (2:ℝ) else 0) :=
      continuous_of_discreteTopology
    simp only [lo]
    exact ih.add (((h₁.comp ((continuous_apply n).comp continuous_fst)).mul
      (M.width_cont n)).div_const _)

theorem height_cont : Continuous (fun q : Branch × ℝ ↦ M.height q.1 q.2) := by
  have ht : TendstoUniformly (fun n (q : Branch × ℝ) ↦ M.lo q.1 q.2 n)
      (fun q ↦ M.height q.1 q.2) atTop := by
    apply Metric.tendstoUniformly_iff.mpr
    intro ε hε
    have hp := tendsto_pow_atTop_nhds_zero_of_lt_one
      (show (0 : ℝ) ≤ 1 / 3 by norm_num) (by norm_num)
    filter_upwards [hp.eventually (gt_mem_nhds hε)] with n hn q
    have hb := M.bounds q.1 q.2 n
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith [hb.1, hb.2, M.width_bound q.1 q.2 n]
  exact ht.continuous (Eventually.of_forall M.lo_cont).frequently

theorem continuous (t : Branch) : Continuous (M.height t) :=
  M.height_cont.comp (continuous_const.prodMk continuous_id)

end Layout

namespace Layout

variable (M : Layout) {t u : Branch} {x : ℝ} {n : ℕ}

private theorem initial (h : ∀ i < n, t i = u i) (x : ℝ) :
    M.lo t x n = M.lo u x n ∧ M.width t x n = M.width u x n := by
  induction n with
  | zero => simp [lo, width]
  | succ n ih =>
    obtain ⟨hl, hw⟩ := ih (fun i hi ↦ h i (Nat.lt_succ_of_lt hi))
    have e : word t n = word u n := funext fun i ↦ h i.val (Nat.lt_succ_of_lt i.isLt)
    constructor
    · rw [lo, lo, hl, hw, h n (Nat.lt_succ_self _)]
    rw [width, width, hw, node, node, e]

private theorem positive (ht : ∀ i < n, x ≠ M.pos (node t i)) :
    0 < M.width t x n := by
  induction n with
  | zero => simp [width]
  | succ n ih =>
    rw [width]
    exact div_pos (mul_pos (ih (fun i hi ↦ ht _ (Nat.lt_succ_of_lt hi)))
      (lt_min zero_lt_one (abs_pos.mpr (sub_ne_zero.mpr (ht n (Nat.lt_succ_self _))))))
      (by norm_num)

private theorem agree (he : M.height t x = M.height u x)
    (ht : ∀ i < n, x ≠ M.pos (node t i)) : t n = u n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    obtain ⟨hl, hw⟩ := M.initial (t := t) (u := u)
      (fun i hi ↦ ih i hi (fun j hj ↦ ht j (hj.trans hi))) x
    have hp := M.positive ht
    have h₁ := M.bounds t x (n+1)
    have h₂ := M.bounds u x (n+1)
    have h₃ := M.width_next t x n
    have h₄ := M.width_next u x n
    rw [lo, hl, hw, he] at h₁
    rw [lo] at h₂
    rw [hw] at h₃ hp
    rcases a : t n with _ | _ <;> rcases b : u n with _ | _
    · rfl
    · simp only [a, b, Bool.false_eq_true, ite_false, ite_true] at h₁ h₂
      linarith [h₁.2, h₂.1]
    · simp only [a, b, Bool.false_eq_true, ite_false, ite_true] at h₁ h₂
      linarith [h₂.2, h₁.1]
    rfl

theorem height_injective (hx : x ∉ range M.pos) : Injective (fun t ↦ M.height t x) := by
  intro t u he
  exact funext fun _ ↦ M.agree he (fun i _ h ↦ hx ⟨_, h.symm⟩)

theorem height_mark {w : Word n} {b : Bool} :
    M.height t (M.pos (.inl ⟨n, w⟩)) = M.height (child w b) (M.pos (.inl ⟨n, w⟩)) ↔
      word t n = w ∧ t n = b := by
  let a : Mark := .inl ⟨n, w⟩
  constructor
  · intro he
    have ha (k : ℕ) (hk : k ≤ n) : t k = child w b k := by
      apply M.agree he
      intro i hi h
      exact (hi.trans_le hk).ne' (congrArg level (M.pos.injective h))
    refine ⟨?_, by simpa using ha n le_rfl⟩
    exact (show word t n = word (child w b) n from
      funext fun i ↦ ha i.val i.isLt.le).trans (child_word _ _)
  rintro ⟨hw, hb⟩
  have h : ∀ i < n+1, t i = child w b i := by
    intro i hi
    rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | hi'
    · rw [hb, child_last]
    rw [child, dite_eq_left hi', ← hw]
    rfl
  obtain ⟨hl, hd⟩ := M.initial h (M.pos a)
  have hz : M.width t (M.pos a) (n+1) = 0 := by simp [width, node, hw, a]
  have h₁ := M.bounds t (M.pos a) (n+1)
  have h₂ := M.bounds (child w b) (M.pos a) (n+1)
  rw [← hl, ← hd] at h₂
  change M.height t (M.pos a) = M.height (child w b) (M.pos a)
  linarith [h₁.1, h₁.2, h₂.1, h₂.2]

/-- Reserved pair on each of the marked vertical lines. -/
def value : Mark → Bool → ℝ
  | .inl ⟨n,w⟩, b => M.height (child w b) (M.pos (.inl ⟨n,w⟩))
  | .inr (_,false), b => if b then -1 else -2
  | .inr (_,true), b => if b then 2 else 3

theorem value_injective (m : Mark) : Injective (M.value m) := by
  rcases m with ⟨n,w⟩ | ⟨k, _ | _⟩
  · intro b c he
    simpa using (M.height_mark.mp he).2
  · intro b c
    cases b <;> cases c <;> norm_num [value]
  intro b c
  cases b <;> cases c <;> norm_num [value]

/-- The prescribed points. -/
def pins : Set (ℝ × ℝ) := {p | ∃ m b, p = (M.pos m, M.value m b)}

theorem pin (m : Mark) (b : Bool) : (M.pos m, M.value m b) ∈ M.pins :=
  ⟨m, b, rfl⟩

theorem pin_branch (t : Branch) (n : ℕ) :
    (M.pos (node t n), M.height t (M.pos (node t n))) ∈ M.pins :=
  ⟨node t n, t n, Prod.ext rfl (M.height_mark.mpr ⟨rfl, rfl⟩)⟩

theorem diagonal {C : Set (ℝ × ℝ)} (hs : InjOn Prod.fst C) :
    ∃ t : Branch, ∀ p ∈ C ∩ M.pins, p.2 ≠ M.height t p.1 := by
  have hw (n : ℕ) (w : Word n) : ∃ b : Bool,
      (M.pos (.inl ⟨n,w⟩), M.value (.inl ⟨n,w⟩) b) ∉ C := by
    by_contra! h
    exact Bool.false_ne_true (M.value_injective (.inl ⟨n,w⟩)
      (congrArg Prod.snd (hs (h false) (h true) rfl)))
  choose bit hbit using hw
  obtain ⟨t, ht⟩ := exists_branch bit
  refine ⟨t, ?_⟩
  rintro _ ⟨hp, m, b, rfl⟩ he
  have hu := M.unit t (M.pos m)
  dsimp only at he hp
  rcases m with ⟨n,w⟩ | ⟨k, _ | _⟩
  · obtain ⟨hw', hb⟩ := M.height_mark.mp he.symm
    rw [← hb, ht, hw'] at hp
    exact hbit _ _ hp
  · cases b <;> simp only [value, Bool.false_eq_true, ite_false, ite_true] at he <;>
      linarith [hu.1]
  cases b <;> simp only [value, Bool.false_eq_true, ite_false, ite_true] at he <;>
    linarith [hu.2]

end Layout

end TopologyByExample.VerticalPairs
