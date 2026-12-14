/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Spaces.DiscreteErdosStars

/-!
# Large completely metrizable spaces with a dispersion point

The Erdős star over the discrete double power set of the reals is a biconnected,
completely metrizable space with a σ-locally finite base and no countable base; the
witnesses are `DoublePowerSetErdosStar` and `PowerSetErdosStar` from the library.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6720

open FrontierMined

/-- TBE-OP-6720. A biconnected space with a σ-locally finite base failing ccc. -/
theorem op6720 : Curated100Frontier6720 := by
  let := DoublePowerSetErdosStar.hasDispersionPoint
  exact ⟨DoublePowerSetErdosStar, inferInstance, inferInstance,
    sigmaLocallyFiniteBase_of_pseudoMetricSpace, DoublePowerSetErdosStar.not_ccc⟩

/-- TBE-OP-6723. A biconnected metrizable space with no countable base. -/
theorem op6723 : Curated100Frontier6723 := by
  let := DoublePowerSetErdosStar.hasDispersionPoint
  refine ⟨DoublePowerSetErdosStar, inferInstance, inferInstance, inferInstance, ?_⟩
  intro h
  exact DoublePowerSetErdosStar.not_weightAtMostContinuum
    CompactHausdorff.secondCountable_weightAtMostContinuum

end TopologyByExample.OpenProblems.Solutions.TbeOp6720
