/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.BitsEq
public import TopologyByExample.Forcing.Cichon.Diagram.Clopens

/-!
# A null code for each singleton

Use the clopen given by the first n bits of the point at position n.
Visiting these cylinders infinitely often means agreeing in every bit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

open MeasureTheory Set Filter

namespace TopologyByExample.Forcing.Cichon

open Preparation Preparation.Random Point

private theorem prefix_code (n : ℕ) (v : Fin n → Bool) :
    ∃ k, region (piece n k).val = {w : Bits | (fun j : Fin n ↦ w j) = v} :=
  exists_piece n _ ((isClopen_discrete ({v} : Set (Fin n → Bool))).preimage
    (f := fun (w : Bits) (i : Fin n) ↦ w i) (continuous_pi fun i ↦ continuous_apply i.val))
    (word_measure v).le

private def singletonCode (x : Bits) (n : ℕ) : ℕ := (prefix_code n (fun j ↦ x j)).choose

private theorem visits_singletonCode (x y : Bits) : Visits (singletonCode x) y ↔ x = y := by
  constructor
  · intro h
    funext j
    obtain ⟨n, hn, hm⟩ := h (j + 1)
    rw [singletonCode, (prefix_code _ _).choose_spec] at hm
    exact (congrFun (show (fun i : Fin n ↦ y i) = (fun i : Fin n ↦ x i) from hm)
      (⟨j, hn⟩ : Fin n)).symm
  · rintro rfl n
    refine ⟨n, le_rfl, ?_⟩
    rw [singletonCode, (prefix_code _ _).choose_spec]
    rfl

variable {B : Type u} [CompleteBooleanAlgebra B]

private theorem readable_singletonCode (x : RealName B) (n : ℕ) :
    Readable fun w ↦ singletonCode (bits (real w x)) n := by
  let f (w : Point B) := fun j : Fin n ↦ bits (real w x) j
  have h : Readable f :=
    Readable.function fun i ↦ (readable_read (x i)).map (fun a ↦ decide (a ≠ 0))
  exact h.map (fun v ↦ (prefix_code n v).choose)

/-- Every point has a code representing precisely its singleton, condition by condition. -/
theorem nullSet_singleton_eq (x : RealName B) : ∃ z, ∀ y, nullSet z y = bitsEq x y := by
  obtain ⟨z, hz⟩ := real_name (f := fun w ↦ singletonCode (bits (real w x)))
    (readable_singletonCode x)
  refine ⟨z, fun y ↦ ?_⟩
  have h : ∀ᶠ w in evaluations B, w (nullSet z y) ↔ w (bitsEq x y) := by
    filter_upwards [hz, eventually_visits z y, eventually_bitsEq x y] with w hw hm he
    rw [hm, he, hw, visits_singletonCode]
  exact le_antisymm (le_of_eventually (h.mono fun _ hw ↦ hw.mp))
    (le_of_eventually (h.mono fun _ hw ↦ hw.mpr))

theorem nullSet_singleton (x : RealName B) : ∃ z, ∀ y, bitsEq x y ≤ nullSet z y := by
  obtain ⟨z, hz⟩ := nullSet_singleton_eq x
  exact ⟨z, fun y ↦ (hz y).ge⟩

end TopologyByExample.Forcing.Cichon
