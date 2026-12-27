/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestSquareSupport
public import TopologyByExample.Theorems.RegularDiagonal

/-!
# Continuous functions on the tips

For maps into a space with regular Gδ diagonal, countably many
columns determine the function on the tips.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set

variable (D : Data)

open Space

/-- Countably many fixed tests distinguish all the tips. -/
def CountableSeparator : Prop :=
  ∃ L : Set D.I, L.Countable ∧ ∀ x y, (∀ i ∈ L, D.label i x = D.label i y) → x = y

variable {D}

theorem SmallColumns.function_support (hc : D.SmallColumns)
    {Z : Type*} [TopologicalSpace Z] (hd : RegularGDeltaDiagonal Z)
    {f : D.Space → Z} (hf : Continuous f) :
    ∃ L : Set D.I, L.Countable ∧ ∀ x y, (∀ i ∈ L, D.label i x = D.label i y) →
      f (tip x) = f (tip y) := by
  let g (p : D.Space × D.Space) := (f p.1, f p.2)
  have hg : Continuous g := (hf.comp continuous_fst).prodMk (hf.comp continuous_snd)
  have h : IsRegularGDelta (g ⁻¹' diagonal Z) := IsRegularGDelta.preimage hd hg
  have hs : diagonal D.Space ⊆ g ⁻¹' diagonal Z := fun _ he ↦ congrArg f he
  obtain ⟨U, hu, ho, he⟩ := h
  choose! L hl ht using fun u hm ↦ hc.support (ho u hm).1 (hs.trans (ho u hm).2)
  refine ⟨⋃ u ∈ U, L u, hu.biUnion hl, fun x y hh ↦ ?_⟩
  change (tip x, tip y) ∈ g ⁻¹' diagonal Z
  rw [← he]
  exact mem_iInter₂.mpr fun u hm ↦ ht u hm x y fun i hi ↦ hh i (mem_biUnion hm hi)

theorem SmallColumns.separator (hc : D.SmallColumns) (hd : RegularGDeltaDiagonal D.Space) :
    D.CountableSeparator := by
  obtain ⟨L, hl, he⟩ := hc.function_support hd continuous_id
  exact ⟨L, hl, fun x y hh ↦ tip.inj (he x y hh)⟩

end TopologyByExample.FiniteTests.Data
