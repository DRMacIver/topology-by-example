/-
Copyright (c) 2026 Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman.
All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.ConcreteFusionRun
public import TopologyByExample.OpenProblems.Solutions.Wallace.FullTopology

/-!
# The full free-Abelian group theorem

This module applies the unconditional fusion construction to the generic topological results in
`Wallace.FullTopology`.  The resulting theorem has no hypotheses.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/FullTopologyMain.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
no further changes were needed; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Wallace

noncomputable section

open TriangularPreprocess
open Filter Topology

/-- The fully constructed character package on the canonical free Abelian group of rank
continuum. -/
def continuumFullSeparationPackage : SeparationPackage ContinuumIndex :=
  GlobalAssembly.separationPackage
    ConcreteFusionRun.blockSize ConcreteFusionRun.blockSize_pos
    ConcreteFusionRun.independenceBound
    ConcreteFusionRun.hasLocalSeparatingCharacters

/-- **Free-Abelian specialization of the main theorem.**  The free Abelian group of rank
continuum admits a Hausdorff
precompact countably compact group topology in which every convergent sequence is eventually
constant.  Precompactness is certified by a compatible totally bounded uniform group
structure. -/
theorem continuumFreeAbelianGroup_mainTheorem :
    FreeAbelianGroupConclusion ContinuumIndex :=
  continuumFullSeparationPackage.freeAbelianGroupConclusion

/-- The witness-level form of the free-Abelian specialization, kept as a convenient public API. -/
theorem continuumFreeAbelianGroup_mainTheorem_explicit :
    ∃ (topology : TopologicalSpace ContinuumFreeGroup)
      (uniformity : UniformSpace ContinuumFreeGroup),
      uniformity.toTopologicalSpace = topology ∧
      @IsUniformAddGroup ContinuumFreeGroup uniformity _ ∧
      @IsTopologicalAddGroup ContinuumFreeGroup topology _ ∧
      @T2Space ContinuumFreeGroup topology ∧
      @CountablyCompactSpace ContinuumFreeGroup topology ∧
      @TotallyBounded ContinuumFreeGroup uniformity Set.univ ∧
      (∀ (s : ℕ → ContinuumFreeGroup) (x : ContinuumFreeGroup),
        Tendsto s Filter.atTop (@nhds ContinuumFreeGroup topology x) →
          ∀ᶠ n in Filter.atTop, s n = x) :=
  continuumFreeAbelianGroup_mainTheorem

end

end TopologyByExample.Wallace
