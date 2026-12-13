/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.TbeOp5608

/-!
# TBE-OP-5060: a disconnected non-metrizable space with uncountable compact-open homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x047NotCountableHomeomorphismGroupAndCompactOpeH268821`.
The witness is the Fort space `FortTwoToC.Space`, the one-point compactification of a discrete
space of cardinality $2^{\mathfrak c}$. It is compact Hausdorff, so its homeomorphism group is a
topological group in the compact-open topology (a library theorem); its homeomorphism group is
uncountable (`TbeOp5608.disproved`); it is not connected, since a point of the discrete part is
clopen; and it is not metrizable, since a compact metrizable space is second countable, hence of
weight at most $\mathfrak c$, which fails here (library facts).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5060

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5060 holds, witnessed by the Fort space on a set of cardinality `2 ^ 𝔠`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x047NotCountableHomeomorphismGroupAndCompactOpeH268821 := by
  refine ⟨FortTwoToC.Space, inferInstance, HomeoGroups.compact_t2_compactOpenHomeoGroup,
    fun h ↦ ?_, TbeOp5608.disproved, fun h ↦ ?_, inferInstance⟩
  · let y : WithDiscreteTopology (Set ℝ) := (WithTopology.equiv (Set ℝ) ⊥).symm ∅
    have hopen : IsOpen ({OnePoint.some y} : Set FortTwoToC.Space) := by
      have := (OnePoint.isOpen_image_coe (s := {y})).2 (isOpen_discrete _)
      simpa [Set.image_singleton] using this
    rcases isClopen_iff.1 ⟨isClosed_singleton, hopen⟩ with h0 | h1
    · exact (Set.singleton_nonempty _).ne_empty h0
    · have : (OnePoint.infty : FortTwoToC.Space) ∈ ({OnePoint.some y} : Set FortTwoToC.Space) :=
        h1 ▸ Set.mem_univ _
      exact OnePoint.infty_ne_coe y this
  · let := TopologicalSpace.metrizableSpaceMetric FortTwoToC.Space
    exact FortTwoToC.not_weightAtMostContinuum
      CompactHausdorff.secondCountable_weightAtMostContinuum

end TopologyByExample.OpenProblems.Solutions.TbeOp5060
