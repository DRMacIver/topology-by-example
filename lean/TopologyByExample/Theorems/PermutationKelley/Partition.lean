/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PermutationKelley.Intervals
public import Mathlib.Tactic.Linarith

/-!
# Equally spaced permutation maps of the interval

A permutation of the equally spaced vertices determines a piecewise linear map.
The affine formula alone implies the marked-interval hypotheses, including at
the last vertex and for the two-vertex partition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.PermutationKelley

/-- The linear interpolation equation on every cell of the equally spaced partition. -/
def Interpolates {n : ℕ} (p : Equiv.Perm (Fin n)) (f : I → I) : Prop :=
  ∀ (i : ℕ) (hi : i + 1 < n) (t x : I),
    x.val = ((i : ℝ) + t.val) / ((n - 1 : ℕ) : ℝ) →
    (f x).val =
      (1 - t.val) * (((p ⟨i, Nat.lt_of_succ_lt hi⟩).val : ℝ) / ((n - 1 : ℕ) : ℝ)) +
      t.val * (((p ⟨i + 1, hi⟩).val : ℝ) / ((n - 1 : ℕ) : ℝ))

variable {n : ℕ}

/-- A partition into at least two vertices has a positive denominator. -/
theorem denominator_pos (hn : 2 ≤ n) : 0 < ((n - 1 : ℕ) : ℝ) := by
  exact_mod_cast (show 0 < n - 1 by omega)

/-- The `i`-th vertex of the partition, starting at zero. -/
def vertex (hn : 2 ≤ n) (i : Fin n) : I :=
  ⟨(i.val : ℝ) / ((n - 1 : ℕ) : ℝ), div_nonneg (by positivity) (denominator_pos hn).le,
    (div_le_one (denominator_pos hn)).mpr
      (by exact_mod_cast (show i.val ≤ n - 1 by omega))⟩

/-- The vertices are distinct. -/
theorem injective_vertex (hn : 2 ≤ n) : Injective (vertex hn) := by
  intro i j he
  apply Fin.ext
  exact Nat.cast_injective (R := ℝ)
    ((div_left_inj₀ (denominator_pos hn).ne').mp (congrArg Subtype.val he))

private theorem last_vertex (hn : 2 ≤ n) : vertex hn ⟨n - 1, by omega⟩ = 1 :=
  Subtype.ext (div_self (denominator_pos hn).ne')

/-- Every point of the unit interval belongs to a partition cell. -/
theorem exists_cell (hn : 2 ≤ n) (x : I) :
    ∃ (i : ℕ) (hi : i + 1 < n),
      x ∈ Icc (vertex hn ⟨i, Nat.lt_of_succ_lt hi⟩) (vertex hn ⟨i + 1, hi⟩) := by
  have aux (k : ℕ) (hk : k + 1 < n) (hx : x ≤ vertex hn ⟨k + 1, hk⟩) :
      ∃ (i : ℕ) (hi : i + 1 < n),
        x ∈ Icc (vertex hn ⟨i, Nat.lt_of_succ_lt hi⟩) (vertex hn ⟨i + 1, hi⟩) := by
    induction k with
    | zero =>
      refine ⟨0, hk, ?_, hx⟩
      change ((0 : ℕ) : ℝ) / ((n - 1 : ℕ) : ℝ) ≤ (x : ℝ)
      simpa using x.property.1
    | succ k ih =>
      by_cases h : x ≤ vertex hn ⟨k + 1, by omega⟩
      · exact ih (by omega) h
      · exact ⟨k + 1, hk, le_of_not_ge h, hx⟩
  apply aux (n - 2) (by omega)
  have he : (⟨n - 2 + 1, by omega⟩ : Fin n) = ⟨n - 1, by omega⟩ := Fin.ext (by dsimp; omega)
  rw [he, last_vertex]
  exact unitInterval.le_one x

variable {p : Equiv.Perm (Fin n)} {f : I → I}

/-- The interpolation equations imply the required permutation on all vertices. -/
theorem Interpolates.semiconj (h : Interpolates p f) (hn : 2 ≤ n) :
    Semiconj (vertex hn) p f := by
  intro j
  symm
  by_cases hj : j.val + 1 < n
  · apply Subtype.ext
    simpa [vertex] using
      h j.val hj 0 (vertex hn j) (by simp [vertex])
  · let i := j.val - 1
    have hi : i + 1 < n := by unfold i; omega
    have he : j = ⟨i + 1, hi⟩ := Fin.ext (by dsimp [i]; omega)
    rw [he]
    apply Subtype.ext
    simpa [vertex] using
      h i hi 1 (vertex hn ⟨i + 1, hi⟩) (by simp [vertex])

/-- The affine interpolation on a cell is monotone in one of the two directions. -/
theorem Interpolates.cell (h : Interpolates p f) (hn : 2 ≤ n)
    (i : ℕ) (hi : i + 1 < n) :
    let D := Icc (vertex hn ⟨i, Nat.lt_of_succ_lt hi⟩) (vertex hn ⟨i + 1, hi⟩)
    MonotoneOn f D ∨ AntitoneOn f D := by
  let a := (⟨i, Nat.lt_of_succ_lt hi⟩ : Fin n)
  let b := (⟨i + 1, hi⟩ : Fin n)
  let D := Icc (vertex hn a) (vertex hn b)
  let d : ℝ := ((n - 1 : ℕ) : ℝ)
  have hd : 0 < d := denominator_pos hn
  let t (x : I) : ℝ := (x : ℝ) * d - i
  let A : ℝ := (vertex hn (p a) : ℝ)
  let B : ℝ := (vertex hn (p b) : ℝ)
  have he (x : I) (hx : x ∈ D) : (f x : ℝ) = (1 - t x) * A + t x * B := by
    have ha : (i : ℝ) / d ≤ (x : ℝ) := hx.1
    have hb : (x : ℝ) ≤ ((i + 1 : ℕ) : ℝ) / d := hx.2
    rw [Nat.cast_add, Nat.cast_one] at hb
    have ht : t x ∈ Icc (0 : ℝ) 1 := by
      unfold t
      constructor <;> linarith [(div_le_iff₀ hd).mp ha, (le_div_iff₀ hd).mp hb]
    refine h i hi ⟨t x, ht⟩ x ?_
    change (x : ℝ) = ((i : ℝ) + t x) / d
    rw [eq_div_iff hd.ne']
    unfold t
    ring
  have ht {x y : I} (hxy : x ≤ y) : t x ≤ t y :=
    sub_le_sub_right (mul_le_mul_of_nonneg_right (show (x : ℝ) ≤ y from hxy) hd.le) _
  rcases le_total A B with hab | hab
  · left
    intro x hx y hy hxy
    change (f x : ℝ) ≤ (f y : ℝ)
    rw [he x hx, he y hy]
    nlinarith [mul_nonneg (sub_nonneg.mpr (ht hxy)) (sub_nonneg.mpr hab)]
  · right
    intro x hx y hy hxy
    change (f y : ℝ) ≤ (f x : ℝ)
    rw [he x hx, he y hy]
    nlinarith [mul_nonneg (sub_nonneg.mpr (ht hxy)) (sub_nonneg.mpr hab)]

/-- Permutation maps meet the finite marked-set hypothesis. -/
theorem Interpolates.marked (h : Interpolates p f) (hn : 2 ≤ n) :
    MarkedMap (range (vertex hn)) f where
  bijOn := (h.semiconj hn).bijOn_range p.bijective (injective_vertex hn)
  branch z := by
    obtain ⟨i, hi, hz⟩ := exists_cell hn z
    exact ⟨_, mem_range_self _, _, mem_range_self _, hz, h.cell hn i hi⟩

/-- A continuous permutation map is onto the interval. -/
theorem Interpolates.surjective (h : Interpolates p f) (hn : 2 ≤ n) (hf : Continuous f) :
    Surjective f := by
  have hsub : range (vertex hn) ⊆ range f :=
    Set.Subset.trans (h.marked hn).bijOn.surjOn (image_subset_range ..)
  have h₀ : (0 : I) ∈ range f :=
    hsub ⟨⟨0, by omega⟩, Subtype.ext (by simp [vertex])⟩
  have h₁ : (1 : I) ∈ range f := hsub ⟨_, last_vertex hn⟩
  exact fun x ↦ (isPreconnected_range hf).Icc_subset h₀ h₁
    ⟨unitInterval.nonneg x, unitInterval.le_one x⟩

end TopologyByExample.PermutationKelley
