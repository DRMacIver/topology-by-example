/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TrackSpace.Controlled
public import TopologyByExample.OpenProblems.Resolved.TrackSpace.Labels
import Mathlib.Tactic

/-!
# A supply of tracks for moving labels

Each ordered pair of points gets infinitely many rows, with the first
track on the negative integers and the second elsewhere. To move the
first point to the second, exchange the distinguished track with cell
zero of one such row and then shift the row to restore it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TrackSpace

variable {X : Type} [TopologicalSpace X] [CompactSpace X]

/-- The distinguished track and the array of spare tracks. -/
abbrev Arena (X : Type) [TopologicalSpace X] [CompactSpace X] :=
  Track C(X, ℝ) × (X × X × ℕ → ℤ → Track C(X, ℝ))

/-- Standard layout of the array. -/
def row (i : X × X × ℕ) (k : ℤ) : Track C(X, ℝ) :=
  if k < 0 then label i.1 else label i.2.1

/-- Realization of a point in the enlarged space. -/
def place (x : X) : Arena X := (label x, row)

theorem continuous_place : Continuous (place (X := X)) :=
  continuous_label.prodMk continuous_const

theorem injective_place [T2Space X] : Function.Injective (place (X := X)) :=
  fun _ _ h ↦ injective_label (congrArg Prod.fst h)

variable (a : Test C(X, ℝ)) (i : X × X × ℕ)

open scoped Classical in
/-- Exchange the distinguished track with the track at cell zero of row i. -/
def exchange (p : Arena X) : Arena X :=
  let v := a.flip (p.1, p.2 i 0)
  (v.1, fun j k ↦ if j = i ∧ k = 0 then v.2 else p.2 j k)

theorem continuous_exchange : Continuous (exchange a i) := by
  have hc : Continuous fun p : Arena X ↦ a.flip (p.1, p.2 i 0) :=
    a.continuous_flip.comp (continuous_fst.prodMk (by fun_prop))
  refine hc.fst.prodMk (continuous_pi fun j ↦ continuous_pi fun k ↦ ?_)
  by_cases h : j = i ∧ k = 0
  · simpa [h] using hc.snd
  · simp only [h, ↓reduceIte]
    fun_prop

theorem exchange_twice (p : Arena X) : exchange a i (exchange a i p) = p := by
  have he := a.flip_twice (p.1, p.2 i 0)
  refine Prod.ext ?_ ?_
  · simp [exchange, he]
  · funext j k
    by_cases h : j = i ∧ k = 0
    · obtain ⟨rfl, rfl⟩ := h
      simp [exchange, he]
    · simp [exchange, h]

/-- The controlled exchange as a homeomorphism. -/
def toggle : Arena X ≃ₜ Arena X where
  toFun := exchange a i
  invFun := exchange a i
  left_inv := exchange_twice a i
  right_inv := exchange_twice a i
  continuous_toFun := continuous_exchange a i
  continuous_invFun := continuous_exchange a i

open scoped Classical in
/-- Shift one row to the left. -/
def shift : Arena X ≃ₜ Arena X where
  toFun p := (p.1, fun j k ↦ p.2 j (if j = i then k + 1 else k))
  invFun p := (p.1, fun j k ↦ p.2 j (if j = i then k - 1 else k))
  left_inv p := Prod.ext rfl (by funext j k; by_cases h : j = i <;> simp [h])
  right_inv p := Prod.ext rfl (by funext j k; by_cases h : j = i <;> simp [h])
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- Move one distinguished track to another. -/
def transfer : Arena X ≃ₜ Arena X := shift i * toggle a i

theorem transfer_place (x y : X) (n : ℕ)
    (h : ∀ f ∈ a.sample, |f x - f y| ≤ a.tol) :
    transfer a (x, y, n) (place x) = place y := by
  classical
  have he : a.flip (label x, label y) = (label y, label x) := by
    apply a.flip_full
    intro f hf t
    simp only [label_val, ← mul_sub, abs_mul, abs_of_nonneg t.property.1]
    exact (mul_le_of_le_one_left (abs_nonneg _) t.property.2).trans (h f hf)
  change shift (x, y, n) (exchange a (x, y, n) (place x)) = place y
  refine Prod.ext ?_ ?_
  · simp [exchange, place, row, shift, he]
  · funext j k
    by_cases hj : j = (x, y, n)
    · subst j
      change (exchange a (x, y, n) (place x)).2 (x, y, n)
        (if (x, y, n) = (x, y, n) then k + 1 else k) = row (x, y, n) k
      simp only [↓reduceIte, exchange, place, row, lt_self_iff_false, he, true_and]
      split_ifs <;> first | rfl | omega
    · simp [shift, exchange, place, hj]

end TopologyByExample.OpenProblems.Resolved.TrackSpace
