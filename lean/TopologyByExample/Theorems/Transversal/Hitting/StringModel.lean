/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Comparison
public import TopologyByExample.Forcing.Nonmeagre.Certificate
public import TopologyByExample.Theorems.Transversal.Profile.Models
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Ten profiles with either value of the bounding number

The same joint spectrum follows from two incompatible hypotheses.
In the Cohen case the bounding number is strictly below the continuum.
The splitting and hitting assertions of the string iteration give the
same spectrum with the bounding number equal to the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

open Forcing

/-- The bounding number and the continuum both have the value ℵ₂. -/
theorem StringPrinciples.bounding (h : StringPrinciples) : boundingNumber = 𝔠 := by
  have h₂ : (ℵ_ 2 : Cardinal.{0}) = Order.succ ℵ₁ := by rw [succ_aleph, one_add_one_eq_two]
  exact boundingNumber_le_continuum.antisymm
    ((h.2.2.1.trans h₂).le.trans (Order.succ_le_of_lt h.2.2.2.1))

/-- Ordinary hitting subfamilies of size below 𝔟 exist for all nonmeagre families
and fail to exist for some ω-hitting family. -/
theorem StringPrinciples.separation (h : StringPrinciples) :
    NonmeagreHittingBelowBounding ∧ ¬ HittingBelowBounding := by
  refine ⟨h.1.below h.2.2.2.1, fun hh ↦ h.2.1 (fun I hi hω ↦ ?_)⟩
  obtain ⟨G, hg, hc, he⟩ := hh I hi hω
  have h₂ : (ℵ_ 2 : Cardinal.{0}) = Order.succ ℵ₁ := by rw [succ_aleph, one_add_one_eq_two]
  rw [h.bounding, h.2.2.1, h₂] at hc
  exact ⟨G, hg, Order.lt_succ_iff.mp hc, he⟩

/-- Each of the five assertions has the same model as the others. -/
theorem StringPrinciples.consistent : Nonempty (ConsistentWithZFC StringPrinciples) :=
  Nonmeagre.consistent

/-- The first universal implication holds while the second fails. -/
theorem StringPrinciples.implications (h : StringPrinciples) :
    (∀ (X : Type) [TopologicalSpace X], Space .half X → Space .one X) ∧
    ¬(∀ (X : Type) [TopologicalSpace X], Space .two X → Space .one X) :=
  ⟨fun _ _ ↦ one_of_half_of_nonmeagre h.separation.1,
    mt (hittingBelowBounding_iff h.bounding).mpr h.separation.2⟩

/-- The second gap still has a countable witness under these assumptions. -/
theorem StringPrinciples.example_two (h : StringPrinciples) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Space .two X ∧ ¬ Space .half X := by
  obtain ⟨X, t, hc, h₂, h₁⟩ :=
    exists_two_not_one_of_not_hittingBelowBounding h.bounding h.separation.2
  exact ⟨X, t, hc, h₂, mt (h.implications.1 X) h₁⟩

namespace Transversal.Profile

/-- A purely combinatorial characterisation of the lower extreme when 𝔟 = 𝔠. -/
theorem nine_iff_hitting (hbc : boundingNumber = 𝔠) :
    spectrum.card = 9 ↔ HittingBelowBounding :=
  nine_iff.trans (hittingBelowBounding_iff hbc).symm

/-- The count and the exact set of profiles from the two subfamily principles. -/
theorem ten_strings (h : StringPrinciples) : spectrum = ten ∧ spectrum.card = 10 :=
  let h₁₀ := ten_iff.mpr h.implications
  ⟨spectrum_eq_ten h₁₀, h₁₀⟩

/-- Joint consistency certificates for the respective hypotheses are separate
from the implications in the ambient universe. -/
theorem ten_both :
    (Nonempty (ConsistentWithZFC SetTheory.CohenRowTraces.Hypothesis) ∧
      (SetTheory.CohenRowTraces.Hypothesis → boundingNumber = ℵ₁ ∧
        (𝔠 : Cardinal.{0}) = ℵ_ 2 ∧ spectrum = ten ∧ spectrum.card = 10)) ∧
    (Nonempty (ConsistentWithZFC StringPrinciples) ∧
      (StringPrinciples → boundingNumber = 𝔠 ∧ (𝔠 : Cardinal.{0}) = ℵ_ 2 ∧
        spectrum = ten ∧ spectrum.card = 10)) :=
  ⟨⟨cases.2.1.1, fun h ↦ ⟨h.bounding, h.continuum, ten_cohen h⟩⟩,
    ⟨StringPrinciples.consistent, fun h ↦ ⟨h.bounding, h.2.2.1, ten_strings h⟩⟩⟩

assert_standard_axioms ten_both

end Transversal.Profile

end TopologyByExample.Alpha
