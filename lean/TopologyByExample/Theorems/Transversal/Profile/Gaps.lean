/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Profile.ZFC
public import TopologyByExample.Theorems.Transversal.Fourth.Witness
public import TopologyByExample.Theorems.Transversal.Sparse.Family
public import TopologyByExample.Theorems.Transversal.Third.Model
import all TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The two lower gaps with either value of the full dichotomy

For α₃ without α₂ use a P-point. For α₄ without α₃ use an almost
disjoint family with a thinning obstruction. In either case take a
meet with the tagged levels to remove the full dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.Alpha.Transversal.Profile

open CardinalCharacteristics Timing Set Function
open scoped Cardinal

/-- The fourth gap, with strong selection on all arrays admitting full
transversals on all thinnings. -/
theorem fourth_model (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Model x ∧ Infinite X ∧
      StronglyFrechetUrysohn X ∧ FanTightness .one X ∧ ¬StrictlyFrechetUrysohn X ∧
      Space .four X ∧ ¬Space .three X ∧ FullTransversalDichotomy X ∧
      ¬PartialTransversalDichotomy X ∧
      (∀ s, Rows x s → (HasFull x s ↔ univ ∈ rowIdeal .cofinite x s)) ∧
      ∃ s, Rows x s ∧ Pairwise (Disjoint on s) ∧
        rowIdeal .cofinite x s = {I | I.Finite} ∧ rowIdeal .infinite x s = {I | I.Finite} := by
  have hb := le_antisymm boundingNumber_le_continuum
    (h.symm.le.trans pseudoIntersectionNumber_le_boundingNumber)
  obtain ⟨F, hf, -⟩ := Sparse.exists_mad hb
  exact hf.fourth_model h

private theorem either {P : Kind → Prop} {B : Prop} (h : Possible P True B) (h₂ : ¬P .two)
    (A : Prop) : Possible P A B := by
  by_cases ha : A
  · rw [propext (iff_true_intro ha)]
    exact h
  rw [propext (iff_false_intro ha)]
  exact h.drop_full h₂

/-- Both possible profiles with α₃ and failure of α₂. -/
theorem third (h : pseudoIntersectionNumber = 𝔠) (A : Prop) :
    Possible (fun k ↦ Kind.three.index ≤ k.index) A True := by
  refine either ?_ (by decide) A
  obtain ⟨X, t, x, -, hf, hs, hn⟩ := Third.exists_point h
  refine ⟨X, t, x, fun k ↦ ⟨fun hk ↦ ?_, fun hk ↦ hs.weaken hk⟩,
    iff_true_intro hf, iff_true_intro (three_iff_four_partial.mp hs).2⟩
  by_contra he
  refine hn (hk.weaken ?_)
  cases k <;> simp only [Kind.index] at he ⊢ <;> omega

/-- Both possible profiles with α₄ and failure of α₃. -/
theorem fourth (h : pseudoIntersectionNumber = 𝔠) (A : Prop) :
    Possible (fun k ↦ Kind.four.index ≤ k.index) A False := by
  obtain ⟨X, t, x, hx, -, -, -, -, h₄, hn, hf, hb, -⟩ := fourth_model h
  have hs : Selects .four x := h₄.out x
  have he : ¬Selects .three x := mt (space_iff_at hx.isolated .three).mpr hn
  have hw : Possible (fun k ↦ Kind.four.index ≤ k.index) True False := by
    refine ⟨X, t, x, fun k ↦ ⟨fun hk ↦ ?_, fun hk ↦ hs.weaken hk⟩,
      iff_true_intro (hf.out x), iff_false_intro (mt (partial_iff_at hx.isolated).mpr hb)⟩
    by_contra hh
    refine he (hk.weaken ?_)
    cases k <;> simp only [Kind.index] at hh ⊢ <;> omega
  exact either hw (by decide) A

end TopologyByExample.Alpha.Transversal.Profile
