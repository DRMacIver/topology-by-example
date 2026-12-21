/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NegativeSplit.ComparisonChain
public import TopologyByExample.Spaces.NegativeSplit.CompactTests
import TopologyByExample.Theorems.MediumCluster10MainClosures
import TopologyByExample.Theorems.OrderMoreUpper
import TopologyByExample.Theorems.SeparationMore
import Mathlib.Analysis.Real.Cardinality

/-!
# Two countably tight spaces with a topological compact-open homeomorphism group

The original spaces have opposite behaviour for compact generation
and pseudoradiality. The tags recover a well-order in either case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

namespace TaggedNegative

/-- The negative splitting space with incidence tags and a Scott chain. -/
abbrev Space := ComparisonChain.Space NegativeSplit.Space

/-- The natural points supply two distinct labels. -/
theorem group : CompactOpenHomeoGroup Space := by
  have : Nontrivial NegativeSplit.Space :=
    (show Function.Injective NegativeSplit.nat from fun _ _ h ↦
      SplitCompactum.principal_injective (congrArg NegativeSplit.Space.val h)).nontrivial
  exact ComparisonChain.group

/-- Countable tightness is preserved by both extensions. -/
theorem tight : CountablyTightSpace Space := ComparisonChain.tight NegativeSplit.tight

/-- The α₁ property of the original space gives α₃. -/
theorem alpha : Alpha.Space .three Space := ComparisonChain.alpha NegativeSplit.alpha

/-- A closed subspace retains the failure of pseudoradiality. -/
theorem not_pseudo : ¬RadialMore.Pseudo Space :=
  ComparisonChain.not_pseudo NegativeSplit.not_pseudo

/-- Compact generation is preserved. -/
theorem generated : CompactlyGeneratedSpace Space :=
  ComparisonChain.generated NegativeSplit.generated

/-- The original space is spectral. -/
theorem quasiSober : QuasiSober Space := by
  have := NegativeSplit.spectral
  exact ComparisonChain.quasiSober inferInstance

/-- The original space has compact intersections of compact saturated sets. -/
theorem coherent : CoherentSpace Space := by
  have := NegativeSplit.spectral
  exact ComparisonChain.coherent Spectral.coherent

/-- The cardinality is bounded by the number of sets of reals. -/
theorem size : #Space ≤ 2 ^ continuum := ComparisonChain.size NegativeSplit.size

end TaggedNegative

namespace TaggedCocountable

/-- Use the real line with a cocountable point as the original space. -/
abbrev Space := ComparisonChain.Space RealsCocountablePoint

/-- The original space has at least two points and is T₁. -/
theorem group : CompactOpenHomeoGroup Space := by
  have := RealsCocountablePoint.ofReal_injective.nontrivial
  exact ComparisonChain.group

/-- The real line with the extra point is pseudoradial. -/
theorem pseudo : RadialMore.Pseudo Space := ComparisonChain.pseudo RadialMore.pseudo_reals

/-- Countable tightness is preserved by both extensions. -/
theorem tight : CountablyTightSpace Space :=
  ComparisonChain.tight MediumCluster10.realsCocountablePoint_countablyTightSpace

/-- The α₁ property of the original space gives α₃. -/
theorem alpha : Alpha.Space .three Space := ComparisonChain.alpha Alpha.reals

/-- The original space fails the compact Hausdorff test. -/
theorem notGenerated : ¬CompactlyGeneratedSpace Space :=
  not_generated (ComparisonChain.order _)

/-- The additional strata are countable unions of zero-dimensional spaces. -/
theorem small : CountableDimensionalSpace Space := ComparisonChain.dimension dimension

/-- Generic points in the lower space suffice. -/
theorem quasiSober : QuasiSober Space :=
  ComparisonChain.quasiSober RealsCocountablePoint.sober.toQuasiSober

/-- Compact intersections pass through both extensions. -/
theorem coherent : CoherentSpace Space :=
  ComparisonChain.coherent MediumCluster10.realsCocountablePoint_coherentSpace

/-- Only one point was added to the line before applying the two extensions. -/
theorem size : #Space ≤ 2 ^ continuum := by
  apply ComparisonChain.size
  change #(Option ℝ) ≤ _
  rw [mk_option, mk_real, show continuum + 1 = continuum from continuum_add_nat 1]
  exact (cantor _).le

end TaggedCocountable

end TopologyByExample
