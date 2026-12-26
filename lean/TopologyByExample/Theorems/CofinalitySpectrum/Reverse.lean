/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Tree

/-!
# Reversal of the value order

The same words and length order can be used whichever side of a cut has the larger
cofinality. Reversal swaps extrema and the arguments in inequalities.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

variable {B X : Type u} [LinearOrder B] [BoundedOrder B] [LinearOrder X]
  {T : Tree B X} {κ : Cardinal.{u}}

theorem reverse_comparison {Q : Entry Xᵒᵈ → Entry Xᵒᵈ → Entry Xᵒᵈ → Prop}
    (h : Comparison Q) : @Comparison X _ Q := by
  induction h with
  | le f g => exact .le g f
  | eq f g => exact .eq f g
  | and _ _ p q => exact .and p q
  | or _ _ p q => exact .or p q
  | imp _ _ p q => exact .imp p q

theorem reverse_test {P : Set (Entry Xᵒᵈ) → Prop} (h : Test P) : @Test X _ P := by
  obtain ⟨Q, hq, h⟩ := h
  exact ⟨Q, reverse_comparison hq, h⟩

/-- Reverse the value order without changing the order on lengths. -/
def Tree.reverse (T : Tree B X) : Tree B Xᵒᵈ where
  d := T.d
  infinite := T.infinite
  pred := T.pred
  node := T.node
  root := T.root
  bound := T.bound
  restrict := T.restrict
  append := T.append
  longest w hw P hp := T.longest w hw P (reverse_test hp)
  extrema w hw f g hf hg a hn := by
    obtain ⟨hl, hu⟩ := T.extrema w hw f g hf hg a hn
    exact ⟨hu, hl⟩

theorem Tree.Treetops.reverse (h : T.Treetops κ) : T.reverse.Treetops κ := h

end TopologyByExample.CofinalitySpectrum
