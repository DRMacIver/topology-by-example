/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.Realization
public import TopologyByExample.Theorems.ProjectiveTree.Clopen

/-!
# The interval-coloured Souslin tree

Assuming CH and a binary Souslin tree, the example is a shrinking
hereditarily Lindelöf weak P-space. Its continuous images in
separable metrizable spaces are σ-compact. Even so, the two endpoint
fibres are disjoint zero sets with no clopen separator.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

open Cardinal hiding univ

variable (ht : ExistsBinarySouslinTree) (ch : 𝔠 = ℵ₁)

/-- The space of nodes with marker tails and interval colours. -/
abbrev Space := (interval ht ch).Space

/-- Each colour fibre is a zero set. -/
theorem zero_fibre (t : unitInterval) :
    ZeroSets.IsZeroSet ((interval ht ch).colour ⁻¹' {t}) := by
  let D := interval ht ch
  refine ⟨fun x ↦ (D.colour x : ℝ) - (t : ℝ),
    (continuous_subtypeVal.comp D.continuous_colour).sub continuous_const,?_⟩
  ext x
  exact sub_eq_zero.trans Subtype.val_injective.eq_iff

/-- The endpoint fibres cannot be separated by any clopen set. -/
theorem no_clopen_separator :
    ¬ ∃ U, IsClopen U ∧ (interval ht ch).colour ⁻¹' {0} ⊆ U ∧
      (interval ht ch).colour ⁻¹' {1} ⊆ Uᶜ := by
  let D := interval ht ch
  rintro ⟨U,hu,h₀,h₁⟩
  obtain ⟨x,hx⟩ := D.onto_colour 0
  obtain ⟨z,hz,he⟩ := D.presentation.clopen_projects hu ⟨x,h₀ hx⟩ 1
  exact h₁ he hz

/-- The endpoint fibres are disjoint zero sets which no clopen set separates. -/
theorem endpoint_fibres :
    Disjoint ((interval ht ch).colour ⁻¹' {0}) ((interval ht ch).colour ⁻¹' {1}) ∧
      ZeroSets.IsZeroSet ((interval ht ch).colour ⁻¹' {0}) ∧
      ZeroSets.IsZeroSet ((interval ht ch).colour ⁻¹' {1}) ∧
      ¬ ∃ U, IsClopen U ∧ (interval ht ch).colour ⁻¹' {0} ⊆ U ∧
        (interval ht ch).colour ⁻¹' {1} ⊆ Uᶜ :=
  ⟨(disjoint_singleton.mpr zero_ne_one).preimage (interval ht ch).colour,
    zero_fibre ht ch 0, zero_fibre ht ch 1, no_clopen_separator ht ch⟩

/-- No clopen base exists. -/
theorem not_zero_dimensional : ¬ ZeroDimensionalSpace (Space ht ch) :=
  (interval ht ch).presentation.not_zero_dimensional

/-- The disjoint endpoint zero sets obstruct strong zero-dimensionality. -/
theorem not_strongly_zero_dimensional : ¬ StronglyZeroDimensionalSpace (Space ht ch) := by
  intro h
  exact no_clopen_separator ht ch (h.out _ _ (zero_fibre ht ch 0) (zero_fibre ht ch 1)
    ((disjoint_singleton.mpr zero_ne_one).preimage (interval ht ch).colour))

/-- The interval-coloured tree is a shrinking, projectively σ-compact
weak P-space which fails strong zero-dimensionality. -/
theorem example_properties :
    CountableSetsClosed (Space ht ch) ∧ ProjectivelySigmaCompact (Space ht ch) ∧
      ShrinkingSpace (Space ht ch) ∧ ¬ StronglyZeroDimensionalSpace (Space ht ch) := by
  let D := interval ht ch
  exact ⟨D.countable_closed,D.projectively_sigma_compact,D.shrinking,
    not_strongly_zero_dimensional ht ch⟩

end TopologyByExample.ProjectiveTree
