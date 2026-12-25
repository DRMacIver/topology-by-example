/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.ReadReal
public import TopologyByExample.Forcing.Cichon.Diagram.NullCodes
public import TopologyByExample.Forcing.Cichon.Bookkeeping.Coin

/-!
# Reading localization and null membership at points

All tests in these two relations use countable joins and meets. A point
preserving the designated operations evaluates the relation on names just
as it would on ordinary Baire and Cantor reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Filter hiding map_inf map_bot map_top

namespace TopologyByExample.Forcing

open Preparation Preparation.Random

namespace Cichon

/-- The bits of the Cantor real read from a Baire real. -/
def bits (x : ℕ → ℕ) : Bits := fun n ↦ decide (x n ≠ 0)

/-- Membership in the limsup of the indicated small clopens. -/
def Visits (x : ℕ → ℕ) (y : Bits) : Prop :=
  ∀ N : ℕ, ∃ n ≥ N, y ∈ region (piece n (x n)).val

/-- The first real is eventually in the slalom coded by the second. -/
def Localized (x y : ℕ → ℕ) : Prop :=
  ∃ N : ℕ, ∀ n ≥ N, x n ∈ (slalom n (y n)).val

end Cichon

namespace Point

open Cichon

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem eventually_test (r : ℕ → ℕ → Prop) (x y : NatName B) :
    ∀ᶠ w in evaluations B, w (NatName.test r x y) ↔ r (read w x) (read w y) := by
  have h : ∀ᶠ w in evaluations B, ∀ i j, w (⨆ _ : r i j, x.val i ⊓ y.val j) ↔
      ∃ _ : r i j, w (x.val i ⊓ y.val j) :=
    eventually_countable_forall.mpr fun _ ↦ eventually_countable_forall.mpr fun _ ↦
      eventually_iSup _
  filter_upwards [eventually_iSup₂ (fun i j ↦ ⨆ _ : r i j, x.val i ⊓ y.val j),
    h, eventually_read x, eventually_read y] with w hw h' hx hy
  unfold NatName.test
  rw [hw]
  constructor
  · rintro ⟨i, j, hij⟩
    obtain ⟨hr, hh⟩ := (h' i j).mp hij
    rw [map_inf] at hh
    rw [(hx i).mp hh.1, (hy j).mp hh.2]
    exact hr
  · intro hr
    refine ⟨_, _, (h' _ _).mpr ⟨hr, ?_⟩⟩
    rw [map_inf]
    exact ⟨(hx _).mpr rfl, (hy _).mpr rfl⟩

theorem eventually_localized (x y : RealName B) :
    ∀ᶠ w in evaluations B, w (rel 0 x y) ↔ Localized (real w x) (real w y) := by
  let f (n : ℕ) := NatName.test (fun k j ↦ k ∈ (slalom n j).val) (x n) (y n)
  filter_upwards [eventually_iSup (fun N ↦ ⨅ n ≥ N, f n),
    eventually_countable_forall.mpr (fun N ↦ eventually_iInf₂ (fun n (_ : n ≥ N) ↦ f n)),
    eventually_countable_forall.mpr (fun n ↦ eventually_test
      (fun k j ↦ k ∈ (slalom n j).val) (x n) (y n))] with w hw hw' he
  exact hw.trans (exists_congr fun N ↦ (hw' N).trans
    (forall_congr' fun n ↦ forall_congr' fun _ ↦ he n))

theorem eventually_bit (y : RealName B) (j : ℕ) (b : Bool) :
    ∀ᶠ w in evaluations B, w (bitValue y j b) ↔ bits (real w y) j = b := by
  filter_upwards [eventually_read (y j)] with w hw
  cases b <;> by_cases h : read w (y j) = 0 <;>
    simp [bitValue, bits, real, map_compl', hw 0, h]

theorem eventually_clopen (y : RealName B) (c : ClopenPiece) :
    ∀ᶠ w in evaluations B, w (clopenValue y c) ↔ bits (real w y) ∈ region c := by
  let f (a : Fin c.1 → Bool) (j : Fin c.1) := bitValue y j (a j)
  filter_upwards [eventually_iSup₂ (fun a (_ : a ∈ c.2) ↦ ⨅ j, f a j),
    eventually_countable_forall.mpr (fun a ↦ eventually_iInf (f a)),
    eventually_countable_forall.mpr (fun j : Fin c.1 ↦
      eventually_countable_forall.mpr (fun b ↦ eventually_bit y j b))] with w hw hi hb
  change w (⨆ a ∈ c.2, ⨅ j, f a j) ↔ (fun j : Fin c.1 ↦ bits (real w y) j) ∈ c.2
  rw [hw]
  constructor
  · rintro ⟨a, ha, hh⟩
    have he : (fun j : Fin c.1 ↦ bits (real w y) j) = a :=
      funext fun j ↦ (hb j (a j)).mp ((hi a).mp hh j)
    rw [he]
    exact ha
  · intro h
    exact ⟨_, h, (hi _).mpr fun j ↦ (hb j _).mpr rfl⟩

theorem eventually_hit (x y : RealName B) (n : ℕ) :
    ∀ᶠ w in evaluations B, w (hit x y n) ↔
      bits (real w y) ∈ region (piece n (real w x n)).val := by
  filter_upwards [eventually_iSup (fun k ↦ (x n).val k ⊓ clopenValue y (piece n k).val),
    eventually_read (x n), eventually_countable_forall.mpr fun k ↦
      eventually_clopen y (piece n k).val] with w hw hx hy
  rw [hit, hw]
  constructor
  · rintro ⟨k, hk⟩
    rw [map_inf] at hk
    rw [show real w x n = k from (hx k).mp hk.1]
    exact (hy k).mp hk.2
  · intro h
    refine ⟨real w x n, ?_⟩
    rw [map_inf]
    exact ⟨(hx _).mpr rfl, (hy _).mpr h⟩

theorem eventually_visits (x y : RealName B) :
    ∀ᶠ w in evaluations B, w (nullSet x y) ↔ Visits (real w x) (bits (real w y)) := by
  filter_upwards [eventually_iInf (fun N ↦ ⨆ n ≥ N, hit x y n),
    eventually_countable_forall.mpr (fun N ↦ eventually_iSup₂ (fun n (_ : n ≥ N) ↦ hit x y n)),
    eventually_countable_forall.mpr (eventually_hit x y)] with w hw hw' he
  rw [nullSet_eq]
  exact hw.trans (forall_congr' fun N ↦ (hw' N).trans
    (exists_congr fun n ↦ exists_prop.trans (and_congr_right fun _ ↦ he n)))

end Point

end TopologyByExample.Forcing
