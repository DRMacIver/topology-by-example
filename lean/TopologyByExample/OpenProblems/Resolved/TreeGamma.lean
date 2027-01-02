/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeHurewicz
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.RichTrees.Selection
import TopologyByExample.Theorems.AlphaBranch.Reset
import TopologyByExample.Theorems.AlphaCp.Images

/-!
# A set of reals with `S₁(Γ, Γ)` for all subspaces that is not a QN-space

Replacing infinity by zero on the image of the rich-tree example gives an unbounded
Borel map. Quasinormal convergence would bound every such map on this metrizable image.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RichTrees

open SelectionPrinciples

export TopologyByExample.RichTrees (exists_common_subset measurableSet_limit exists_selection)

/-- The example with hereditary `S₁(Γ, Γ)` in the catalogue's formulation. -/
theorem exists_selective (hCH : continuum.{0} = aleph 1) :
    ∃ X : Set ℝ, (∀ Y ⊆ X, SelectionS1 (gammaCovers Y) (gammaCovers Y)) ∧
      ∃ r : X → Point, Continuous r ∧ ∀ g : ℕ → ℕ, ∃ z, ∀ M, ∃ n ≥ M, ∃ a ≥ g n,
        r z n = (a : Letter) :=
  TopologyByExample.RichTrees.exists_selective hCH

/-- A space with a map to the sequences of letters that takes infinitely often finite values above
every function is not a QN-space. -/
theorem not_isQNSpace {X : Type} [TopologicalSpace X] {r : X → Point} (hr : Continuous r)
    (h : ∀ g : ℕ → ℕ, ∃ z, ∀ M, ∃ n ≥ M, ∃ a ≥ g n, r z n = (a : Letter)) :
    ¬SpmAndArxivSurveys.IsQNSpace X := by
  intro hQ
  have hq : QN (range r) :=
    (show QN X from hQ).image hr.rangeFactorization rangeFactorization_surjective
  obtain ⟨_, he⟩ := exists_point_embedding
  have : PerfectlyNormalSpace Point := he.isEmbedding.isInducing.perfectlyNormalSpace
  obtain ⟨f, hf, hu⟩ := Alpha.Branch.reset_unbounded
    (show Continuous (Subtype.val : range r → Point) from continuous_subtypeVal) fun g ↦ by
      obtain ⟨x, hx⟩ := h g
      exact ⟨⟨r x, mem_range_self x⟩, hx⟩
  exact hu (hq.borel_bounded f hf)

/-- Under the continuum hypothesis, not every hereditarily `S₁(Γ, Γ)` set of reals is a
QN-space. -/
theorem op2629 (hCH : continuum.{0} = aleph 1) :
    ¬SpmAndArxivSurveys.SpmHereditarilyS1GammaGammaImpliesQN := by
  intro h
  obtain ⟨X, hX, r, hr, hg⟩ := exists_selective hCH
  exact not_isQNSpace hr hg (h X hX)

end TopologyByExample.OpenProblems.Resolved.RichTrees
