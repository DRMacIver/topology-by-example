/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerRecognition

/-!
# The forbidden ternary intervals of the Menger curve

The middle-third condition at each level agrees with the recursive twenty-cube
construction. Endpoints of omitted intervals can always be assigned an outer digit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MengerCells

open MengerCurve

/-- The union of the open middle thirds at level `n`. -/
def middle (n : ℕ) (x : ℝ) : Prop :=
  ∃ m : ℕ, (3 * (m : ℝ) + 1) / (3 : ℝ) ^ (n + 1) < x ∧
    x < (3 * (m : ℝ) + 2) / (3 : ℝ) ^ (n + 1)

/-- Clearing denominators in the middle-third test. -/
theorem middle_iff {n : ℕ} {x : ℝ} :
    middle n x ↔ ∃ m : ℕ, 3 * (m : ℝ) + 1 < x * 3 ^ (n + 1) ∧
      x * 3 ^ (n + 1) < 3 * (m : ℝ) + 2 := by
  have h : 0 < (3 : ℝ) ^ (n + 1) := by positivity
  simp only [middle, div_lt_iff₀ h, lt_div_iff₀ h]

/-- At the first step only the interval from one third to two thirds meets the cube. -/
theorem middle_zero {x : ℝ} (hx : x ≤ 1) : middle 0 x ↔ 1 / 3 < x ∧ x < 2 / 3 := by
  rw [middle_iff]
  constructor
  · rintro ⟨m, h₁, h₂⟩
    have hm : (m : ℝ) < 1 := by norm_num at h₁; linarith
    have he : m = 0 := Nat.lt_one_iff.mp (by exact_mod_cast hm)
    subst m
    norm_num at h₁ h₂
    constructor <;> linarith
  · rintro ⟨h₁, h₂⟩
    refine ⟨0, ?_⟩
    norm_num
    constructor <;> linarith

/-- The test on every later digit is unchanged by prepending one digit. -/
theorem middle_succ (n d : ℕ) {x : ℝ} (hx : 0 ≤ x) :
    middle (n + 1) ((d + x) / 3) ↔ middle n x := by
  rw [middle_iff, middle_iff]
  let b := d * 3 ^ n
  have he : ((d : ℝ) + x) / 3 * 3 ^ (n + 1 + 1) =
      3 * (b : ℝ) + x * 3 ^ (n + 1) := by
    unfold b
    push_cast
    rw [pow_succ, pow_succ]
    ring
  simp only [he]
  constructor
  · rintro ⟨m, h₁, h₂⟩
    have hm : b ≤ m := by
      by_contra hn
      have hmb : (m : ℝ) + 1 ≤ b := by exact_mod_cast Nat.lt_of_not_ge hn
      have hn' : 0 ≤ x * 3 ^ (n + 1) := by positivity
      linarith
    refine ⟨m - b, ?_⟩
    rw [Nat.cast_sub hm]
    constructor <;> linarith
  · rintro ⟨m, h₁, h₂⟩
    refine ⟨m + b, ?_⟩
    rw [Nat.cast_add]
    constructor <;> linarith

/-- Coordinates of a Menger point cannot both lie in open middle thirds at the same level. -/
theorem no_pair {x : Ambient} (hx : x ∈ carrier) (n : ℕ) (i j : Fin 3) (hij : i ≠ j) :
    ¬(middle n (x i) ∧ middle n (x j)) := by
  induction n generalizing x with
  | zero =>
    rw [self_similar] at hx
    obtain ⟨d, y, hy, rfl⟩ := mem_iUnion.mp hx
    have hd (k : Fin 3) (h : middle 0 (step d y k)) : d.val k = 1 := by
      obtain ⟨hl, hu⟩ := (middle_zero ((subset_cube (step_mem d hy)).2 k)).mp h
      have hy₀ : 0 ≤ y k := (subset_cube hy).1 k
      have hy₁ : y k ≤ 1 := (subset_cube hy).2 k
      unfold step at hl hu
      have h₀ : (0 : ℝ) < (d.val k).val := by linarith
      have h₂ : ((d.val k).val : ℝ) < 2 := by linarith
      have hk₀ : 0 < (d.val k).val := by exact_mod_cast h₀
      have hk₂ : (d.val k).val < 2 := by exact_mod_cast h₂
      exact Fin.ext (by simp; omega)
    rintro ⟨hi, hj⟩
    obtain ⟨k, hk⟩ := d.property
    by_cases he : i = k
    · exact hk j (he ▸ hij.symm) (hd j hj)
    exact hk i he (hd i hi)
  | succ n ih =>
    rw [self_similar] at hx
    obtain ⟨d, y, hy, rfl⟩ := mem_iUnion.mp hx
    unfold step
    rw [middle_succ _ _ ((subset_cube hy).1 i), middle_succ _ _ ((subset_cube hy).1 j)]
    exact ih hy

/-- Pairwise exclusion of the middle digit gives a legal digit vector. -/
theorem legal_digit (d : Fin 3 → Fin 3)
    (h : ∀ i j, i ≠ j → ¬(d i = 1 ∧ d j = 1)) :
    ∃ i, ∀ j, j ≠ i → d j ≠ 1 := by
  by_cases he : ∃ i, d i = 1
  · obtain ⟨i, hi⟩ := he
    exact ⟨i, fun j hj h' ↦ h j i hj ⟨h', hi⟩⟩
  exact ⟨0, fun j _ h' ↦ he ⟨j, h'⟩⟩

/-- Choose an outer digit at the endpoints of the open middle third. -/
theorem choose_digit {x : ℝ} (hx : 0 ≤ x ∧ x ≤ 1) :
    ∃ (d : Fin 3) (y : ℝ), (0 ≤ y ∧ y ≤ 1) ∧ x = (d.val + y) / 3 ∧
      (d = 1 → middle 0 x) := by
  by_cases hl : x ≤ 1 / 3
  · exact ⟨0, 3 * x, by constructor <;> linarith, by norm_num, by simp⟩
  by_cases hu : 2 / 3 ≤ x
  · exact ⟨2, 3 * x - 2, by constructor <;> linarith, by norm_num, by simp⟩
  exact ⟨1, 3 * x - 1, by constructor <;> linarith, by norm_num,
    fun _ ↦ (middle_zero hx.2).mpr ⟨lt_of_not_ge hl, lt_of_not_ge hu⟩⟩

/-- The recursive Menger curve consists exactly of the cube points obeying the
forbidden-pair condition at every level. -/
theorem carrier_eq :
    carrier = {x | (∀ i, 0 ≤ x i ∧ x i ≤ 1) ∧
      ∀ n : ℕ, ∀ i j : Fin 3, i ≠ j → ¬(middle n (x i) ∧ middle n (x j))} := by
  ext x
  constructor
  · exact fun hx ↦ ⟨fun i ↦ ⟨(subset_cube hx).1 i, (subset_cube hx).2 i⟩, no_pair hx⟩
  · rintro ⟨hx, hp⟩
    apply mem_iInter.mpr
    intro n
    induction n generalizing x with
    | zero => exact ⟨fun i ↦ (hx i).1, fun i ↦ (hx i).2⟩
    | succ n ih =>
      choose d y hy he hd using fun i ↦ choose_digit (hx i)
      have hl := legal_digit d fun i j hij h ↦ hp 0 i j hij ⟨hd i h.1, hd j h.2⟩
      rw [stage]
      refine mem_iUnion.mpr ⟨⟨d, hl⟩, y, ih y hy ?_, (funext he).symm⟩
      intro m i j hij h
      apply hp (m + 1) i j hij
      rw [he i, he j, middle_succ _ _ (hy i).1, middle_succ _ _ (hy j).1]
      exact h

end TopologyByExample.MengerCells
