/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ResetShift.System

/-!
# Propagating the new controls

Leave the left tail of the old orbit unchanged and compute the new states by
forward recursion. This describes the deformed orbit by closed conditions.
At the end of the homotopy no anchor is needed because every other site resets
the state.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.ResetShift

open scoped unitInterval

variable {X : Type} {T : I × X → X}

/-- A new orbit has the prescribed controls, and agrees with the old orbit wherever
the clock is still strictly above four. -/
def Update (t : I) (x y : system T) : Prop :=
  ∀ i, (y.val i).1 = slide i t (x.val i).1 ∧
    (clock i t ≤ 4 ∨ y.val i = x.val i)

private theorem propagate {x y : system T} {j i : ℤ} (h : j ≤ i)
    (hj : x.val j = y.val j)
    (hs : ∀ k, k ≤ i → (x.val k).1 = (y.val k).1) : x.val i = y.val i := by
  have aux (n : ℕ) (hn : j + n ≤ i) : x.val (j + n) = y.val (j + n) := by
    induction n with
    | zero => simpa using hj
    | succ n ih =>
      have he := ih (by omega)
      refine Prod.ext (hs _ hn) ?_
      rw [Nat.cast_succ, ← add_assoc, x.property.2, y.property.2, he]
  simpa only [show j + ((i - j).toNat : ℤ) = i by omega] using
    aux (i - j).toNat (by omega)

private theorem replace_right (x : system T) (s : ℤ → I) (hs : Separated s)
    (j : ℤ) (hj : ∀ i, i ≤ j → s i = (x.val i).1) :
    ∃ y : system T, (∀ i, (y.val i).1 = s i) ∧ ∀ i, i ≤ j → y.val i = x.val i := by
  let a : ℕ → X := Nat.rec (x.val j).2 (fun n b ↦ T (s (j + n), b))
  let b : ℤ → X := fun i ↦ if i < j then (x.val i).2 else a (i - j).toNat
  have hb (i : ℤ) (hi : i ≤ j) : b i = (x.val i).2 := by
    rcases hi.eq_or_lt with rfl | h
    · simp [b, a]
    · simp [b, h]
  have he (i : ℤ) : b (i + 1) = T (s i, b i) := by
    by_cases hi : i < j
    · rw [hb _ (by omega), hb _ hi.le, hj _ hi.le, x.property.2]
    · have ha (n : ℕ) : a (n + 1) = T (s (j + n), a n) := rfl
      simp only [b, ite_eq_right hi, ite_eq_right (show ¬ i + 1 < j by omega)]
      rw [show (i + 1 - j).toNat = (i - j).toNat + 1 by omega, ha,
        show j + ((i - j).toNat : ℤ) = i by omega]
  exact ⟨⟨fun i ↦ (s i, b i), hs, he⟩, fun _ ↦ rfl,
    fun i hi ↦ Prod.ext (hj i hi) (hb i hi)⟩

theorem exists_update {p : X} (hp : ∀ x, T (1, x) = p) (t : I) (x : system T) :
    ∃ y, Update t x y := by
  by_cases ht : t = 1
  · subst t
    exact ⟨last T p hp, fun i ↦ ⟨(slide_one _ _).symm, .inl (by norm_num [clock])⟩⟩
  obtain ⟨j, hj⟩ := exists_left ht
  obtain ⟨y, hy, he⟩ := replace_right x _ (separated_slide x.property.1 t) j
    (fun _ hi ↦ slide_old (hj.le.trans (clock_mono hi t)) _)
  refine ⟨y, fun i ↦ ⟨hy i, or_iff_not_imp_left.mpr fun hi ↦ ?_⟩⟩
  exact propagate (min_le_right j i) (he _ (min_le_left j i)) fun k hk ↦
    (hy k).trans (slide_old ((not_le.mp hi).le.trans (clock_mono hk t)) _)

theorem Update.unique {p : X} (hp : ∀ x, T (1, x) = p) {t : I} {x y z : system T}
    (hy : Update t x y) (hz : Update t x z) : y = z := by
  by_cases ht : t = 1
  · subst t
    exact (last_unique T hp y fun i ↦ (hy i).1.trans (slide_one _ _)).trans
      (last_unique T hp z fun i ↦ (hz i).1.trans (slide_one _ _)).symm
  obtain ⟨j, hj⟩ := exists_left ht
  apply Subtype.ext
  funext i
  have h : ¬ clock (min j i) t ≤ 4 := (hj.trans_le (clock_mono (min_le_left _ _) t)).not_ge
  exact propagate (min_le_right j i)
    (((hy _).2.resolve_left h).trans ((hz _).2.resolve_left h).symm)
    fun k _ ↦ (hy k).1.trans (hz k).1.symm

end TopologyByExample.OpenProblems.Resolved.ResetShift
