/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Theorems.PolishSpacesPseudoArcValues
import TopologyByExample.Theorems.Consolidated.Sweep30Part04

/-!
# Finite powers of the pseudo-arc

The square is a retract of the countable power. Taking a disjoint sum over
all positive finite powers gives unbounded dimension with no nonconstant paths.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace
open TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Resolved.FinitePseudoArcPowers

open Solutions.Sweep30F1Witnesses Solutions.Sweep30F1Toolkit

/-- TBE-OP-11596. The countable disjoint sum of positive finite powers. -/
public theorem op11596 : FrontierMined.PolishObstructionRowMUA11596 := by
  refine ⟨SigmaPA, inferInstance, sigmaPA_completelyMetrizable, sigmaPA_separable,
    sigmaPA_totallyPathDisconnected, inferInstance, sigmaPA_not_finiteDimensional, ?_⟩
  have : DimAtMostOneSpace PA := pseudoArc_dimAtMostOne
  have : CountableDimensionalSpace PA := dimAtMostOne_secondCountable_regular_countableDimensional
  let Y := fun n : ℕ ↦ Fin (n + 1) → PA
  apply countableDimensional_of_countable_union (S := fun n ↦ range (Sigma.mk (β := Y) n))
  · exact eq_univ_of_forall fun ⟨n, x⟩ ↦ mem_iUnion.mpr ⟨n, x, rfl⟩
  · intro n
    have : CountableDimensionalSpace (Y n) := fin_countableDimensional (n + 1)
    have h : IsEmbedding (Sigma.mk (β := Y) n) := IsOpenEmbedding.sigmaMk.isEmbedding
    exact Homeomorph.countableDimensionalSpace_of_homeomorph h.toHomeomorph

/-- TBE-OP-11619. The square inherits fixed points from the countable power. -/
public theorem op11619 : FrontierMined.PolishObstructionRowMUA11619 := by
  refine ⟨PA × PA, inferInstance, inferInstance, inferInstance, paSq_totallyPathDisconnected,
    ⟨?_⟩, inferInstance, paSq_not_dimAtMostOne, paSq_weaklyInfiniteDimensional⟩
  intro f hf
  let r := fun x : ℕ → PA ↦ (x 0, x 1)
  let s := fun p : PA × PA ↦ fun n : ℕ ↦ if n = 0 then p.1 else p.2
  have hr : Continuous r := (continuous_apply 0).prodMk (continuous_apply 1)
  have hs : Continuous s := continuous_pi fun i ↦ by
    by_cases hi : i = 0
    · simpa [s, hi] using (continuous_fst (X := PA) (Y := PA))
    · simpa [s, hi] using (continuous_snd (X := PA) (Y := PA))
  obtain ⟨x, hx⟩ := PseudoArcConstruction.countablePower_fixedPointProperty.out
    (s ∘ f ∘ r) (hs.comp (hf.comp hr))
  exact ⟨r x, congrArg r hx⟩

end TopologyByExample.OpenProblems.Resolved.FinitePseudoArcPowers
