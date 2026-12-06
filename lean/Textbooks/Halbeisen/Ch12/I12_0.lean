/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.0: van der Waerden's theorem

The item states van der Waerden's theorem: for positive numbers `r` and `n` there is a positive `N` such that
every `r`-colouring of `{0, …, N}` admits a progression of length `n` with positive common difference on which
the colouring is constant. The
colourings are total functions `ℕ → Fin r` and only their values on `{0, …, N}` enter, through the requirement
`A ⊆ Set.Iic N`. The progression is the glossary's `IsArithmeticProgression n A`, which requires a positive common
difference. Reading choice: the book's words "non-constant" could be taken to mean that the terms are not all equal,
which fails for `n = 1`; the statement follows the glossary's reading (positive common difference), which is the
one the book's combinatorial reduction uses. The book derives the item from its Ramsey-type Theorem 12.1, which is
not stated here. Mathlib has the homothetic-copy form of this theorem, `Combinatorics.exists_mono_homothetic_copy`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.0. For positive `r` and `n` there is a positive `N` such that for every colouring of `ℕ` with
`r` colours there is a non-constant arithmetic progression `A ⊆ {0, …, N}` of length `n` on which the colouring
is constant. -/
theorem exists_monochromatic_arithmeticProgression (r n : ℕ) (hr : 0 < r) (hn : 0 < n) :
    ∃ N : ℕ, 0 < N ∧ ∀ π : ℕ → Fin r, ∃ A : Set ℕ, A ⊆ Set.Iic N ∧ IsArithmeticProgression n A ∧
      ∃ c : Fin r, ∀ a ∈ A, π a = c := by
  -- The book reduces the statement to a Ramsey-type result on the cube `ι → Fin n`, for a finite
  -- index type `ι` depending only on `n` and `r`. Mathlib's Hales–Jewett theorem for lines supplies
  -- such an `ι` together with a monochromatic combinatorial line. Colouring the cube through the
  -- digit sum `v ↦ ∑ i, v i` turns that line into an arithmetic progression of length `n`: its
  -- points `x ↦ ∑ i, l x i` are affine in the value `x` of the free coordinates, with a positive
  -- common difference, and they lie in `[0, 1 + ∑ i, n]`.
  -- The argument needs no positivity of `r`: the colouring target `Fin r` is used only through `hι`.
  have _hr_unused := hr
  obtain ⟨ι, instF, hι⟩ := Combinatorics.Line.exists_mono_in_high_dimension (Fin n) (Fin r)
  refine ⟨1 + ∑ _i : ι, n, by omega, fun π => ?_⟩
  obtain ⟨l, hl⟩ := hι (fun v => π (∑ i, (v i : ℕ)))
  obtain ⟨c, hc⟩ := hl
  -- The number of free coordinates is positive, by properness of the line.
  have hSpos : 0 < ∑ i : ι, (if l.idxFun i = none then 1 else 0) := by
    obtain ⟨j, hj⟩ := l.proper
    calc 0 < 1 := Nat.one_pos
      _ = (if l.idxFun j = none then 1 else 0) := by simp [hj]
      _ ≤ _ := Finset.single_le_sum (f := fun i => if l.idxFun i = none then 1 else 0)
          (fun i _ => Nat.zero_le _) (Finset.mem_univ j)
  -- Coordinatewise formula for the digit sum of the point `l x`.
  have hterm : ∀ (x : Fin n) (i : ι), ((l x i : Fin n) : ℕ) =
      (x : ℕ) * (if l.idxFun i = none then 1 else 0) +
        (if l.idxFun i = none then 0 else ((l ⟨0, hn⟩ i : Fin n) : ℕ)) := by
    intro x i
    cases h : l.idxFun i with
    | none => simp [Combinatorics.Line.coe_apply, h]
    | some a => simp [Combinatorics.Line.coe_apply, h]
  have key : ∀ x : Fin n, ∑ i, ((l x i : Fin n) : ℕ) =
      (x : ℕ) * (∑ i : ι, if l.idxFun i = none then 1 else 0) +
        ∑ i : ι, (if l.idxFun i = none then 0 else ((l ⟨0, hn⟩ i : Fin n) : ℕ)) := by
    intro x
    rw [Finset.sum_congr rfl (fun i _ => hterm x i), Finset.sum_add_distrib, Finset.mul_sum]
  generalize hS : (∑ i : ι, if l.idxFun i = none then 1 else 0) = S at key hSpos
  generalize hb : (∑ i : ι, if l.idxFun i = none then 0 else ((l ⟨0, hn⟩ i : Fin n) : ℕ)) = b at key
  -- Every digit sum is at most `∑ i, n`.
  have hbd : ∀ x : Fin n, ∑ i, ((l x i : Fin n) : ℕ) ≤ 1 + ∑ _i : ι, n := by
    intro x
    calc ∑ i, ((l x i : Fin n) : ℕ) ≤ ∑ _i : ι, n :=
          Finset.sum_le_sum (fun i _ => (l x i).isLt.le)
      _ ≤ 1 + ∑ _i : ι, n := by omega
  refine ⟨Set.range (fun x : Fin n => ∑ i, ((l x i : Fin n) : ℕ)), ?_, ?_, c, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact Set.mem_Iic.mpr (hbd x)
  · refine ⟨b, S, hSpos, ?_⟩
    congr 1
    funext x
    rw [key x]
    ring
  · rintro _ ⟨x, rfl⟩
    exact hc x

end Halbeisen
