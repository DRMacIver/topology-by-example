/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Spaces.ContinuumCube
import TopologyByExample.Spaces.DoubleOriginPlane

/-!
# A Lindelöf product with the double-origin plane

A countable power of the line obstructs σ-compactness, and the continuum cube
obstructs first countability while preserving the Lindelöf property.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.DoubleOriginProduct

open TopologicalSpace

private abbrev Base := DoubleOriginPlane × (ℕ → ℝ)

/-- TBE-OP-11724. The two origins retain their failure of Urysohn separation. -/
public theorem op11724 : FrontierMined.GeneralObstructionRowMUA11724 := by
  have := DoubleOriginPlane.t2Space
  have := DoubleOriginPlane.secondCountableTopology
  have := DoubleOriginPlane.pathPreconnectedSpace
  have := DoubleOriginPlane.locallyPathConnectedSpace
  have := ContinuumCube.injectivelyPathConnectedSpace
  have := ContinuumCube.locallyInjectivelyPathConnectedSpace
  have : LocallyPathConnectedSpace (ℕ → ℝ) :=
    locallyPathConnectedSpace_pi_nat_iff.mpr ⟨inferInstance, inferInstance⟩
  refine ⟨Base × ContinuumCube, inferInstance, inferInstance, fun h ↦
    DoubleOriginPlane.not_t25Space (t25Space_prod_iff.mp (t25Space_prod_iff.mp h).1).1,
    pathPreconnectedSpace_prod_iff.mpr ⟨pathPreconnectedSpace_prod_iff.mpr
      ⟨inferInstance, inferInstance⟩, inferInstance⟩,
    locallyPathConnectedSpace_prod_iff.mpr ⟨locallyPathConnectedSpace_prod_iff.mpr
      ⟨inferInstance, inferInstance⟩, inferInstance⟩,
    fun h ↦ ?_, inferInstance, fun h ↦ ?_⟩
  · have : FirstCountableTopology ContinuumCube := firstCountableTopology_of_prod_right
      (X := Base)
    exact ContinuumCube.not_seqCompactSpace inferInstance
  · have : SigmaCompactSpace Base := sigmaCompactSpace_of_surjective
      (X := Base × ContinuumCube) continuous_fst Prod.fst_surjective
    have hs : SigmaCompactSpace (ℕ → ℝ) :=
      sigmaCompactSpace_of_surjective (X := Base) continuous_snd Prod.snd_surjective
    have := sigmaCompactSpace_pi_nat_iff.mp hs
    exact noncompact_univ ℝ isCompact_univ

end TopologyByExample.OpenProblems.Resolved.DoubleOriginProduct
