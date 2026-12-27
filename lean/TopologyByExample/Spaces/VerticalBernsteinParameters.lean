/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Tactic.LinearCombination
public import TopologyByExample.Spaces.VerticalBernsteinShear

/-!
# Choosing shear directions

Two different projections can both distinguish a point from a finite set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

namespace Shear

theorem separates {x y : V} (h : x ≠ y) : ∃ t : ℂ, form t x ≠ form t y := by
  by_contra! hn
  have h₀ : x.2.2 = y.2.2 := by simpa [form] using hn 0
  have h₁ := hn 1
  have h₂ := hn (-1)
  unfold form at h₁ h₂
  exact h (Prod.ext (by linear_combination (h₁ + h₂) / 2 - h₀)
    (Prod.ext (by linear_combination (h₁ - h₂) / 2) h₀))

theorem countable_bad {x y : V} (h : x ≠ y) : {t | form t x = form t y}.Countable := by
  obtain ⟨_, he⟩ := separates h
  exact countable_eq (f := fun t ↦ form t x) (g := fun t ↦ form t y)
    (by unfold form; fun_prop) (by unfold form; fun_prop) he

theorem parameters {x : V} {A : Finset V} (hx : x ∉ A) :
    ∃ t s : ℂ, t ≠ s ∧ weight A t x ≠ 0 ∧ weight A s x ≠ 0 := by
  let bad := ⋃ a ∈ (A : Set V), {t | form t x = form t a}
  have hc : bad.Countable :=
    A.countable_toSet.biUnion fun _ ha ↦ countable_bad (fun e ↦ hx (e.symm ▸ ha))
  have hw : ∀ t ∉ bad, weight A t x ≠ 0 :=
    fun _ ht ↦ Finset.prod_ne_zero_iff.mpr fun a ha ↦ sub_ne_zero.mpr fun he ↦
      ht (mem_biUnion ha he)
  obtain ⟨t, ht⟩ := (hc.dense_compl ℂ).nonempty
  obtain ⟨s, hs⟩ := ((hc.insert t).dense_compl ℂ).nonempty
  have hn := not_or.mp (show ¬ (s = t ∨ s ∈ bad) from hs)
  exact ⟨t, s, Ne.symm hn.1, hw t ht, hw s hn.2⟩

end Shear

end TopologyByExample.VerticalBernstein
