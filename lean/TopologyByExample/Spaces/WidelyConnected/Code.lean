/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.WidelyConnected.Cube
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Every nonempty finite projection of the folded cube is an arc

Adding the largest coordinate replaces the previous interval by the seven-segment
arc. The codes distinguish exactly the restrictions to the finite set of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.LiphamLarge

variable {ι : Type*} [LinearOrder ι]

/-- A real code for precisely the finite restrictions to `F`, including both endpoints. -/
structure Code (F : Finset ι) where
  /-- The real coordinate recording exactly the finite projection to F. -/
  value : Cube ι → ℝ
  cont : Continuous value
  mem : ∀ x, value x ∈ Icc 0 1
  lo : value (low ι) = 0
  hi : value (high ι) = 1
  onto : ∀ u ∈ Icc 0 1, ∃ x, value x = u
  eq_iff : ∀ x y, value x = value y ↔ ∀ k ∈ F, x.val k = y.val k

/-- A single coordinate already takes every value in the unit interval. -/
def Code.single (i : ι) : Code {i} where
  value x := x.val i
  cont := continuous_entry i
  mem x := (x.val i).property
  lo := rfl
  hi := rfl
  onto u hu := by
    obtain ⟨x, hx⟩ := exists_entry i ⟨u, hu⟩
    exact ⟨x, congrArg Subtype.val hx⟩
  eq_iff x y := by
    simp only [Finset.mem_singleton, forall_eq]
    exact Subtype.val_inj

namespace Code

variable {F : Finset ι} (c : Code F) {i : ι}

theorem fits (hi : ∀ k ∈ F, k < i) (x : Cube ι) : Fits (4 * (x.val i : ℝ)) (c.value x) := by
  constructor
  · intro h
    rw [← c.lo]
    exact (c.eq_iff _ _).mpr fun k hk ↦ Subtype.ext ((x.property i k (hi k hk)).1 h)
  · intro h
    rw [← c.hi]
    exact (c.eq_iff _ _).mpr fun k hk ↦ Subtype.ext ((x.property i k (hi k hk)).2 h)

private theorem lift_fits {t u : ℝ} (hu : u ∈ Icc 0 1) (h : Fits t u) :
    ∃ x : Cube ι, c.value x = u ∧ ∀ k : ι, Fits t (x.val k) := by
  by_cases h₀ : u = 0
  · subst u
    exact ⟨low ι, c.lo, fun _ ↦ h⟩
  by_cases h₁ : u = 1
  · subst u
    exact ⟨high ι, c.hi, fun _ ↦ h⟩
  obtain ⟨x, hx⟩ := c.onto u hu
  exact ⟨x, hx, fun _ ↦ ⟨fun a ↦ (h₀ (h.1 a)).elim, fun b ↦ (h₁ (h.2 b)).elim⟩⟩

theorem onto_fold (hi : ∀ k ∈ F, k < i) (v : ℝ) (hv : v ∈ Icc 0 1) :
    ∃ y : Cube ι, fold (4 * (y.val i : ℝ)) (c.value y) / 7 = v := by
  have hz : 7 * v ∈ Icc (0 : ℝ) 7 := ⟨by linarith [hv.1], by linarith [hv.2]⟩
  obtain ⟨t, ht, u, hu, h⟩ := exists_track hz
  obtain ⟨x, hx, hx'⟩ := c.lift_fits hu h.fits
  let r : unitInterval := ⟨t / 4, by constructor <;> linarith [ht.1, ht.2]⟩
  have hr : 4 * (r : ℝ) = t := by dsimp [r]; ring
  obtain ⟨y, hy, hy'⟩ := insert_entry x i r (fun k _ ↦ hr.symm ▸ hx' k)
  have he : c.value y = c.value x := (c.eq_iff y x).mpr fun k hk ↦ hy' k (hi k hk)
  exact ⟨y, by rw [hy, hr, he, hx, h.eq_fold]; ring⟩

/-- Encode the restriction to a larger finite set by appending a last coordinate. -/
def append (hi : ∀ k ∈ F, k < i) : Code (insert i F) where
  value x := fold (4 * (x.val i : ℝ)) (c.value x) / 7
  cont := (continuous_fold.comp
    ((continuous_const.mul (continuous_entry i)).prodMk c.cont)).div_const _
  mem x := by
    have hb : 4 * (x.val i : ℝ) ∈ Icc (0 : ℝ) 4 :=
      ⟨by linarith [(x.val i).property.1], by linarith [(x.val i).property.2]⟩
    have hm := fold_mem hb (c.mem x) (c.fits hi x)
    exact ⟨by linarith [hm.1], by linarith [hm.2]⟩
  lo := by simp [c.lo]
  hi := by norm_num [c.hi]
  onto := c.onto_fold hi
  eq_iff x y := by
    constructor
    · intro he
      obtain ⟨hu, hv⟩ := fold_injective (c.fits hi x) (c.fits hi y) (c.mem x) (c.mem y)
        (by linarith)
      intro k hk
      rcases Finset.mem_insert.mp hk with rfl | hk
      · exact Subtype.ext (by linarith)
      · exact (c.eq_iff _ _).mp hv k hk
    · intro h
      have he := (c.eq_iff x y).mpr fun k hk ↦ h k (Finset.mem_insert_of_mem hk)
      rw [he, h i (Finset.mem_insert_self _ _)]

end Code

theorem exists_code (F : Finset ι) (hne : F.Nonempty) : Nonempty (Code F) := by
  induction F using Finset.induction_on_max with
  | empty => simp at hne
  | insert i F hi ih =>
    rcases F.eq_empty_or_nonempty with rfl | h
    · exact ⟨Code.single i⟩
    · obtain ⟨c⟩ := ih h
      exact ⟨c.append hi⟩

/-- Choose a code for each nonempty finite projection. -/
def code (F : {F : Finset ι // F.Nonempty}) : Code F.val :=
  Classical.choice (exists_code F.val F.property)

end TopologyByExample.LiphamLarge
