/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Profile.Count
public import TopologyByExample.Theorems.Transversal.Profile.ZFC
public import TopologyByExample.Theorems.Transversal.Analytic
public import TopologyByExample.Spaces.AlphaTreeCodes
public import TopologyByExample.Spaces.PairAlphaSlice
import all TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Eight joint profiles in ZFC

The tree gives the upper choice of the full dichotomy at the
third gap. The labelled slice and the tagged levels give the lower
choice at the fourth. Together with the fan and stars this leaves
only three of the eleven profiles outside the unconditional list.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Alpha.Transversal.Profile

/-- Analyticity of the topology on the tree supplies the missing dichotomy. -/
theorem tree_full : FullTransversalDichotomy Tree.Point :=
  full_of_analytic_subspaces fun f _ ↦ Tree.analytic_openCodes f

/-- The third gap with the full dichotomy and hence both dichotomies. -/
theorem tree : Possible (fun k ↦ Kind.three.index ≤ k.index) True True := by
  obtain ⟨X, t, x, ht, hf, hp⟩ := global_point Tree.Point
  refine ⟨X, t, x, fun k ↦ (ht k).trans ⟨fun h ↦ ?_, Tree.positive.weaken⟩,
    iff_true_intro (hf.mpr tree_full),
    iff_true_intro (hp.mpr (space_three_iff_four_partial.mp Tree.positive).2)⟩
  by_contra he
  refine Tree.negative (h.weaken ?_)
  cases k <;> simp only [Kind.index] at he ⊢ <;> omega

/-- The fourth gap with neither dichotomy. -/
theorem slice : Possible (fun k ↦ Kind.four.index ≤ k.index) False False := by
  obtain ⟨X, t, x, ht, hf, hp⟩ := global_point Slice.Point
  have hn : ¬PartialTransversalDichotomy Slice.Point :=
    fun h ↦ Slice.not_three (space_three_iff_four_partial.mpr ⟨Slice.four, h⟩)
  have he : Possible (fun k ↦ Kind.four.index ≤ k.index)
      (FullTransversalDichotomy Slice.Point) False := by
    refine ⟨X, t, x, fun k ↦ (ht k).trans ⟨fun h ↦ ?_, Slice.four.weaken⟩,
      hf, iff_false_intro (mt hp.mp hn)⟩
    by_contra h
    refine Slice.not_three (‹Space k Slice.Point›.weaken ?_)
    cases k <;> simp only [Kind.index] at h ⊢ <;> omega
  exact he.drop_full (by decide)

/-- The unconditional cases among the compatible assignments. -/
theorem basic {P : Kind → Prop} {A B : Prop} (hc : Compatible P A B)
    (h₂₁ : P .two → P .one) (h₄₃ : P .four → A → P .three) :
    Possible P A B := by
  by_cases h₂ : P .two
  · have he (k : Kind) := hc.1 .one k (by cases k <;> decide) (h₂₁ h₂)
    let y : PUnit.{1} := ⟨⟩
    have hy (k : Kind) : Selects k y := selects_of_countable (by infer_instance)
    exact ⟨_, _, y, fun k ↦ iff_of_true (hy k) (he k),
      iff_of_true (half_iff_two_full.mp (hy .half)).2 (hc.2.1.mp (he .half)).2,
      iff_of_true (three_iff_four_partial.mp (hy .three)).2 (hc.2.2.mp (he .three)).2⟩
  by_cases h₃ : P .three
  · have he (k) : P k ↔ Kind.three.index ≤ k.index := by
      refine ⟨fun hk ↦ ?_, fun hi ↦ hc.1 .three k hi h₃⟩
      by_contra hn
      refine h₂ (hc.1 k .two ?_ hk)
      cases k <;> simp only [Kind.index] at hn ⊢ <;> omega
    rw [funext fun k ↦ propext (he k), propext (iff_true_intro (hc.2.2.mp h₃).2)]
    by_cases ha : A
    · rw [propext (iff_true_intro ha)]
      exact tree
    rw [propext (iff_false_intro ha)]
    exact levels
  by_cases h₄ : P .four
  · have he (k) : P k ↔ Kind.four.index ≤ k.index := by
      refine ⟨fun hk ↦ ?_, fun hi ↦ hc.1 .four k hi h₄⟩
      by_contra hn
      refine h₃ (hc.1 k .three ?_ hk)
      cases k <;> simp only [Kind.index] at hn ⊢ <;> omega
    have hn : ¬B := fun hb ↦ h₃ (hc.2.2.mpr ⟨h₄, hb⟩)
    rw [funext fun k ↦ propext (he k), propext (iff_false_intro (mt (h₄₃ h₄) h₃)),
      propext (iff_false_intro hn)]
    exact slice
  have hn (k : Kind) : ¬P k := fun hk ↦ h₄ (hc.1 k .four (by cases k <;> decide) hk)
  rw [funext fun k ↦ propext (iff_false_intro (hn k))]
  exact empty A B

/-- Omit the first two gaps and the case of the fourth gap with full. -/
def unconditional : Finset Bits :=
  allowed.filter fun s ↦ (s.2.2.1 → s.1) ∧ (s.2.2.2.2.1 → s.2.2.2.2.2.1 → s.2.2.2.1)

theorem card_unconditional : unconditional.card = 8 := by decide

theorem mem_unconditional {s : Bits} (h : s ∈ unconditional) :
    Possible (alpha s) (full s) (partialDichotomy s) := by
  rw [unconditional, Finset.mem_filter] at h
  obtain ⟨ha, ht, hf⟩ := h
  exact basic ((mem_allowed s).mp ha) ht hf

end TopologyByExample.Alpha.Transversal.Profile
