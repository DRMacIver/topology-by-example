/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompanion.Representation
public import TopologyByExample.Theorems.AlphaProductsPowers
public import TopologyByExample.Theorems.AlphaArity.Criteria
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Multiplication by an arbitrary fixed partner

An α₁ coordinate is harmless for all four levels other than α₁.₅.
For that case the binary product formula gives the comparison when
the space being represented has a nontrivial convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Companion

variable {X K : Type} [TopologicalSpace X] [TopologicalSpace K]
  {Z : Type*} [TopologicalSpace Z] {k : Kind}

/-- All but one level admit multiplication by an α₁ space. -/
theorem prod_one (hk : k ≠ .half) (hz : Space k Z) (hx : Space .one X) :
    Space k (Z × X) := by
  cases k with
  | one => exact one_prod
  | half => exact (hk rfl).elim
  | two => exact two_prod hz (one_two hx)
  | three => exact three_prod hz (two_three (one_two hx))
  | four =>
    exact (space_iff (Homeomorph.prodComm Z X)).mpr
      (three_four_prod (two_three (one_two hx)) hz)

/-- Reflect selection along all pointwise comparisons with extra coordinates. -/
theorem of_withOne (hk : k ≠ .half) (h : ∀ z : K, WithOne z X) (hx : Space k X) :
    Space k K := by
  constructor
  intro z
  obtain ⟨E, u, f, he, hf⟩ := h z
  exact hf.selects ((prod_one hk hx he).out _)

/-- The easy direction for any property also holds with an arbitrary fixed partner. -/
theorem Represents.of_prod (h : Represents X K) (hk : Space k (Z × K)) :
    Space k (Z × X) := by
  constructor
  rintro ⟨z, x⟩
  obtain ⟨f, hf⟩ := h.into x
  exact (hf.prod z).selects (hk.out _)

/-- With a fixed partner in front, move the extra α₁ coordinate to the end. -/
theorem WithOne.prod {a : K} (h : WithOne a X) (z : Z) (hk : k ≠ .half)
    (hx : Space k (Z × X)) : Selects k (z, a) := by
  obtain ⟨E, u, f, he, hf⟩ := h
  have hu := (space_iff (Homeomorph.prodAssoc Z X E)).mp (prod_one hk hx he)
  exact (hf.prod z).selects (hu.out _)

/-- Four comparisons without a nontrivial sequence assumption. -/
theorem Represents.prod_iff (h : Represents X K) (hk : k ≠ .half) :
    Space k (Z × K) ↔ Space k (Z × X) :=
  ⟨h.of_prod, fun hx ↦ ⟨fun p ↦ (h.back p.2).prod p.1 hk hx⟩⟩

/-- All five properties, including α₁.₅, agree with any fixed partner. -/
theorem Represents.binary (h : Represents X K) (hs : HasNontrivialConvergentSequence X)
    (Z : Type*) [TopologicalSpace Z] (k : Kind) :
    Space k (Z × K) ↔ Space k (Z × X) := by
  by_cases hk : k = .half
  case neg => exact h.prod_iff hk
  subst k
  rcases isEmpty_or_nonempty Z with he | he
  · exact iff_of_true ⟨fun p ↦ isEmptyElim p.1⟩ ⟨fun p ↦ isEmptyElim p.1⟩
  obtain ⟨-, x, -⟩ := hs.out
  have : Nonempty X := ⟨x⟩
  obtain ⟨f, -⟩ := h.into x
  have : Nonempty K := ⟨f x⟩
  rw [half_prod_iff, half_prod_iff, h.profile, h.profile]
  simp only [hs, h.sequence hs, not_true_eq_false, and_false, false_or]

end TopologyByExample.Alpha.Companion
