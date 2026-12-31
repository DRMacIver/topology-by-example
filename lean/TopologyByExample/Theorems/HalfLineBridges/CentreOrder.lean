/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.CentreWindows
public import Mathlib.Order.Extension.Well

/-!
# An order of attachment for all centres

Linearly extend the well-founded dependency relation. Each centre chart
adds exactly one point to the region that has already been covered.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} (T : Layout X)

/-- Centres in the order of attachment. -/
def Stage (_T : Layout X) := X

/-- The index of a centre. -/
def stage : X ≃ Stage T := Equiv.refl _

instance : LinearOrder (Stage T) := @WellFounded.wellOrderExtension X T.lower T.wf

instance : WellFoundedLT (Stage T) :=
  @WellFounded.wellOrderExtension.wellFounded_lt X T.lower T.wf

theorem earlier {x y : X} (h : T.lower y x) : stage T y < stage T x := by
  have : WellFounded T.lower := T.wf
  exact Prod.Lex.left _ _ (WellFounded.rank_lt_of_rel h)

theorem index (x : X) (k : ℕ) {y : X} (hy : y ∈ T.K x k) : stage T y ≤ stage T x := by
  induction x using T.wf.induction generalizing k with
  | h x ih =>
    by_cases h : x ∈ T.leaf
    · rw [T.single x h, mem_singleton_iff] at hy
      rw [hy]
    rcases (T.tail x h k y).mp hy with he | ⟨n, -, hn⟩
    · rw [he]
    exact (ih _ (T.earlier x h n) _ hn).trans (earlier T (T.earlier x h n)).le

variable [Countable T.leaf]

theorem occurs {x y : X} (h : embed T y ∈ (centre T x).body.set) :
    stage T y ≤ stage T x := by
  obtain ⟨t, ht, he⟩ := h
  exact index T x 0 (((supply T).tiles x 0).trace y |>.mp
    ⟨t, Ioo_subset_Icc_self ht, he⟩)

theorem earlier_part (i : Stage T) (y : Space T)
    (hy : y ∈ (centre T ((stage T).symm i)).body.set) :
    (y ∈ (range (embed T))ᶜ ∨ ∃ j < i, y ∈ (centre T ((stage T).symm j)).body.set) ↔
      y ≠ embed T ((stage T).symm i) := by
  obtain ⟨x, rfl⟩ := (stage T).surjective i
  rw [Equiv.symm_apply_apply] at hy ⊢
  constructor
  · rintro (h | ⟨j, hj, hm⟩) rfl
    · exact h (mem_range_self x)
    have hh := occurs T hm
    rw [Equiv.apply_symm_apply] at hh
    exact hj.not_ge hh
  intro hn
  by_cases h : y ∈ range (embed T)
  · obtain ⟨z, rfl⟩ := h
    have he : z ≠ x := fun he ↦ hn (congrArg _ he)
    refine Or.inr ⟨stage T z, lt_of_le_of_ne (occurs T hy) ((stage T).injective.ne he), ?_⟩
    rw [Equiv.symm_apply_apply]
    exact centre_mem T z
  exact Or.inl h

/-- Complete the cover by adding centre charts in order. -/
def centres : Growth (root T).set (Stage T) (range (embed T))ᶜ univ where
  step i := centre T ((stage T).symm i)
  done y := by
    refine ⟨fun _ ↦ ?_, fun _ ↦ mem_univ _⟩
    by_cases h : y ∈ range (embed T)
    · obtain ⟨x, rfl⟩ := h
      exact Or.inr ⟨stage T x, by rw [Equiv.symm_apply_apply]; exact centre_mem T x⟩
    exact Or.inl h
  overlap i y hy := (earlier_part T i y hy).trans (centre_sides T _ hy)

end Bands

end TopologyByExample.HalfLineBridges
