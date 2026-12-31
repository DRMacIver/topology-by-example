/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Agreement

/-!
# Typical changes at points of large conditional probability

A code read off the block can be used as a translation. At a typical point of large
conditional probability, the common value of almost all translations of a digit is
the digit of the automorphism at a finite change of the point. This finite change keeps
the extension and puts the point back in the condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.RandomColumns MeasureTheory Filter Set

/-- The conditional probability given all the coordinates off a block is large. -/
def DenseAt (X : Set (ZFSet.{u} → Bool)) (a : ℕ → ZFSet.{u}) (y : ZFSet.{u} → Bool) : Prop :=
  99 / 100 < coinMeasure.real {w | merge (range a) (y, w) ∈ X}

/-- The change under translation by `C` is a given set `B` on most resamplings, for
each sufficiently late digit. -/
def Estimate (c : ZFSet.{u}) (e a : ℕ → ZFSet.{u}) (y : ZFSet.{u} → Bool) (C B : Set ℕ) : Prop :=
  ∀ᶠ n in atTop, coinMeasure.real
    {w | ¬ (change c e a C n (merge (range a) (y, w)) = true ↔ n ∈ B)} ≤ 1 / 20

variable {M : CTM.{u}} {κ c c' : ZFSet.{u}} {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}
  {a b e e' : ℕ → ZFSet.{u}} {x y : ZFSet.{u} → Bool} {X : Set (ZFSet.{u} → Bool)}
  {B B' C : Set ℕ}

theorem DenseAt.congr (h : DenseAt X a x) {t : ℕ → ZFSet.{u}}
    (ht : ∀ u v : ZFSet.{u} → Bool, (∀ i, u (t i) = v (t i)) → (u ∈ X ↔ v ∈ X))
    (hxy : ∀ i, t i ∉ range a → x (t i) = y (t i)) : DenseAt X a y := by
  have he : {w | merge (range a) (x, w) ∈ X} = {w | merge (range a) (y, w) ∈ X} := by
    refine Set.ext fun w ↦ ht _ _ fun i ↦ ?_
    by_cases hi : t i ∈ range a
    · rw [merge_of_mem hi, merge_of_mem hi]
    · rw [merge_of_notMem hi, merge_of_notMem hi]
      exact hxy i hi
  unfold DenseAt at *
  rwa [← he]

theorem Estimate.congr (h : Estimate c e a x C B)
    (hxy : ∀ i, e i ∉ range a → x (e i) = y (e i)) (hB : B =ᶠ[atTop] B') :
    Estimate c e a y C B' := by
  have hm (w) (i) : merge (range a) (x, w) (e i) = merge (range a) (y, w) (e i) := by
    by_cases hi : e i ∈ range a
    · rw [merge_of_mem hi, merge_of_mem hi]
    · rw [merge_of_notMem hi, merge_of_notMem hi]
      exact hxy i hi
  have he (n w) : change c e a C n (merge (range a) (x, w)) =
      change c e a C n (merge (range a) (y, w)) := by
    rw [Bool.eq_iff_iff, change_eq_true, change_eq_true]
    simp only [valueAt, addAt, hm]
  filter_upwards [show ∀ᶠ n in atTop, _ from h, eventuallyEqSet_iff.mp hB] with n hn hB
  simpa only [he, hB] using hn

/-- At a typical point, read the common value of a change at some finite modification
of the point lying in the condition. -/
theorem Additive.estimate {Ψ : (ZFSet.{u} → Bool) → Set ℕ → Set ℕ}
    (h : Additive hκ hω c e a X Ψ) (ha : Coord M.carrier κ a) (hb : Coord M.carrier κ b)
    (hab : ∀ i j, a i ≠ b j) (he' : Coord M.carrier κ e') (hea : ∀ i, e' i ∉ range a)
    (hcM' : c' ∈ M.carrier) (hc' : IsLevelCode c') (hy : Gen hκ hω y)
    (hr : C = valueAt c' e' y) (ht : Typical c e a X C y) (hd : DenseAt X a y) :
    ∃ z, ∃ hz : Gen hκ hω z, z ∈ X ∧ (model M hκ hω hz).carrier = (model M hκ hω hy).carrier ∧
      (∀ ξ, ξ ∉ range a → y ξ = z ξ) ∧ Estimate c e a y C (Ψ z C) := by
  obtain ⟨D, hzX, hzCX, htest⟩ := ht hd
  let z := addAt a D y
  obtain ⟨hz, hzy⟩ := exists_addAt_finset hκ hω ha hb hab D hy
  have hr' : C = valueAt c' e' z := by
    rw [hr]
    simp only [valueAt, z, addAt_of_notMem (hea _)]
  have hC : Real (model M hκ hω hz).carrier C := by
    rw [hr']
    exact real_value (subset_model hκ hω hz) hcM' hc' (real_tosses hκ hω hz he')
  have hh : ∃ h : Gen hκ hω (addAt a C z),
      (model M hκ hω h).carrier = (model M hκ hω hz).carrier := by
    rw [hr']
    exact exists_addAt_value hκ hω ha hb hab he' hea hcM' hc' hz
  obtain ⟨hzC, hzCz⟩ := hh
  refine ⟨z, hz, hzX, hzy, fun ξ hξ ↦ (addAt_of_notMem hξ).symm, ?_⟩
  filter_upwards [htest, h.step z hz C hC hzC hzCz hzX hzCX] with n hn hstep
  refine le_trans (measureReal_mono ?_) hn
  intro w hw heq
  exact hw (by rw [heq]; exact hstep)

end TopologyByExample.RandomAutomorphisms
