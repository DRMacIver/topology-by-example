/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Finset.Range
public import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A density increment for families with uniform patterns

Let `r d p` say that the set with the label `d` contains the point `p`, where the labels are the
numbers below `N` and the points the numbers below `P`. We assume that every pattern on few points
has nearly the same number of labels as in the family of all sets. A set of labels is evenly rich
outside a finite set `E` of points if it gives at least half of the expected share to every
pattern on at most `j` points outside `E`.

If a set of labels which have the same behaviour on `E` is not evenly rich, then one of the
patterns on at most `j` further points increases its density among all labels with the prescribed
behaviour. So after few steps we obtain a subset which is evenly rich outside a slightly larger
set of points, and whose density is not smaller.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.MeasuredQSet

variable {P N M j n : ℕ} {r : ℕ → ℕ → Prop} {E E' s t : Finset ℕ} {O O' : Finset ℕ}
  {σ τ : ℕ → Prop}

open Classical in
/-- The labels in `O` with the behaviour `σ` at the points of `s`. -/
noncomputable def sel (r : ℕ → ℕ → Prop) (s : Finset ℕ) (σ : ℕ → Prop) (O : Finset ℕ) :
    Finset ℕ :=
  O.filter fun d ↦ ∀ p ∈ s, r d p ↔ σ p

/-- The number of labels below `N` with a given behaviour on at most `M` points is nearly the
expected one, with the relative error `1 / 2 ^ (j + 6)`. -/
structure Uniform (P N M j : ℕ) (r : ℕ → ℕ → Prop) : Prop where
  lower : ∀ s ⊆ Finset.range P, s.card ≤ M → ∀ σ : ℕ → Prop,
    2 ^ (j + 6) * N ≤ 2 ^ (j + 6) * (2 ^ s.card * (sel r s σ (Finset.range N)).card) + N
  upper : ∀ s ⊆ Finset.range P, s.card ≤ M → ∀ σ : ℕ → Prop,
    2 ^ (j + 6) * (2 ^ s.card * (sel r s σ (Finset.range N)).card) ≤ (2 ^ (j + 6) + 1) * N

/-- Every pattern on at most `j` points outside `E` has at least half of the expected share. -/
def EvenlyRich (P : ℕ) (r : ℕ → ℕ → Prop) (j : ℕ) (E O : Finset ℕ) : Prop :=
  ∀ s ⊆ Finset.range P, Disjoint s E → s.card ≤ j → ∀ σ : ℕ → Prop,
    O.card ≤ 2 * 2 ^ s.card * (sel r s σ O).card

/-- Membership in the set of labels with a given behaviour. -/
theorem mem_sel {d : ℕ} : d ∈ sel r s σ O ↔ d ∈ O ∧ ∀ p ∈ s, r d p ↔ σ p := by
  classical simp [sel]

/-- Labels with a given behaviour. -/
theorem sel_subset : sel r s σ O ⊆ O := fun _ h ↦ (mem_sel.mp h).1

/-- The labels with a given behaviour are monotone in the set of labels. -/
theorem sel_mono (h : O ⊆ O') : sel r s σ O ⊆ sel r s σ O' := fun _ hd ↦
  mem_sel.mpr ⟨h (mem_sel.mp hd).1, (mem_sel.mp hd).2⟩

/-- Only the behaviour at the given points matters. -/
theorem sel_congr (h : ∀ p ∈ s, σ p ↔ τ p) : sel r s σ O = sel r s τ O :=
  Finset.ext fun d ↦ by
    rw [mem_sel, mem_sel]
    exact and_congr_right fun _ ↦ forall₂_congr fun p hp ↦ by rw [h p hp]

/-- Prescribing the behaviour at no points. -/
theorem sel_empty : sel r ∅ σ O = O := Finset.ext fun d ↦ by simp [mem_sel]

/-- Prescribing the behaviour in two steps. -/
theorem sel_sel : sel r t σ (sel r s σ O) = sel r (s ∪ t) σ O := Finset.ext fun d ↦ by
  simp only [mem_sel, Finset.mem_union, and_assoc]
  exact and_congr_right fun _ ↦ ⟨fun h p hp ↦ hp.elim (h.1 p) (h.2 p),
    fun h ↦ ⟨fun p hp ↦ h p (.inl hp), fun p hp ↦ h p (.inr hp)⟩⟩

/-- The behaviour at further points has nearly the expected share. -/
theorem Uniform.card_union_le (h : Uniform P N M j r) (hE : E ⊆ Finset.range P)
    (hs : s ⊆ Finset.range P) (hd : Disjoint E s) (hc : E.card + s.card ≤ M) :
    ((2 : ℝ) ^ (j + 6) - 1) * (2 ^ s.card * (sel r (E ∪ s) σ (Finset.range N)).card) ≤
      (2 ^ (j + 6) + 1) * (sel r E σ (Finset.range N)).card := by
  have hcard := Finset.card_union_of_disjoint hd
  have h1 := h.upper (E ∪ s) (Finset.union_subset hE hs) (by omega) σ
  have h2 := h.lower E hE (by omega) σ
  rw [hcard, pow_add 2 E.card] at h1
  generalize (sel r (E ∪ s) σ (Finset.range N)).card = a at *
  generalize (sel r E σ (Finset.range N)).card = b at *
  have h1' : (2 : ℝ) ^ (j + 6) * (2 ^ E.card * 2 ^ s.card * a) ≤ (2 ^ (j + 6) + 1) * N := by
    exact_mod_cast h1
  have h2' : (2 : ℝ) ^ (j + 6) * N ≤ 2 ^ (j + 6) * (2 ^ E.card * b) + N := by exact_mod_cast h2
  have he : (1 : ℝ) ≤ 2 ^ (j + 6) := one_le_pow₀ (by norm_num)
  generalize (2 : ℝ) ^ (j + 6) = e at *
  have hx : (0 : ℝ) < 2 ^ E.card := by positivity
  generalize (2 : ℝ) ^ E.card = x at *
  generalize (2 : ℝ) ^ s.card = y at *
  have key : (e * x) * ((e - 1) * (y * a)) ≤ (e * x) * ((e + 1) * b) := by
    nlinarith [mul_le_mul_of_nonneg_left h1' (by linarith : 0 ≤ e - 1),
      mul_le_mul_of_nonneg_left h2' (by linarith : 0 ≤ e + 1)]
  exact le_of_mul_le_mul_left key (by positivity)

/-- If one pattern has less than half of its share, another one has more than its share. -/
theorem exists_large_pattern (h : 2 * 2 ^ s.card * (sel r s τ O).card < O.card) :
    ∃ σ : ℕ → Prop, (1 + 1 / (2 * (2 : ℝ) ^ s.card)) * O.card ≤
      2 ^ s.card * (sel r s σ O).card := by
  classical
  by_contra hne
  push Not at hne
  let f (u : Finset ℕ) : ℕ := (sel r s (· ∈ u) O).card
  have hsum : O.card = ∑ u ∈ s.powerset, f u := by
    rw [Finset.card_eq_sum_card_fiberwise (f := fun d ↦ s.filter (r d)) (t := s.powerset)
      fun d _ ↦ Finset.mem_powerset.mpr (Finset.filter_subset _ _)]
    refine Finset.sum_congr rfl fun u hu ↦ congrArg Finset.card (Finset.ext fun d ↦ ?_)
    rw [Finset.mem_filter, mem_sel]
    refine and_congr_right fun _ ↦ ⟨fun h p hp ↦ ?_, fun h ↦ Finset.ext fun p ↦ ?_⟩
    · rw [← h, Finset.mem_filter, and_iff_right hp]
    · rw [Finset.mem_filter]
      exact ⟨fun ⟨hp, hr⟩ ↦ (h p hp).mp hr, fun hp ↦
        have hps := Finset.mem_powerset.mp hu hp
        ⟨hps, (h p hps).mpr hp⟩⟩
  let v := s.filter τ
  have hv : v ∈ s.powerset := Finset.mem_powerset.mpr (Finset.filter_subset _ _)
  have hfv : f v = (sel r s τ O).card := congrArg Finset.card <| sel_congr fun p hp ↦ by
    rw [Finset.mem_filter, and_iff_right hp]
  rw [← Finset.add_sum_erase _ _ hv, hfv] at hsum
  have ha : (1 : ℝ) ≤ 2 ^ s.card := one_le_pow₀ (by norm_num)
  have h' : 2 * (2 : ℝ) ^ s.card * (sel r s τ O).card < O.card := by exact_mod_cast h
  have hsum' : (O.card : ℝ) = (sel r s τ O).card + ∑ u ∈ s.powerset.erase v, (f u : ℝ) := by
    rw [hsum, Nat.cast_add, Nat.cast_sum]
  have hle : 2 ^ s.card * ∑ u ∈ s.powerset.erase v, (f u : ℝ) ≤
      (2 ^ s.card - 1) * ((1 + 1 / (2 * (2 : ℝ) ^ s.card)) * O.card) := by
    rw [Finset.mul_sum]
    refine (Finset.sum_le_card_nsmul _ _ _ fun u _ ↦ (hne (· ∈ u)).le).trans (le_of_eq ?_)
    rw [nsmul_eq_mul, Finset.card_erase_of_mem hv, Finset.card_powerset,
      Nat.cast_sub Nat.one_le_two_pow]
    push_cast
    rfl
  generalize (sel r s τ O).card = x at *
  generalize ∑ u ∈ s.powerset.erase v, (f u : ℝ) = y at *
  generalize (2 : ℝ) ^ s.card = a at *
  have hO : (0 : ℝ) < O.card := lt_of_le_of_lt (by positivity) h'
  generalize (O.card : ℝ) = o at *
  have hapos : 0 < a := by linarith
  have he : (a - 1) * ((1 + 1 / (2 * a)) * o) * (2 * a) = (a - 1) * (2 * a + 1) * o := by
    field_simp
  have h3 := mul_le_mul_of_nonneg_right hle (by linarith : 0 ≤ 2 * a)
  rw [he] at h3
  have h4 := mul_lt_mul_of_pos_left h' hapos
  rw [hsum'] at h3 h4 hO
  nlinarith

/-- One step of the density increment. -/
private theorem Uniform.exists_gain (h : Uniform P N M j r) (hE : E ⊆ Finset.range P)
    (hO : O ⊆ sel r E σ (Finset.range N)) (hc : E.card + j ≤ M) (hr : ¬EvenlyRich P r j E O) :
    ∃ E' ⊆ Finset.range P, ∃ σ' : ℕ → Prop, E ⊆ E' ∧ (∀ p ∈ E, σ' p ↔ σ p) ∧
      E'.card ≤ E.card + j ∧ 0 < (sel r E' σ' O).card ∧
      (1 + 1 / 2 ^ (j + 3)) * ((sel r E' σ' (Finset.range N)).card * O.card : ℝ) ≤
        (sel r E σ (Finset.range N)).card * (sel r E' σ' O).card := by
  classical
  unfold EvenlyRich at hr
  push Not at hr
  obtain ⟨s, hs, hsE, hsj, τ, hτ⟩ := hr
  obtain ⟨ρ, hρ⟩ := exists_large_pattern hτ
  let σ' (p : ℕ) : Prop := if p ∈ s then ρ p else σ p
  have h1 : ∀ p ∈ E, σ' p ↔ σ p := fun p hp ↦ by
    simp only [σ', ite_eq_right (Finset.disjoint_right.mp hsE hp)]
  have h2 : ∀ p ∈ s, σ' p ↔ ρ p := fun p hp ↦ by simp only [σ', ite_eq_left hp]
  have hOσ : sel r E σ' O = O := Finset.Subset.antisymm sel_subset fun d hd ↦
    mem_sel.mpr ⟨hd, fun p hp ↦ ((mem_sel.mp (hO hd)).2 p hp).trans (h1 p hp).symm⟩
  have hsel : sel r (E ∪ s) σ' O = sel r s ρ O := by rw [← sel_sel, hOσ, sel_congr h2]
  have hcard := Finset.card_union_le E s
  refine ⟨E ∪ s, Finset.union_subset hE hs, σ', Finset.subset_union_left, h1, by omega, ?_, ?_⟩
  · rw [hsel]
    by_contra h0
    rw [Nat.eq_zero_of_not_pos h0, Nat.cast_zero, mul_zero] at hρ
    have : (0 : ℝ) < O.card := by exact_mod_cast (Nat.zero_le _).trans_lt hτ
    exact absurd hρ (not_le.mpr (by positivity))
  have hup := h.card_union_le (σ := σ') hE hs hsE.symm (by omega)
  rw [sel_congr h1] at hup
  rw [hsel]
  have ha : (1 : ℝ) ≤ 2 ^ s.card := one_le_pow₀ (by norm_num)
  have hab : (2 : ℝ) ^ s.card ≤ 2 ^ j := pow_le_pow_right₀ (by norm_num) hsj
  have he : (2 : ℝ) ^ (j + 6) = 64 * 2 ^ j := by rw [pow_add]; ring
  have hd : (2 : ℝ) ^ (j + 3) = 8 * 2 ^ j := by rw [pow_add]; ring
  rw [he] at hup
  rw [hd]
  have hx : (0 : ℝ) ≤ (sel r (E ∪ s) σ' (Finset.range N)).card := by positivity
  have hy : (0 : ℝ) ≤ (sel r E σ (Finset.range N)).card := by positivity
  have hu : (0 : ℝ) ≤ O.card := by positivity
  have hv : (0 : ℝ) ≤ (sel r s ρ O).card := by positivity
  generalize ((sel r (E ∪ s) σ' (Finset.range N)).card : ℝ) = x at *
  generalize ((sel r E σ (Finset.range N)).card : ℝ) = y at *
  generalize (O.card : ℝ) = u at *
  generalize ((sel r s ρ O).card : ℝ) = v at *
  generalize (2 : ℝ) ^ s.card = a at *
  generalize (2 : ℝ) ^ j = b at *
  have hb : 1 ≤ b := ha.trans hab
  have hρ' : (1 + 1 / (2 * b)) * u ≤ a * v := by
    refine le_trans (mul_le_mul_of_nonneg_right ?_ hu) hρ
    have : 1 / (2 * b) ≤ 1 / (2 * a) :=
      one_div_le_one_div_of_le (by linarith) (by linarith)
    linarith
  have hconst : (1 + 1 / (8 * b)) * (64 * b + 1) ≤ (64 * b - 1) * (1 + 1 / (2 * b)) := by
    have hb0 : b ≠ 0 := by linarith
    have : (64 * b - 1) * (1 + 1 / (2 * b)) - (1 + 1 / (8 * b)) * (64 * b + 1) =
        (22 * b - 5 / 8) / b := by
      field_simp
      ring
    have : 0 ≤ (22 * b - 5 / 8) / b := div_nonneg (by linarith) (by linarith)
    linarith
  have hpos : 0 < (64 * b - 1) * a := mul_pos (by linarith) (by linarith)
  have hq : 0 ≤ 1 + 1 / (8 * b) := by positivity
  refine le_of_mul_le_mul_left ?_ hpos
  calc (64 * b - 1) * a * ((1 + 1 / (8 * b)) * (x * u))
      = ((64 * b - 1) * (a * x)) * ((1 + 1 / (8 * b)) * u) := by ring
    _ ≤ ((64 * b + 1) * y) * ((1 + 1 / (8 * b)) * u) :=
        mul_le_mul_of_nonneg_right hup (mul_nonneg hq hu)
    _ = ((1 + 1 / (8 * b)) * (64 * b + 1)) * (y * u) := by ring
    _ ≤ ((64 * b - 1) * (1 + 1 / (2 * b))) * (y * u) :=
        mul_le_mul_of_nonneg_right hconst (mul_nonneg hy hu)
    _ = ((64 * b - 1) * y) * ((1 + 1 / (2 * b)) * u) := by ring
    _ ≤ ((64 * b - 1) * y) * (a * v) :=
        mul_le_mul_of_nonneg_left hρ' (mul_nonneg (by linarith) hy)
    _ = (64 * b - 1) * a * (y * v) := by ring

/-- **The density increment.** Let `O` be a set of labels with the behaviour `σ` on `E` whose
density among all these labels is more than `(1 + 1 / 2 ^ (j + 3)) ^ (-(n + 1))`. If we prescribe
the behaviour at `j * n` suitable further points, then we obtain a nonempty evenly rich set whose
density is not smaller. -/
theorem Uniform.exists_evenlyRich (h : Uniform P N M j r) (n : ℕ) :
    ∀ (E O : Finset ℕ) (σ : ℕ → Prop), E ⊆ Finset.range P → O ⊆ sel r E σ (Finset.range N) →
      E.card + j * (n + 1) ≤ M →
      ((sel r E σ (Finset.range N)).card : ℝ) < (1 + 1 / 2 ^ (j + 3)) ^ (n + 1) * O.card →
      ∃ E' ⊆ Finset.range P, ∃ σ' : ℕ → Prop, E ⊆ E' ∧ (∀ p ∈ E, σ' p ↔ σ p) ∧
        E'.card ≤ E.card + j * n ∧ (sel r E' σ' O).Nonempty ∧
        EvenlyRich P r j E' (sel r E' σ' O) ∧
        (sel r E' σ' (Finset.range N)).card * O.card ≤
          (sel r E σ (Finset.range N)).card * (sel r E' σ' O).card := by
  have hδ : (0 : ℝ) < 1 + 1 / 2 ^ (j + 3) := by positivity
  have hne {k a : ℕ} {O : Finset ℕ} (h : (a : ℝ) < (1 + 1 / 2 ^ (j + 3)) ^ k * O.card) :
      O.Nonempty := by
    refine Finset.ne_empty_iff_nonempty.mp ?_
    rintro rfl
    rw [Finset.card_empty, Nat.cast_zero, mul_zero] at h
    exact absurd h (not_lt.mpr (Nat.cast_nonneg a))
  induction n with
  | zero =>
    intro E O σ hE hO hc hD
    have hsO : sel r E σ O = O :=
      Finset.Subset.antisymm sel_subset fun d hd ↦ mem_sel.mpr ⟨hd, (mem_sel.mp (hO hd)).2⟩
    refine ⟨E, hE, σ, subset_rfl, fun _ _ ↦ Iff.rfl, by omega, hsO.symm ▸ hne hD, ?_,
      by rw [hsO]⟩
    rw [hsO]
    by_contra hr
    obtain ⟨E', hE', σ', hEE', hσ', -, hpos, hg⟩ := h.exists_gain hE hO (by simpa using hc) hr
    have hle : ((sel r E' σ' O).card : ℝ) ≤ (sel r E' σ' (Finset.range N)).card := by
      exact_mod_cast Finset.card_le_card (sel_mono (hO.trans sel_subset))
    have hpos : (0 : ℝ) < (sel r E' σ' O).card := by exact_mod_cast hpos
    rw [zero_add, pow_one] at hD
    have h1 := mul_lt_mul_of_pos_right hD hpos
    have h2 := mul_le_mul_of_nonneg_left hle
      (mul_nonneg hδ.le (Nat.cast_nonneg (α := ℝ) O.card))
    linarith
  | succ n ih =>
    intro E O σ hE hO hc hD
    have hsO : sel r E σ O = O :=
      Finset.Subset.antisymm sel_subset fun d hd ↦ mem_sel.mpr ⟨hd, (mem_sel.mp (hO hd)).2⟩
    by_cases hr : EvenlyRich P r j E O
    · exact ⟨E, hE, σ, subset_rfl, fun _ _ ↦ Iff.rfl, by omega, hsO.symm ▸ hne hD,
        hsO.symm ▸ hr, by rw [hsO]⟩
    have hmul : j * (n + 1 + 1) = j * (n + 1) + j := by ring
    have hmul' : j * (n + 1) = j * n + j := by ring
    obtain ⟨E₁, hE₁, σ₁, hEE₁, hσ₁, hc₁, hpos, hg⟩ := h.exists_gain hE hO (by omega) hr
    have hOpos : (0 : ℝ) < O.card := by
      exact_mod_cast hpos.trans_le (Finset.card_le_card sel_subset)
    have hpos' : (0 : ℝ) < (sel r E₁ σ₁ O).card := by exact_mod_cast hpos
    obtain ⟨E', hE', σ', hEE', hσ', hc', hn', hr', hd'⟩ := ih E₁ (sel r E₁ σ₁ O) σ₁ hE₁
      (sel_mono (hO.trans sel_subset)) (by omega) (by
        have h1 := mul_lt_mul_of_pos_right hD hpos'
        rw [pow_succ _ (n + 1)] at h1
        refine lt_of_mul_lt_mul_left ?_ (mul_pos hδ hOpos).le
        linarith)
    have hs : sel r E' σ' (sel r E₁ σ₁ O) = sel r E' σ' O := by
      rw [← sel_congr hσ', sel_sel, Finset.union_eq_right.mpr hEE']
    rw [hs] at hn' hr' hd'
    refine ⟨E', hE', σ', hEE₁.trans hEE', fun p hp ↦ (hσ' p (hEE₁ hp)).trans (hσ₁ p hp),
      by omega, hn', hr', ?_⟩
    have h1 : ((sel r E₁ σ₁ (Finset.range N)).card * O.card : ℝ) ≤
        (sel r E σ (Finset.range N)).card * (sel r E₁ σ₁ O).card :=
      le_trans (le_mul_of_one_le_left (by positivity) (by simp)) hg
    have h1' : (sel r E₁ σ₁ (Finset.range N)).card * O.card ≤
        (sel r E σ (Finset.range N)).card * (sel r E₁ σ₁ O).card := by exact_mod_cast h1
    refine Nat.le_of_mul_le_mul_right ?_ hpos
    nlinarith [Nat.mul_le_mul_right O.card hd',
      Nat.mul_le_mul_right (sel r E' σ' O).card h1']

end TopologyByExample.Forcing.MeasuredQSet
