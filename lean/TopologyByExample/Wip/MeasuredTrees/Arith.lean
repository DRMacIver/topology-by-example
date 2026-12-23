/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Arithmetic
public import TopologyByExample.Forcing.MeasuredTrees.Section
import Mathlib.Algebra.Order.Floor.Semiring

/-!
# Arithmetical functions with real values

Let `𝒩` be a family of sets of natural numbers closed under arithmetical definitions. A function
from a countable type to the nonnegative real numbers is arithmetical if the relation `q ≤ g a`
between fractions `q` and elements `a` is arithmetical. We show that sums, products, quotients,
infima and the sums over the levels of the binary tree of such functions are arithmetical. So the
operations on masses which are used in a fusion do not lead out of a model.

* `rat`: the fraction given by two natural numbers.
* `ArR`: arithmetical functions with real values.
* `ArR.le`, `ArR.lt`: comparison. `ArR.add`, `ArR.mul`, `ArR.div`, `ArR.absSub`, `ArR.iInf`,
  `ArR.ite`, `ArR.sumAt`: closure properties.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Encodable

namespace TopologyByExample.MeasuredTrees

open Forcing.PartitionTight

/-- The fraction given by two natural numbers. -/
@[expose] noncomputable def rat (q : ℕ × ℕ) : ℝ := q.1 / (q.2 + 1)

theorem rat_nonneg (q : ℕ × ℕ) : 0 ≤ rat q := by unfold rat; positivity

private theorem den_pos (n : ℕ) : (0 : ℝ) < n + 1 := by positivity

theorem rat_le_rat {p q : ℕ × ℕ} : rat p ≤ rat q ↔ p.1 * (q.2 + 1) ≤ q.1 * (p.2 + 1) := by
  rw [rat, rat, div_le_div_iff₀ (den_pos _) (den_pos _)]
  exact_mod_cast Iff.rfl

theorem rat_add_le {p q r : ℕ × ℕ} : rat p + rat q ≤ rat r ↔
    (p.1 * (q.2 + 1) + q.1 * (p.2 + 1)) * (r.2 + 1) ≤ r.1 * ((p.2 + 1) * (q.2 + 1)) := by
  rw [rat, rat, rat, div_add_div _ _ (den_pos _).ne' (den_pos _).ne',
    div_le_div_iff₀ (mul_pos (den_pos _) (den_pos _)) (den_pos _), mul_comm ((p.2 : ℝ) + 1) q.1]
  exact_mod_cast Iff.rfl

theorem rat_mul_le {p q r : ℕ × ℕ} : rat p * rat q ≤ rat r ↔
    p.1 * q.1 * (r.2 + 1) ≤ r.1 * ((p.2 + 1) * (q.2 + 1)) := by
  rw [rat, rat, rat, div_mul_div_comm,
    div_le_div_iff₀ (mul_pos (den_pos _) (den_pos _)) (den_pos _)]
  exact_mod_cast Iff.rfl

/-- Fractions are dense. -/
theorem exists_rat {x y : ℝ} (hx : 0 ≤ x) (h : x < y) : ∃ q, x < rat q ∧ rat q < y := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr h)
  have hp := den_pos n
  refine ⟨(⌊x * (n + 1)⌋₊ + 1, n), ?_, ?_⟩
  · rw [rat, lt_div_iff₀ hp]
    exact_mod_cast Nat.lt_floor_add_one (x * (n + 1))
  · rw [rat, div_lt_iff₀ hp]
    have h1 := Nat.floor_le (mul_nonneg hx hp.le)
    rw [div_lt_iff₀ hp] at hn
    push_cast
    linarith

variable {α β : Type*} [Primcodable α] [Primcodable β] {𝒩 : Set (Set ℕ)} {g h : α → ℝ}

/-- The fraction is at most the value of the function. -/
@[expose] def LeR (g : α → ℝ) (p : α × ℕ × ℕ) : Prop := rat p.2 ≤ g p.1

/-- The function has nonnegative values, and the set of the fractions below its values is
arithmetical. -/
structure ArR (𝒩 : Set (Set ℕ)) (g : α → ℝ) : Prop where
  nonneg : ∀ a, 0 ≤ g a
  ar : Ar 𝒩 (LeR g)

namespace ArR

theorem congr (hg : ArR 𝒩 g) (e : ∀ a, h a = g a) : ArR 𝒩 h := funext e ▸ hg

variable (h𝒩 : ArithClosed 𝒩)

include h𝒩

theorem comp {g : β → ℝ} (hg : ArR 𝒩 g) {f : α → β} (hf : Primrec f) :
    ArR 𝒩 fun a ↦ g (f a) :=
  ⟨fun _ ↦ hg.nonneg _, (hg.ar.comp h𝒩 (f := fun p : α × ℕ × ℕ ↦ (f p.1, p.2))
    (by arith h𝒩 [hf])).of_iff fun _ ↦ Iff.rfl⟩

/-- Fractions. -/
theorem rat : ArR 𝒩 rat := by
  refine ⟨rat_nonneg, Ar.of_iff (R := fun p : (ℕ × ℕ) × ℕ × ℕ ↦
    p.2.1 * (p.1.2 + 1) ≤ p.1.1 * (p.2.2 + 1)) ?_ fun _ ↦ rat_le_rat.symm⟩
  arith h𝒩 [Primrec.nat_mul]

theorem le (hg : ArR 𝒩 g) (hh : ArR 𝒩 h) : Ar 𝒩 fun a ↦ g a ≤ h a := by
  refine Ar.of_iff (R := fun a ↦ ∀ q : ℕ × ℕ, LeR g (a, q) → LeR h (a, q)) ?_ fun a ↦
    ⟨fun h1 ↦ ?_, fun h1 q h2 ↦ h2.trans h1⟩
  · arith h𝒩 [hg.ar, hh.ar]
  · by_contra! h2
    obtain ⟨q, h3, h4⟩ := exists_rat (hh.nonneg a) h2
    exact h3.not_ge (h1 q h4.le)

theorem lt (hg : ArR 𝒩 g) (hh : ArR 𝒩 h) : Ar 𝒩 fun a ↦ g a < h a :=
  (Ar.not h𝒩 (le h𝒩 hh hg)).of_iff fun _ ↦ not_le

/-- A function is arithmetical if the fractions above its values are given by an arithmetical
relation. -/
private theorem of_lt {R : α × ℕ × ℕ → Prop} (h0 : ∀ a, 0 ≤ g a) (hR : Ar 𝒩 R)
    (h : ∀ a q, R (a, q) ↔ g a < MeasuredTrees.rat q) : ArR 𝒩 g :=
  ⟨h0, (Ar.not h𝒩 hR).of_iff fun p ↦ (not_congr (h p.1 p.2)).trans not_lt⟩

theorem add (hg : ArR 𝒩 g) (hh : ArR 𝒩 h) : ArR 𝒩 fun a ↦ g a + h a := by
  refine of_lt h𝒩 (R := fun p ↦ ∃ u v : ℕ × ℕ, ¬ LeR g (p.1, u) ∧ ¬ LeR h (p.1, v) ∧
    (u.1 * (v.2 + 1) + v.1 * (u.2 + 1)) * (p.2.2 + 1) ≤ p.2.1 * ((u.2 + 1) * (v.2 + 1)))
    (fun a ↦ add_nonneg (hg.nonneg a) (hh.nonneg a)) ?_ fun a q ↦ ?_
  · arith h𝒩 [hg.ar, hh.ar, Primrec.nat_mul]
  · simp only [← rat_add_le, LeR, not_le]
    refine ⟨fun ⟨u, v, h1, h2, h3⟩ ↦ (add_lt_add h1 h2).trans_le h3, fun h1 ↦ ?_⟩
    obtain ⟨u, h2, h3⟩ := exists_rat (hg.nonneg a) (show g a < g a + (MeasuredTrees.rat q -
      (g a + h a)) / 2 by linarith)
    obtain ⟨v, h4, h5⟩ := exists_rat (hh.nonneg a) (show h a < h a + (MeasuredTrees.rat q -
      (g a + h a)) / 2 by linarith)
    exact ⟨u, v, h2, h4, by linarith⟩

theorem mul (hg : ArR 𝒩 g) (hh : ArR 𝒩 h) : ArR 𝒩 fun a ↦ g a * h a := by
  refine of_lt h𝒩 (R := fun p ↦ ∃ u v : ℕ × ℕ, ¬ LeR g (p.1, u) ∧ ¬ LeR h (p.1, v) ∧
    u.1 * v.1 * (p.2.2 + 1) ≤ p.2.1 * ((u.2 + 1) * (v.2 + 1)))
    (fun a ↦ mul_nonneg (hg.nonneg a) (hh.nonneg a)) ?_ fun a q ↦ ?_
  · arith h𝒩 [hg.ar, hh.ar, Primrec.nat_mul]
  · simp only [← rat_mul_le, LeR, not_le]
    have hg0 := hg.nonneg a
    have hh0 := hh.nonneg a
    refine ⟨fun ⟨u, v, h1, h2, h3⟩ ↦ (mul_lt_mul'' h1 h2 hg0 hh0).trans_le h3, fun h1 ↦ ?_⟩
    -- enlarge both factors by a small number
    let e := min 1 ((MeasuredTrees.rat q - g a * h a) / (g a + h a + 1))
    have hs : 0 < g a + h a + 1 := by positivity
    have he : 0 < e := lt_min one_pos (div_pos (sub_pos.mpr h1) hs)
    have he' : e * (g a + h a + 1) ≤ MeasuredTrees.rat q - g a * h a :=
      (le_div_iff₀ hs).mp (min_le_right _ _)
    have he1 : e ≤ 1 := min_le_left _ _
    obtain ⟨u, h2, h3⟩ := exists_rat hg0 (lt_add_of_pos_right (g a) he)
    obtain ⟨v, h4, h5⟩ := exists_rat hh0 (lt_add_of_pos_right (h a) he)
    refine ⟨u, v, h2, h4, ?_⟩
    have h6 := mul_le_mul h3.le h5.le (rat_nonneg v) (by linarith)
    nlinarith

theorem div (hg : ArR 𝒩 g) (hh : ArR 𝒩 h) (h0 : ∀ a, 0 < h a) : ArR 𝒩 fun a ↦ g a / h a := by
  refine ⟨fun a ↦ div_nonneg (hg.nonneg a) (hh.nonneg a), Ar.of_iff
    (R := fun p : α × ℕ × ℕ ↦ MeasuredTrees.rat p.2 * h p.1 ≤ g p.1)
      (le h𝒩 (mul h𝒩 (comp h𝒩 (rat h𝒩) .snd) (comp h𝒩 hh .fst)) (comp h𝒩 hg .fst))
        fun p ↦ (le_div_iff₀ (h0 p.1)).symm⟩

theorem absSub (hg : ArR 𝒩 g) (hh : ArR 𝒩 h) : ArR 𝒩 fun a ↦ |g a - h a| := by
  have hr : ArR 𝒩 fun p : α × ℕ × ℕ ↦ MeasuredTrees.rat p.2 := comp h𝒩 (rat h𝒩) .snd
  have hg' : ArR 𝒩 fun p : α × ℕ × ℕ ↦ g p.1 := comp h𝒩 hg .fst
  have hh' : ArR 𝒩 fun p : α × ℕ × ℕ ↦ h p.1 := comp h𝒩 hh .fst
  refine ⟨fun a ↦ abs_nonneg _, (Ar.or h𝒩 (le h𝒩 (add h𝒩 hh' hr) hg')
    (le h𝒩 (add h𝒩 hg' hr) hh')).of_iff fun p ↦ ?_⟩
  rw [LeR, le_abs]
  exact or_congr ⟨fun h ↦ by linarith, fun h ↦ by linarith⟩
    ⟨fun h ↦ by linarith, fun h ↦ by linarith⟩

theorem iInf {g : α → ℕ → ℝ} (hg : ArR 𝒩 fun p : α × ℕ ↦ g p.1 p.2) :
    ArR 𝒩 fun a ↦ ⨅ k, g a k := by
  have hb (a : α) : BddBelow (Set.range (g a)) :=
    ⟨0, Set.forall_mem_range.mpr fun k ↦ hg.nonneg (a, k)⟩
  refine ⟨fun a ↦ le_ciInf fun k ↦ hg.nonneg (a, k), Ar.of_iff (R := fun p : α × ℕ × ℕ ↦
    ∀ k, LeR (fun p : α × ℕ ↦ g p.1 p.2) ((p.1, k), p.2)) ?_ fun p ↦ by
      simp only [LeR]
      exact (le_ciInf_iff (hb p.1)).symm⟩
  arith h𝒩 [hg.ar]

open scoped Classical in
theorem ite {R : α → Prop} (hR : Ar 𝒩 R) (hg : ArR 𝒩 g) (hh : ArR 𝒩 h) :
    ArR 𝒩 fun a ↦ if R a then g a else h a := by
  refine ⟨fun a ↦ ?_, Ar.of_iff (R := fun p : α × ℕ × ℕ ↦ (R p.1 ∧ LeR g (p.1, p.2)) ∨
    (¬ R p.1 ∧ LeR h (p.1, p.2))) (by arith h𝒩 [hR, hg.ar, hh.ar]) fun p ↦ ?_⟩
  · split_ifs
    exacts [hg.nonneg a, hh.nonneg a]
  · by_cases h : R p.1 <;> simp [LeR, h]

/-! ### Sums over the levels -/

omit h𝒩 in
/-- Each member of the list is a strict upper bound for a sum, by the members of the list. -/
private def Cert (f : List Bool → ℝ) (L : List (List Bool × ℕ × ℕ × ℕ)) : Prop :=
  ∀ e ∈ L, (e.2.1 = 0 ∧ f e.1 < MeasuredTrees.rat e.2.2) ∨ ∃ j u v, e.2.1 = j + 1 ∧
    (e.1 ++ [false], j, u) ∈ L ∧ (e.1 ++ [true], j, v) ∈ L ∧
      MeasuredTrees.rat u + MeasuredTrees.rat v ≤ MeasuredTrees.rat e.2.2

omit h𝒩 in
private theorem Cert.sound {f : List Bool → ℝ} {L} (hL : Cert f L) :
    ∀ k s q, (s, k, q) ∈ L → MeasuredTrees.sumAt f s k < MeasuredTrees.rat q := by
  intro k
  induction k with
  | zero =>
    intro s q h
    rcases hL _ h with ⟨-, h⟩ | ⟨j, u, v, h, -⟩
    · exact h
    · simp at h
  | succ k ih =>
    intro s q h
    rcases hL _ h with ⟨h, -⟩ | ⟨j, u, v, hj, h1, h2, h3⟩
    · simp at h
    · obtain rfl : k = j := Nat.succ_injective hj
      exact (add_lt_add (ih _ _ h1) (ih _ _ h2)).trans_le h3

omit h𝒩 in
private theorem Cert.append {f : List Bool → ℝ} {L L'} (hL : Cert f L) (hL' : Cert f L') :
    Cert f (L ++ L') := by
  have key {M : List (List Bool × ℕ × ℕ × ℕ)} (hM : Cert f M) (hs : M ⊆ L ++ L') :
      ∀ e ∈ M, (e.2.1 = 0 ∧ f e.1 < MeasuredTrees.rat e.2.2) ∨ ∃ j u v, e.2.1 = j + 1 ∧
        (e.1 ++ [false], j, u) ∈ L ++ L' ∧ (e.1 ++ [true], j, v) ∈ L ++ L' ∧
          MeasuredTrees.rat u + MeasuredTrees.rat v ≤ MeasuredTrees.rat e.2.2 := fun e he ↦
    (hM e he).imp id fun ⟨j, u, v, h1, h2, h3, h4⟩ ↦ ⟨j, u, v, h1, hs h2, hs h3, h4⟩
  intro e he
  rcases List.mem_append.mp he with h | h
  exacts [key hL (List.subset_append_left _ _) e h, key hL' (List.subset_append_right _ _) e h]

omit h𝒩 in
private theorem Cert.complete {f : List Bool → ℝ} (hf : ∀ t, 0 ≤ f t) :
    ∀ k s q, MeasuredTrees.sumAt f s k < MeasuredTrees.rat q → ∃ L, Cert f L ∧ (s, k, q) ∈ L := by
  intro k
  induction k with
  | zero =>
    exact fun s q h ↦ ⟨[(s, 0, q)], fun e he ↦ .inl (by
      obtain rfl := List.mem_singleton.mp he
      exact ⟨rfl, h⟩), List.mem_singleton.mpr rfl⟩
  | succ k ih =>
    intro s q h
    rw [MeasuredTrees.sumAt] at h
    obtain ⟨u, h2, h3⟩ := exists_rat (sumAt_nonneg (s := s ++ [false]) (k := k) hf)
      (lt_add_of_pos_right _ (half_pos (sub_pos.mpr h)))
    obtain ⟨v, h4, h5⟩ := exists_rat (sumAt_nonneg (s := s ++ [true]) (k := k) hf)
      (lt_add_of_pos_right _ (half_pos (sub_pos.mpr h)))
    obtain ⟨L, hL, hu⟩ := ih _ _ h2
    obtain ⟨L', hL', hv⟩ := ih _ _ h4
    refine ⟨(s, k + 1, q) :: (L ++ L'), fun e he ↦ ?_, List.mem_cons_self⟩
    rcases List.mem_cons.mp he with rfl | he
    · exact .inr ⟨k, u, v, rfl, List.mem_cons_of_mem _ (List.mem_append_left _ hu),
        List.mem_cons_of_mem _ (List.mem_append_right _ hv), by linarith⟩
    · exact (hL.append hL' e he).imp id fun ⟨j, u, v, h1, h2, h3, h4⟩ ↦ ⟨j, u, v, h1,
        List.mem_cons_of_mem _ h2, List.mem_cons_of_mem _ h3, h4⟩

/-- **Sums over the levels of the tree are arithmetical**, uniformly in a parameter. -/
theorem sumAt {f : α → List Bool → ℝ} (hf : ArR 𝒩 fun p : α × List Bool ↦ f p.1 p.2) :
    ArR 𝒩 fun p : α × List Bool × ℕ ↦ MeasuredTrees.sumAt (f p.1) p.2.1 p.2.2 := by
  refine of_lt h𝒩 (R := fun p ↦ ∃ L : List (List Bool × ℕ × ℕ × ℕ),
    (∀ e : List Bool × ℕ × ℕ × ℕ, e ∈ L →
      (e.2.1 = 0 ∧ ¬ LeR (fun p : α × List Bool ↦ f p.1 p.2) ((p.1.1, e.1), e.2.2)) ∨
      ∃ (j : ℕ) (u v : ℕ × ℕ), e.2.1 = j + 1 ∧ (e.1 ++ [false], j, u) ∈ L ∧
        (e.1 ++ [true], j, v) ∈ L ∧
          (u.1 * (v.2 + 1) + v.1 * (u.2 + 1)) * (e.2.2.2 + 1) ≤
            e.2.2.1 * ((u.2 + 1) * (v.2 + 1))) ∧ (p.1.2.1, p.1.2.2, p.2) ∈ L)
    (fun p ↦ sumAt_nonneg fun t ↦ hf.nonneg (p.1, t)) ?_ fun p q ↦ ?_
  · arith h𝒩 [hf.ar, Primrec.nat_mul]
  · simp only [← rat_add_le, LeR, not_le]
    exact ⟨fun ⟨L, hL, h⟩ ↦ Cert.sound (f := f p.1) hL _ _ _ h,
      fun h ↦ Cert.complete (fun t ↦ hf.nonneg (p.1, t)) _ _ _ h⟩

end ArR

end TopologyByExample.MeasuredTrees
