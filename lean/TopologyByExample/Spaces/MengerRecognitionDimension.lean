/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerRecognition
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Algebra.Order.Round

/-!
# Covering dimension of the Menger curve

Cover the curve by open boxes around vertices of a ternary grid. Two boxes
overlap only in a middle third in each coordinate where their centres
differ. At most one coordinate can be in a middle third, so no three boxes
have a common point. The mesh tends to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.MengerCurve

private abbrev Grid := Fin 3 → ℤ

private def Near (n : ℕ) (x : Ambient) (a : Grid) : Prop :=
  ∀ i, |3 ^ n * x i - (a i : ℝ)| < 2 / 3

private theorem shift {d : Digit} {n : ℕ} {x : Ambient} {a : Grid}
    (h : Near (n + 1) (step d x) a) :
    Near n x (fun i ↦ a i - 3 ^ n * (d.val i).val) := by
  intro i
  have he : 3 ^ n * x i - ((a i - 3 ^ n * (d.val i).val : ℤ) : ℝ) =
      3 ^ (n + 1) * step d x i - (a i : ℝ) := by
    unfold step
    push_cast
    ring
  rw [he]
  exact h i

private theorem unique_except_one (n : ℕ) (x : MengerCurve) :
    ∃ i, ∀ a b, Near n x.val a → Near n x.val b → ∀ j, j ≠ i → a j = b j := by
  induction n generalizing x with
  | zero =>
    obtain ⟨x, hx⟩ := x
    rw [self_similar] at hx
    obtain ⟨d, y, hy, rfl⟩ := mem_iUnion.mp hx
    obtain ⟨i, hi⟩ := d.property
    have h (a : Grid) (ha : Near 0 (step d y) a) (j : Fin 3) (hj : j ≠ i) :
        a j = if d.val j = 0 then 0 else 1 := by
      have h₀ : 0 ≤ y j := (subset_cube hy).1 j
      have h₁ : y j ≤ 1 := (subset_cube hy).2 j
      obtain ⟨hl, hr⟩ := abs_lt.mp (ha j)
      have hne := hi j hj
      rcases (show d.val j = 0 ∨ d.val j = 2 by omega) with hd | hd
      · norm_num [step, hd] at hl hr ⊢
        have h₁' : (-1 : ℤ) < a j := by exact_mod_cast (show (-1 : ℝ) < a j by linarith)
        have h₂' : a j < (1 : ℤ) := by exact_mod_cast (show (a j : ℝ) < 1 by linarith)
        omega
      · norm_num [step, hd] at hl hr ⊢
        have h₁' : (0 : ℤ) < a j := by exact_mod_cast (show (0 : ℝ) < a j by linarith)
        have h₂' : a j < (2 : ℤ) := by exact_mod_cast (show (a j : ℝ) < 2 by linarith)
        omega
    exact ⟨i, fun a b ha hb j hj ↦ (h a ha j hj).trans (h b hb j hj).symm⟩
  | succ n ih =>
    obtain ⟨x, hx⟩ := x
    rw [self_similar] at hx
    obtain ⟨d, y, hy, rfl⟩ := mem_iUnion.mp hx
    obtain ⟨i, hi⟩ := ih ⟨y, hy⟩
    refine ⟨i, fun a b ha hb j hj ↦ ?_⟩
    exact sub_left_injective (hi _ _ (shift ha) (shift hb) j hj)

private theorem two_boxes {n : ℕ} {x : MengerCurve} {a b c : Grid} (ha : Near n x.val a)
    (hb : Near n x.val b) (hc : Near n x.val c) : a = b ∨ a = c ∨ b = c := by
  obtain ⟨i, hi⟩ := unique_except_one n x
  have eq {u v : Grid} (hu : Near n x.val u) (hv : Near n x.val v) (h : u i = v i) :
      u = v := funext fun j ↦ if hj : j = i then hj.symm ▸ h else hi u v hu hv j hj
  have lt {u v : Grid} (hu : Near n x.val u) (hv : Near n x.val v) : u i < v i + 2 := by
    have h : (u i : ℝ) < v i + 2 := by
      linarith [(abs_lt.mp (hu i)).1, (abs_lt.mp (hv i)).2]
    exact_mod_cast h
  have h : a i = b i ∨ a i = c i ∨ b i = c i := by
    have h₁ := lt ha hb
    have h₂ := lt hb ha
    have h₃ := lt ha hc
    have h₄ := lt hc ha
    have h₅ := lt hb hc
    have h₆ := lt hc hb
    omega
  exact h.imp (eq ha hb) (Or.imp (eq ha hc) (eq hb hc))

/-- The Menger curve has covering dimension at most one. -/
theorem dimension : DimAtMostOneSpace MengerCurve := by
  constructor
  intro m U ho hu
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ ho hu.ge
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (half_pos hδ)
    (show (1 / 3 : ℝ) < 1 by norm_num)
  let box (a : Grid) : Set MengerCurve := {x | Near n x.val a}
  have hopen (a : Grid) : IsOpen (box a) := by
    unfold box Near
    rw [ofPred_forall]
    refine isOpen_iInter_of_finite fun i ↦ isOpen_lt ?_ continuous_const
    exact ((continuous_const.mul ((continuous_apply i).comp continuous_subtypeVal)).sub
      continuous_const).abs
  have small (a : Grid) : ∃ i, box a ⊆ U i := by
    rcases (box a).eq_empty_or_nonempty with h | ⟨x, hx⟩
    · obtain ⟨i, -⟩ := hball (⟨0, zero_mem⟩ : MengerCurve) trivial
      exact ⟨i, h ▸ empty_subset _⟩
    obtain ⟨i, hi⟩ := hball x trivial
    refine ⟨i, fun y hy ↦ hi ?_⟩
    change dist y.val x.val < δ
    apply (dist_pi_lt_iff hδ).mpr
    intro j
    have hbound : 2 < δ * 3 ^ n := by
      rw [div_pow, one_pow] at hn
      have h := (div_lt_iff₀ (by positivity : (0 : ℝ) < 3 ^ n)).mp hn
      linarith
    have hx' := abs_lt.mp (hx j)
    have hy' := abs_lt.mp (hy j)
    rw [Real.dist_eq, abs_lt]
    constructor <;> apply lt_of_mul_lt_mul_left _ (by positivity : (0 : ℝ) ≤ 3 ^ n) <;>
      linarith
  choose f hf using small
  let V (i : Fin m) := ⋃ a : {a // f a = i}, box a.val
  refine ⟨V, fun _ ↦ isOpen_iUnion fun a ↦ hopen _, fun i ↦ iUnion_subset fun a ↦
    (hf a).trans (congrArg U a.property).le, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · let a : Grid := fun i ↦ round (3 ^ n * x.val i)
    exact mem_iUnion.mpr ⟨f a, mem_iUnion.mpr ⟨⟨a, rfl⟩, fun i ↦
      (abs_sub_round (3 ^ n * x.val i)).trans_lt (by norm_num)⟩⟩
  · by_contra! h
    obtain ⟨i, j, k, hi, hj, hk, hij, hik, hjk⟩ := (two_lt_ncard_iff (toFinite _)).mp h
    obtain ⟨⟨a, rfl⟩, ha⟩ := mem_iUnion.mp (show x ∈ V i from hi)
    obtain ⟨⟨b, rfl⟩, hb⟩ := mem_iUnion.mp (show x ∈ V j from hj)
    obtain ⟨⟨c, rfl⟩, hc⟩ := mem_iUnion.mp (show x ∈ V k from hk)
    rcases two_boxes (x := x) ha hb hc with h | h | h
    · exact hij (congrArg f h)
    · exact hik (congrArg f h)
    · exact hjk (congrArg f h)

end TopologyByExample.MengerCurve
