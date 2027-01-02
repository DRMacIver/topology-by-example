/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Profile.Gaps
public import TopologyByExample.Theorems.Transversal.Profile.Count
public import TopologyByExample.Theorems.AlphaTriple.Exact
import all TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Exact joint spectrum of the α-properties and transversal dichotomies

Under 𝔭 = 𝔠 the formal rules are complete. They give exactly eleven
profiles, each realized in two small classes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.Alpha.Transversal.Profile

open CardinalCharacteristics
open scoped Cardinal

variable {P : Kind → Prop} {A B : Prop}

private theorem upper (h : pseudoIntersectionNumber = 𝔠)
    (hc : Compatible P A B) (h₂ : P .two) : Possible P A B := by
  obtain ⟨I, J, K, hn, hs⟩ := Triple.profile_triple hc.1
  obtain ⟨X, t, x, -, he⟩ := (Triple.exact_iff h I J K P).mpr
    ⟨hc.1, hn, fun k ↦ (hs k).mpr⟩
  have h₃ := hc.1 .two .three (by decide) h₂
  have hf : FullAt x ↔ A := by
    have ha := half_iff_two_full (x := x)
    rw [he .half, he .two, hc.2.1, and_iff_right h₂, and_iff_right h₂] at ha
    exact ha.symm
  exact ⟨X, t, x, he, hf, iff_of_true (three_iff_four_partial.mp ((he .three).mpr h₃)).2
    (hc.2.2.mp h₃).2⟩

/-- No extra restrictions on the truth values are necessary. -/
theorem possible_iff (h : pseudoIntersectionNumber = 𝔠) :
    Possible P A B ↔ Compatible P A B := by
  refine ⟨Possible.compatible, fun hc ↦ ?_⟩
  by_cases h₂ : P .two
  · exact upper h hc h₂
  by_cases h₃ : P .three
  · have he (k) : P k ↔ Kind.three.index ≤ k.index := by
      refine ⟨fun hk ↦ ?_, fun hi ↦ hc.1 .three k hi h₃⟩
      by_contra hn
      refine h₂ (hc.1 k .two ?_ hk)
      cases k <;> simp only [Kind.index] at hn ⊢ <;> omega
    rw [funext fun k ↦ propext (he k), propext (iff_true_intro (hc.2.2.mp h₃).2)]
    exact third h A
  by_cases h₄ : P .four
  · have he (k) : P k ↔ Kind.four.index ≤ k.index := by
      refine ⟨fun hk ↦ ?_, fun hi ↦ hc.1 .four k hi h₄⟩
      by_contra hn
      refine h₃ (hc.1 k .three ?_ hk)
      cases k <;> simp only [Kind.index] at hn ⊢ <;> omega
    have hn : ¬B := fun hb ↦ h₃ (hc.2.2.mpr ⟨h₄, hb⟩)
    rw [funext fun k ↦ propext (he k), propext (iff_false_intro hn)]
    exact fourth h A
  have hn (k : Kind) : ¬P k := fun hk ↦ h₄ (hc.1 k .four (by cases k <;> decide) hk)
  rw [funext fun k ↦ propext (iff_false_intro (hn k))]
  exact empty A B

/-- A countably infinite Hausdorff Fréchet–Urysohn space with a single
nonisolated point and a symmetrizable witness both realize each profile. -/
theorem models (h : pseudoIntersectionNumber = 𝔠) (hc : Compatible P A B) :
    (∃ t : TopologicalSpace ℕ, @T2Space ℕ t ∧ @FrechetUrysohnSpace ℕ t ∧
      @AlmostDiscreteSpace ℕ t ∧ (∀ k, @Space k ℕ t ↔ P k) ∧
      (@FullTransversalDichotomy ℕ t ↔ A) ∧ (@PartialTransversalDichotomy ℕ t ↔ B)) ∧
    ∃ (Y : Type) (_ : TopologicalSpace Y), SymmetricWitness Y ∧
      (∀ k, Space k Y ↔ P k) ∧ (FullTransversalDichotomy Y ↔ A) ∧
      (PartialTransversalDichotomy Y ↔ B) :=
  ⟨((possible_iff h).mpr hc).almostDiscrete, ((possible_iff h).mpr hc).symmetric⟩

/-- Precisely eleven seven-bit assignments are realized. -/
theorem eleven (h : pseudoIntersectionNumber = 𝔠) :
    ∃ S : Finset Bits, S.card = 11 ∧
      ∀ s, s ∈ S ↔ Possible (alpha s) (full s) (partialDichotomy s) :=
  ⟨allowed, card_allowed, fun s ↦ (mem_allowed s).trans (possible_iff h).symm⟩

end TopologyByExample.Alpha.Transversal.Profile
