/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeRecursion
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.RichTrees.Hurewicz
import TopologyByExample.OpenProblems.DefinitionBridges

/-!
# A hereditarily Hurewicz set of reals without `S₁(Γ, Γ)`

The rich-tree construction supplies countable clopen γ-covers with no γ-selection.
The same covers witness failure of selection for open covers and for countable Borel covers.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RichTrees

open SelectionPrinciples

export TopologyByExample.RichTrees
  (isClopen_value exists_point_embedding exists_code spike spike_eq_iff)
export TopologyByExample.TowerRecursion (exists_enumeration)

/-- The hereditarily Hurewicz example in the catalogue's formulation of the selection property. -/
theorem exists_hurewicz (hCH : continuum.{0} = aleph 1) :
    ∃ X : Set ℝ, (∀ Y ⊆ X, IsHurewiczSpace Y) ∧ ∃ 𝒰 : ℕ → Set (Set X),
      (∀ n, 𝒰 n ∈ gammaCovers X ∧ (𝒰 n).Countable) ∧
        ∀ U : ℕ → Set X, (∀ n, U n ∈ 𝒰 n) → ¬IsGammaCover (range U) := by
  obtain ⟨X, hX, 𝒰, h𝒰, hn⟩ := TopologyByExample.RichTrees.exists_hurewicz hCH
  exact ⟨X, fun Y hY ↦ isHurewiczSpace_iff_hurewicz.mpr (hX Y hY), 𝒰,
    fun n ↦ ⟨(h𝒰 n).1, (h𝒰 n).2.1⟩, hn⟩

/-- Under the continuum hypothesis, not every hereditarily Hurewicz set of reals is hereditarily
`S₁(Γ, Γ)`. -/
theorem op2628 (hCH : continuum.{0} = aleph 1) :
    ¬SpmAndArxivSurveys.SpmHereditarilyHurewiczImpliesHereditarilyS1GammaGamma := by
  intro h
  obtain ⟨X, hX, 𝒰, h𝒰, hn⟩ := exists_hurewicz hCH
  obtain ⟨U, hU, hγ⟩ := h X hX X subset_rfl 𝒰 fun n ↦ (h𝒰 n).1
  exact hn U hU hγ.2

/-- Under the continuum hypothesis, not every hereditarily Hurewicz set of reals satisfies
`S₁(Γ, Γ)` for Borel covers. -/
theorem op1005 (hCH : continuum.{0} = aleph 1) :
    ¬SpmAndArxivSurveys.SpmHereditarilyHurewiczImpliesQN := by
  intro h
  obtain ⟨X, hX, 𝒰, h𝒰, hn⟩ := exists_hurewicz hCH
  obtain ⟨U, hU, hγ⟩ := h X hX 𝒰 fun n ↦ ⟨(h𝒰 n).1.2, (h𝒰 n).2, fun u hu _ ho _ _ ↦
    ho u ((h𝒰 n).1.1.isOpen u hu)⟩
  exact hn U hU hγ.1

end TopologyByExample.OpenProblems.Resolved.RichTrees
