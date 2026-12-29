/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Arith
import Mathlib.Tactic.Positivity
import TopologyByExample.Forcing.StringMeasure.Weight

/-!
# Codes of nearly fair masses

We represent a nearly fair mass `m` which is not zero by a set of natural numbers: the set of the
codes of the fractions below the values of `m` and below the sums of the differences `gap m` over
the levels above each node. The sets which represent such masses are described by laws which
quantify over natural numbers only. The empty set represents the uniform mass.

* `Has`, `Laws`: the laws. `val`: the numbers described by a set.
* `massOf`: the mass represented by a set, `massOf_nearlyFair`, `massOf_pos`.
* `code`: the set representing a mass, `laws_code`, `massOf_code`.
* `code_mem`, `ArR.massOf`: both constructions are arithmetical.
* `Positive`, `mem_supp_massOf`: the support of the mass.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver.
-/

public section

open Encodable Filter Topology

namespace TopologyByExample.MeasuredTrees

open Forcing.PartitionTight

/-- The set `G` contains the code of the fraction `q` at the place `x`. -/
@[expose] def Has (G : Set ℕ) (x : List Bool × ℕ) (q : ℕ × ℕ) : Prop := encode (x, q) ∈ G

/-- The sum of the values at `x` and `y` is at most the value at `z`. -/
@[expose] def SumLe (G : Set ℕ) (x y z : List Bool × ℕ) : Prop :=
  ∀ u v w b : ℕ, Has G x (u, b) → Has G y (v, b) → ¬ Has G z (w, b) → u + v ≤ w

/-- The value at `z` is at most the sum of the values at `x` and `y`. -/
@[expose] def LeSum (G : Set ℕ) (z x y : List Bool × ℕ) : Prop :=
  ∀ u v w b : ℕ, Has G z (w, b) → ¬ Has G x (u, b) → ¬ Has G y (v, b) → w ≤ u + v

/-- The set describes a nearly fair mass by its values at the places `(s, 0)`. The value at
`(s, k + 1)` is a bound for the sum of the differences over the level `k` above `s`. -/
structure Laws (G : Set ℕ) : Prop where
  mono : ∀ x : List Bool × ℕ, ∀ p q : ℕ × ℕ, q.1 * (p.2 + 1) ≤ p.1 * (q.2 + 1) → Has G x p →
    Has G x q
  zero : ∀ x : List Bool × ℕ, ∀ b : ℕ, Has G x (0, b)
  bounded : ∀ x : List Bool × ℕ, ∃ a : ℕ, ¬ Has G x (a, 0)
  add_le : ∀ s : List Bool, SumLe G (s ++ [false], 0) (s ++ [true], 0) (s, 0)
  le_add : ∀ s : List Bool, LeSum G (s, 0) (s ++ [false], 0) (s ++ [true], 0)
  gap_true : ∀ s : List Bool, LeSum G (s ++ [true], 0) (s ++ [false], 0) (s, 1)
  gap_false : ∀ s : List Bool, LeSum G (s ++ [false], 0) (s ++ [true], 0) (s, 1)
  sum_le : ∀ s : List Bool, ∀ k : ℕ, SumLe G (s ++ [false], k + 1) (s ++ [true], k + 1) (s, k + 2)
  lim : ∀ j : ℕ, ∃ K : ℕ, ∀ k : ℕ, K ≤ k → ¬ Has G ([], k + 1) (1, j)
  pos : ∃ b : ℕ, Has G ([], 0) (1, b)

/-- The number described by a set at a place. -/
@[expose] noncomputable def val (G : Set ℕ) (x : List Bool × ℕ) : ℝ :=
  sSup {r | ∃ q, Has G x q ∧ r = rat q}

/-- The mass whose value at a sequence depends only on the length. -/
@[expose] noncomputable def uniform (s : List Bool) : ℝ := 2⁻¹ ^ s.length

theorem uniform_nearlyFair : NearlyFair uniform := by
  have h (s : List Bool) (b : Bool) : uniform (s ++ [b]) = 2⁻¹ * uniform s := by
    simp [uniform, pow_succ, mul_comm]
  refine ⟨⟨fun s ↦ by unfold uniform; positivity, fun s ↦ ?_⟩, ?_⟩
  · rw [h, h]
    ring
  · have h1 (k : ℕ) : sumAt (gap uniform) [] k = 0 := by
      refine (sumAt_congr (g := fun _ ↦ 0 * 0) fun t _ _ ↦ ?_).trans
        (sumAt_mul.trans (zero_mul _))
      rw [gap, h, h, sub_self, abs_zero, zero_mul]
    exact tendsto_const_nhds.congr fun k ↦ (h1 k).symm

theorem uniform_pos (s : List Bool) : 0 < uniform s := by unfold uniform; positivity

open scoped Classical in
/-- The mass represented by a set. -/
@[expose] noncomputable def massOf (G : Set ℕ) (s : List Bool) : ℝ :=
  if G = ∅ then uniform s else val G (s, 0)

variable {G : Set ℕ} {m : List Bool → ℝ} {x y z : List Bool × ℕ} {p q : ℕ × ℕ} {s : List Bool}
  {𝒩 : Set (Set ℕ)}

/-! ### From sets to masses -/

namespace Laws

variable (h : Laws G)

include h

private theorem bdd (x : List Bool × ℕ) : BddAbove {r | ∃ q, Has G x q ∧ r = rat q} := by
  obtain ⟨a, ha⟩ := h.bounded x
  refine ⟨rat (a, 0), ?_⟩
  rintro _ ⟨q, hq, rfl⟩
  by_contra! hlt
  exact ha (h.mono x q (a, 0) (rat_le_rat.mp hlt.le) hq)

theorem le_val (hq : Has G x q) : rat q ≤ val G x := le_csSup (h.bdd x) ⟨q, hq, rfl⟩

theorem val_nonneg (x : List Bool × ℕ) : 0 ≤ val G x :=
  (rat_nonneg _).trans (h.le_val (h.zero x 0))

theorem has_of_lt (hq : rat q < val G x) : Has G x q := by
  have h0 : {r | ∃ q, Has G x q ∧ r = rat q}.Nonempty := ⟨_, _, h.zero x 0, rfl⟩
  obtain ⟨_, ⟨p, hp, rfl⟩, hlt⟩ := exists_lt_of_lt_csSup h0 hq
  exact h.mono x p q (rat_le_rat.mp hlt.le) hp

theorem val_le (hq : ¬ Has G x q) : val G x ≤ rat q := not_lt.mp fun h1 ↦ hq (h.has_of_lt h1)

/-- The fraction just above the value. -/
private theorem not_has_floor (x : List Bool × ℕ) (b : ℕ) :
    ¬ Has G x (⌊val G x * (b + 1)⌋₊ + 1, b) := fun h1 ↦ by
  have h2 := h.le_val h1
  have hb : (0 : ℝ) < b + 1 := by positivity
  rw [rat, div_le_iff₀ hb] at h2
  push_cast at h2
  exact (Nat.lt_floor_add_one (val G x * (b + 1))).not_ge h2

/-- A fraction just below the value. -/
private theorem has_floor (x : List Bool × ℕ) (b : ℕ) : Has G x (⌊val G x * (b + 1)⌋₊ - 1, b) := by
  have hb : (0 : ℝ) < b + 1 := by positivity
  rcases Nat.eq_zero_or_pos ⌊val G x * (b + 1)⌋₊ with h0 | h0
  · rw [h0]
    exact h.zero x b
  · refine h.has_of_lt ?_
    rw [rat, div_lt_iff₀ hb]
    have h1 := Nat.floor_le (mul_nonneg (h.val_nonneg x) hb.le)
    push_cast [Nat.cast_sub h0]
    linarith

omit h in
private theorem exists_den {d : ℝ} (hd : 0 < d) : ∃ b : ℕ, 5 < d * (b + 1) := by
  obtain ⟨b, hb⟩ := exists_nat_gt (5 / d)
  refine ⟨b, ?_⟩
  rw [div_lt_iff₀ hd] at hb
  nlinarith

theorem val_le_add (hz : LeSum G z x y) : val G z ≤ val G x + val G y := by
  by_contra! hlt
  obtain ⟨b, hb⟩ := exists_den (sub_pos.mpr hlt)
  have hb0 : (0 : ℝ) < b + 1 := by positivity
  have h1 := Nat.floor_le (mul_nonneg (h.val_nonneg x) hb0.le)
  have h2 := Nat.floor_le (mul_nonneg (h.val_nonneg y) hb0.le)
  have h3 := hz _ _ (⌊val G x * (b + 1)⌋₊ + 1 + (⌊val G y * (b + 1)⌋₊ + 1) + 1) b
    (h.has_of_lt (by
      rw [rat, div_lt_iff₀ hb0]
      push_cast
      linarith)) (h.not_has_floor x b) (h.not_has_floor y b)
  omega

theorem add_le_val (hz : SumLe G x y z) : val G x + val G y ≤ val G z := by
  by_contra! hlt
  obtain ⟨b, hb⟩ := exists_den (sub_pos.mpr hlt)
  have h1 := Nat.lt_floor_add_one (val G x * (b + 1))
  have h2 := Nat.lt_floor_add_one (val G y * (b + 1))
  have h3 := Nat.floor_le (mul_nonneg (h.val_nonneg z) (by positivity : (0 : ℝ) ≤ b + 1))
  have h4 := hz _ _ _ b (h.has_floor x b) (h.has_floor y b) (h.not_has_floor z b)
  have h5 : ⌊val G x * (b + 1)⌋₊ + ⌊val G y * (b + 1)⌋₊ ≤ ⌊val G z * (b + 1)⌋₊ + 3 := by omega
  have h6 : (⌊val G x * (b + 1)⌋₊ : ℝ) + ⌊val G y * (b + 1)⌋₊ ≤ ⌊val G z * (b + 1)⌋₊ + 3 := by
    exact_mod_cast h5
  linarith

theorem ne_empty : G ≠ ∅ := fun h0 ↦ by
  have h1 := h.zero ([], 0) 0
  rw [h0] at h1
  exact h1

theorem massOf_eq : massOf G = fun s ↦ val G (s, 0) := funext fun _ ↦ ite_eq_right h.ne_empty

/-- The extra coordinates of the code bound all level sums of gaps. -/
theorem sum_gap_le_val (s : List Bool) (k : ℕ) :
    sumAt (gap (massOf G)) s k ≤ val G (s, k + 1) := by
  rw [h.massOf_eq]
  induction k generalizing s with
  | zero =>
    have h1 := h.val_le_add (h.gap_true s)
    have h2 := h.val_le_add (h.gap_false s)
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  | succ k ih => exact (add_le_add (ih _) (ih _)).trans (h.add_le_val (h.sum_le s k))

theorem nearlyFair : NearlyFair (massOf G) := by
  have hg := h.sum_gap_le_val
  rw [h.massOf_eq] at hg ⊢
  refine ⟨⟨fun s ↦ h.val_nonneg _, fun s ↦ le_antisymm (h.add_le_val (h.add_le s))
    (h.val_le_add (h.le_add s))⟩, Metric.tendsto_atTop.mpr fun e he ↦ ?_⟩
  obtain ⟨j, hj⟩ := exists_nat_one_div_lt he
  obtain ⟨K, hK⟩ := h.lim j
  refine ⟨K, fun k hk ↦ ?_⟩
  rw [Real.dist_0_eq_abs, abs_of_nonneg (sumAt_nonneg fun _ ↦ gap_nonneg)]
  refine ((hg [] k).trans (h.val_le (hK k hk))).trans_lt ?_
  simpa [rat] using hj

end Laws

/-- The set `G` contains a positive fraction at `s`. -/
@[expose] def Positive (G : Set ℕ) (s : List Bool) : Prop := ∃ b : ℕ, Has G (s, 0) (1, b)

theorem Laws.positive_iff (h : Laws G) : Positive G s ↔ 0 < val G (s, 0) := by
  constructor
  · rintro ⟨b, hb⟩
    refine lt_of_lt_of_le ?_ (h.le_val hb)
    rw [rat]
    positivity
  · intro h0
    obtain ⟨b, hb⟩ := exists_nat_one_div_lt h0
    exact ⟨b, h.has_of_lt (by simpa [rat] using hb)⟩

/-- The set represents a mass: it is empty or satisfies the laws. -/
@[expose] def IsCode (G : Set ℕ) : Prop := G = ∅ ∨ Laws G

theorem massOf_empty : massOf ∅ = uniform := funext fun _ ↦ ite_eq_left rfl

theorem massOf_nearlyFair (h : IsCode G) : NearlyFair (massOf G) := by
  rcases h with rfl | h
  exacts [massOf_empty ▸ uniform_nearlyFair, h.nearlyFair]

/-- **The support of the mass represented by a set.** -/
theorem mem_supp_massOf (h : IsCode G) : s ∈ supp (massOf G) ↔ G = ∅ ∨ Positive G s := by
  change 0 < massOf G s ↔ _
  rcases h with rfl | h
  · exact iff_of_true (massOf_empty ▸ uniform_pos s) (.inl rfl)
  · rw [or_iff_right h.ne_empty, h.positive_iff, h.massOf_eq]

theorem massOf_pos (h : IsCode G) : 0 < massOf G [] := by
  have h1 : [] ∈ supp (massOf G) := (mem_supp_massOf h).mpr (h.imp id fun h ↦ h.pos)
  exact h1

/-! ### From masses to sets -/

/-- The values of a mass and the sums of the differences. -/
@[expose] noncomputable def aux (m : List Bool → ℝ) (x : List Bool × ℕ) : ℝ :=
  if x.2 = 0 then m x.1 else sumAt (gap m) x.1 (x.2 - 1)

/-- The set of the codes of the fractions below the values of a mass and below the sums of the
differences. -/
@[expose] def code (m : List Bool → ℝ) : Set ℕ := {n | ∃ p, decode n = some p ∧ LeR (aux m) p}

theorem has_code : Has (code m) x q ↔ rat q ≤ aux m x := by
  constructor
  · rintro ⟨p, h1, h2⟩
    rw [encodek] at h1
    obtain rfl := Option.some.inj h1
    exact h2
  · exact fun h ↦ ⟨(x, q), encodek _, h⟩

private theorem not_has_code : ¬ Has (code m) x q ↔ aux m x < rat q :=
  (not_congr has_code).trans not_le

private theorem sumLe_code (h : aux m x + aux m y ≤ aux m z) : SumLe (code m) x y z := by
  intro u v w b hu hv hw
  rw [has_code] at hu hv
  rw [not_has_code] at hw
  have h1 := ((add_le_add hu hv).trans h).trans_lt hw
  rw [rat, rat, rat, ← add_div, div_lt_div_iff_of_pos_right (by positivity)] at h1
  exact_mod_cast h1.le

private theorem leSum_code (h : aux m z ≤ aux m x + aux m y) : LeSum (code m) z x y := by
  intro u v w b hw hu hv
  rw [has_code] at hw
  rw [not_has_code] at hu hv
  have h1 := (hw.trans h).trans_lt (add_lt_add hu hv)
  rw [rat, rat, rat, ← add_div, div_lt_div_iff_of_pos_right (by positivity)] at h1
  exact_mod_cast h1.le

theorem laws_code (hm : NearlyFair m) (h0 : 0 < m []) : Laws (code m) := by
  have ha (x : List Bool × ℕ) : 0 ≤ aux m x := by
    unfold aux
    split_ifs
    exacts [hm.nonneg _, sumAt_nonneg fun _ ↦ gap_nonneg]
  have hz (s : List Bool) : aux m (s, 0) = m s := ite_eq_left rfl
  have hs (s : List Bool) (k : ℕ) : aux m (s, k + 1) = sumAt (gap m) s k :=
    ite_eq_right (Nat.succ_ne_zero k)
  have hg (s : List Bool) : aux m (s, 1) = |m (s ++ [true]) - m (s ++ [false])| := hs s 0
  refine ⟨fun x p q h hp ↦ ?_, fun x b ↦ ?_, fun x ↦ ?_, fun s ↦ sumLe_code ?_,
    fun s ↦ leSum_code ?_, fun s ↦ leSum_code ?_, fun s ↦ leSum_code ?_,
    fun s k ↦ sumLe_code ?_, fun j ↦ ?_, ?_⟩
  · exact has_code.mpr ((rat_le_rat.mpr h).trans (has_code.mp hp))
  · exact has_code.mpr (by simpa [rat] using ha x)
  · obtain ⟨a, h⟩ := exists_nat_gt (aux m x)
    exact ⟨a, not_has_code.mpr (by simpa [rat] using h)⟩
  · rw [hz, hz, hz, hm.add]
  · rw [hz, hz, hz, hm.add]
  · rw [hz, hz, hg]
    linarith [le_abs_self (m (s ++ [true]) - m (s ++ [false]))]
  · rw [hz, hz, hg]
    linarith [neg_abs_le (m (s ++ [true]) - m (s ++ [false]))]
  · rw [hs, hs, hs]
    rfl
  · obtain ⟨K, hK⟩ := eventually_atTop.mp (hm.tendsto.eventually_lt_const
      (show (0 : ℝ) < rat (1, j) by rw [rat]; positivity))
    exact ⟨K, fun k hk ↦ not_has_code.mpr (hs [] k ▸ hK k hk)⟩
  · obtain ⟨b, hb⟩ := exists_nat_one_div_lt h0
    exact ⟨b, has_code.mpr (by simpa [rat, hz] using hb.le)⟩

theorem isCode_code (hm : NearlyFair m) (h0 : 0 < m []) : IsCode (code m) := .inr (laws_code hm h0)

/-- The numbers described by the set representing a mass. -/
theorem val_code (hm : NearlyFair m) (h0 : 0 < m []) : val (code m) x = aux m x := by
  have h := laws_code hm h0
  have ha : 0 ≤ aux m x := by
    unfold aux
    split_ifs
    exacts [hm.nonneg _, sumAt_nonneg fun _ ↦ gap_nonneg]
  refine le_antisymm (not_lt.mp fun hlt ↦ ?_) (not_lt.mp fun hlt ↦ ?_)
  · obtain ⟨q, h2, h3⟩ := exists_rat ha hlt
    exact h2.not_ge (has_code.mp (h.has_of_lt h3))
  · obtain ⟨q, h2, h3⟩ := exists_rat (h.val_nonneg x) hlt
    exact h2.not_ge (h.le_val (has_code.mpr h3.le))

/-- **Each nearly fair mass which is not zero is represented by a set.** -/
theorem massOf_code (hm : NearlyFair m) (h0 : 0 < m []) : massOf (code m) = m := by
  rw [(laws_code hm h0).massOf_eq]
  exact funext fun s ↦ (val_code hm h0).trans (ite_eq_left rfl)

/-! ### Arithmetical masses -/

section Arith

variable (h𝒩 : ArithClosed 𝒩)

include h𝒩

theorem ArR.gap (hm : ArR 𝒩 m) : ArR 𝒩 (gap m) :=
  .absSub h𝒩 (hm.comp h𝒩 (f := fun s ↦ s ++ [true]) (by arith h𝒩))
    (hm.comp h𝒩 (f := fun s ↦ s ++ [false]) (by arith h𝒩))

/-- The set representing an arithmetical mass belongs to the family. -/
theorem code_mem (hm : ArR 𝒩 m) : code m ∈ 𝒩 := by
  classical
  have h1 : ArR 𝒩 fun p : Unit × List Bool × ℕ ↦ MeasuredTrees.sumAt (MeasuredTrees.gap m) p.2.1
      p.2.2 := .sumAt h𝒩 (f := fun _ ↦ MeasuredTrees.gap m) ((ArR.gap h𝒩 hm).comp h𝒩 .snd)
  have h2 : ArR 𝒩 (aux m) := (ArR.ite h𝒩 (R := fun x : List Bool × ℕ ↦ x.2 = 0) (by arith h𝒩)
    (hm.comp h𝒩 .fst) (h1.comp h𝒩 (f := fun x : List Bool × ℕ ↦ ((), x.1, x.2 - 1))
      (by arith h𝒩))).congr fun x ↦ by simp only [aux]
  exact h2.ar

theorem ArR.uniform : ArR 𝒩 uniform := by
  refine ⟨fun s ↦ (uniform_pos s).le, Ar.of_iff (R := fun p : List Bool × ℕ × ℕ ↦
    p.2.1 * 2 ^ p.1.length ≤ p.2.2 + 1)
      (by arith h𝒩 [Primrec.nat_mul, Forcing.RandomGuess.primrec_two_pow]) fun p ↦ ?_⟩
  rw [LeR, MeasuredTrees.rat, MeasuredTrees.uniform, inv_pow, div_le_iff₀ (by positivity),
    inv_mul_eq_div, le_div_iff₀ (by positivity)]
  exact_mod_cast Iff.rfl

/-- Rational lower cuts, including the zero code for the uniform mass. -/
@[expose] def cut (G : Set ℕ) (s : List Bool) (q : ℕ × ℕ) : Prop :=
  ((∀ j, j ∉ G) ∧ q.1 * 2 ^ s.length ≤ q.2 + 1) ∨
    (∃ j, j ∈ G) ∧ ∀ r : ℕ × ℕ,
      r.1 * (q.2 + 1) < q.1 * (r.2 + 1) → Has G (s, 0) r

omit h𝒩 in
theorem cut_iff {G : Set ℕ} (h : IsCode G) (s : List Bool) (q : ℕ × ℕ) :
    cut G s q ↔ rat q ≤ massOf G s := by
  rcases h with rfl | h
  · simp only [cut, Set.notMem_empty, not_false_eq_true, forall_const, true_and, exists_false,
      false_and, or_false, massOf_empty]
    rw [rat, uniform, inv_pow, div_le_iff₀ (by positivity), inv_mul_eq_div, le_div_iff₀
      (by positivity)]
    exact_mod_cast Iff.rfl
  obtain ⟨a, ha⟩ := Set.ne_empty_iff_nonempty.mp h.ne_empty
  simp only [cut, show (∀ j, j ∉ G) ↔ False from iff_false_intro (fun h ↦ h _ ha),
    show (∃ j, j ∈ G) ↔ True from iff_true_intro ⟨a, ha⟩, false_and, false_or, true_and,
    h.massOf_eq]
  constructor
  · intro h1
    by_contra h2
    obtain ⟨q, h3, h4⟩ := exists_rat (h.val_nonneg (s, 0)) (not_le.mp h2)
    exact h3.not_ge (h.le_val (h1 q (not_le.mp fun h5 ↦ h4.not_ge (rat_le_rat.mpr h5))))
  exact fun h1 q hq ↦ h.has_of_lt (lt_of_lt_of_le
    (not_le.mp fun h2 ↦ hq.not_ge (rat_le_rat.mp h2)) h1)

/-- The masses of an arithmetically given sequence of codes. -/
theorem ArR.sequence {C : ℕ → Set ℕ} (hC : Ar 𝒩 fun p : ℕ × ℕ ↦ p.2 ∈ C p.1)
    (hc : ∀ i, IsCode (C i)) : ArR 𝒩 fun p : ℕ × List Bool ↦ massOf (C p.1) p.2 := by
  obtain ⟨R, hR, e⟩ : ∃ R, Ar 𝒩 R ∧ ∀ i j, j ∈ C i ↔ R (i, j) :=
    ⟨_, hC, fun _ _ ↦ Iff.rfl⟩
  refine ⟨fun p ↦ (massOf_nearlyFair (hc p.1)).nonneg _, Ar.of_iff
    (R := fun p : (ℕ × List Bool) × ℕ × ℕ ↦ cut (C p.1.1) p.1.2 p.2)
      ?_ fun p ↦ cut_iff (hc p.1.1) _ _⟩
  simp only [cut, Has, e]
  arith h𝒩 [hR, Primrec.nat_mul, Forcing.RandomGuess.primrec_two_pow]

/-- **The mass represented by a member of the family is arithmetical.** -/
theorem ArR.massOf (hG : G ∈ 𝒩) (h : IsCode G) : ArR 𝒩 (massOf G) := by
  have h1 : Ar 𝒩 fun n : ℕ ↦ n ∈ G := by simpa [Ar] using hG
  exact (ArR.sequence h𝒩 (C := fun _ ↦ G) (h1.comp h𝒩 .snd) fun _ ↦ h).comp h𝒩
    (f := fun s ↦ (0, s)) (by arith h𝒩)

end Arith

end TopologyByExample.MeasuredTrees
