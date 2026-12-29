/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.WeakP
public import TopologyByExample.Cardinals.Inequalities
import Mathlib.Tactic

/-!
# First differences as colors of pairs

Regard subsets of an initial ordinal as binary strings. Assign to a
finite set of strings all the first differences between distinct
members. Each color can be recognized from a sufficiently long prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeakPPoints.Singular

open Set Filter Topology
open Cardinal hiding univ

variable {κ : Cardinal.{0}}

/-- A binary string of length κ. -/
abbrev Word (κ : Cardinal.{0}) := Set (Index κ)

/-- The prefix strictly below γ. -/
def cut (γ : Index κ) (a : Word κ) : Set (Iio γ) :=
  {j | j.val ∈ a}

/-- Two strings first disagree at i. -/
def Gap (a b : Word κ) (i : Index κ) : Prop :=
  ¬ (i ∈ a ↔ i ∈ b) ∧ ∀ j < i, j ∈ a ↔ j ∈ b

variable {a b c : Word κ} {i γ : Index κ}

theorem first (h : a ≠ b) : ∃ i, Gap a b i := by
  have he : {i | ¬ (i ∈ a ↔ i ∈ b)}.Nonempty := by
    by_contra hh
    exact h (Set.ext fun i ↦ of_not_not fun h ↦ hh ⟨i, h⟩)
  obtain ⟨i, hi, hm⟩ := wellFounded_lt.has_min _ he
  exact ⟨i, hi, fun j hj ↦ of_not_not fun h ↦ hm _ h hj⟩

theorem Gap.ne_prefix (h : Gap a b i) (hi : i < γ) : cut γ a ≠ cut γ b :=
  fun e ↦ h.1 (Set.ext_iff.mp e ⟨i, hi⟩)

theorem Gap.replace (h : Gap a b i) (hi : i < γ) (he : cut γ c = cut γ b) :
    Gap a c i := by
  have eq (j : Index κ) (hj : j < γ) : j ∈ c ↔ j ∈ b := Set.ext_iff.mp he ⟨j, hj⟩
  exact ⟨fun hh ↦ h.1 (hh.trans (eq _ hi)),
    fun j hj ↦ (h.2 j hj).trans (eq _ (hj.trans hi)).symm⟩

theorem finite_colors (a b : Word κ) : {i | Gap a b i}.Finite := by
  apply Set.Subsingleton.finite
  intro i hi j hj
  rcases lt_trichotomy i j with h | h | h
  · exact (hi.1 (hj.2 _ h)).elim
  · exact h
  · exact (hj.1 (hi.2 _ h)).elim

open Classical in
/-- Require all colors of the pairs in the given finite set. -/
def colors (κ : Cardinal.{0}) : Hat (Word κ) (Index κ) :=
  fun p ↦ p.biUnion fun a ↦ p.biUnion fun b ↦ (finite_colors a b).toFinset

theorem color_iff {p : Finset (Word κ)} :
    i ∈ colors κ p ↔ ∃ a ∈ p, ∃ b ∈ p, Gap a b i := by
  classical
  simp [colors]

end TopologyByExample.WeakPPoints.Singular
