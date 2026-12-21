/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.Consolidated.DeepPart02
import TopologyByExample.Theorems.Consolidated.Sweep30Part02
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.Paracompactness

/-!
# Separable examples from cubes and the punctured Stone–Čech half-line

For regular spaces failure of normality excludes σ-compactness. In the last
example a compact pseudo-arc factor prevents local path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SeparableCubeExamples

open Solutions.Deep1OtherPropsSpaces Solutions.Sweep30E2Constructions

private theorem notSigma {X : Type} [TopologicalSpace X] [RegularSpace X]
    (h : ¬NormalSpace X) : ¬SigmaCompactSpace X := by
  intro hs
  have : ParacompactSpace X := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact h normalSpace_of_paracompactSpace_of_regularSpace

/-- TBE-OP-11659. The continuum cube factor precludes first countability. -/
public theorem op11659 : FrontierMined.GeneralObstructionRowMUA11659 := by
  refine ⟨CubeClosure.CubeClosureProduct, inferInstance, CubeClosure.regularSpace_product,
    CubeClosure.locallyConnectedSpace_product, ?_, CubeClosure.separableSpace_product,
    notSigma CubeClosure.not_normalSpace_product, CubeClosure.countablyCompactSpace_product⟩
  intro hf
  have : Nonempty CubeClosure.carrier := CubeClosure.dense_carrier.nonempty.to_subtype
  have : FirstCountableTopology ContinuumCube :=
    firstCountableTopology_of_prod_right (X := CubeClosure.carrier)
  exact ContinuumCube.not_seqCompactSpace inferInstance

private def topPoint : ContinuumCubePunctured :=
  ⟨fun _ ↦ 1, fun h ↦ one_ne_zero (congrFun h 0)⟩

private theorem reachTop (x : ContinuumCubePunctured) : Joined x topPoint := by
  refine ⟨⟨⟨fun t ↦ ⟨fun i ↦ max (x.val i) t, ?_⟩, ?_⟩, ?_, ?_⟩⟩
  · intro h
    apply x.property
    exact funext fun i ↦ le_antisymm ((le_max_left _ _).trans_eq (congrFun h i)) bot_le
  · exact (continuous_pi fun _ ↦ continuous_const.max continuous_id).subtype_mk _
  · exact Subtype.ext (funext fun i ↦ max_eq_left bot_le)
  · exact Subtype.ext (funext fun i ↦ max_eq_right le_top)

/-- TBE-OP-11670. The continuum cube with the origin removed. -/
public theorem op11670 : FrontierMined.GeneralObstructionRowMUA11670 :=
  ⟨ContinuumCubePunctured, inferInstance, inferInstance,
    fun _ ↦ ContinuumCubePunctured.not_normalSpace inferInstance,
    ⟨fun x y ↦ (reachTop x).trans (reachTop y).symm⟩,
    ContinuumCubePunctured.separableSpace, notSigma ContinuumCubePunctured.not_normalSpace,
    ContinuumCubePunctured.weaklyLocallyCompactSpace⟩

/-- TBE-OP-11684. Add an isolated component to the punctured continuum cube. -/
public theorem op11684 : FrontierMined.GeneralObstructionRowMUA11684 := by
  have : LocallyPathConnectedSpace ContinuumCubePunctured :=
    ContinuumCubePunctured.locallyPathConnectedSpace
  have : SeparableSpace ContinuumCubePunctured := ContinuumCubePunctured.separableSpace
  have : Nonempty ContinuumCubePunctured := ⟨topPoint⟩
  exact ⟨ContinuumCubePunctured ⊕ Unit, inferInstance, inferInstance,
    not_pathPreconnectedSpace_sum, inferInstance, inferInstance, fun h ↦
      notSigma ContinuumCubePunctured.not_normalSpace (sigmaCompactSpace_sum_iff.mp h).1,
    weaklyLocallyCompactSpace_sum_iff.mpr
      ⟨ContinuumCubePunctured.weaklyLocallyCompactSpace, inferInstance⟩⟩

/-- TBE-OP-11720. Cross the punctured Stone–Čech half-line with the pseudo-arc. -/
public theorem op11720 : FrontierMined.GeneralObstructionRowMUA11720 := by
  have : PreconnectedSpace BetaHalfLine.Punctured := BetaHalfLine.preconnectedSpace_punctured
  have : SeparableSpace BetaHalfLine.Punctured := BetaHalfLine.separableSpace_punctured
  have : CountablyCompactSpace BetaHalfLine.Punctured :=
    BetaHalfLine.countablyCompactSpace_punctured
  have : WeaklyLocallyCompactSpace BetaHalfLine.Punctured :=
    BetaHalfLine.weaklyLocallyCompactSpace_punctured
  have : Nonempty BetaHalfLine.BetaHalf := ⟨BetaHalfLine.remPt⟩
  have : Nonempty BetaHalfLine.Punctured := BetaHalfLine.dense_punctured.nonempty.to_subtype
  let X := BetaHalfLine.Punctured × PseudoArcConstruction.Space
  refine ⟨X, inferInstance, inferInstance, inferInstance, ?_, inferInstance, fun _ ↦
    BetaHalfLine.not_lindelofSpace_punctured
      (lindelofSpace_of_prod_left (Y := PseudoArcConstruction.Space)),
    countablyCompactSpace_prod_of_compact_right, inferInstance⟩
  intro hl
  have : PathPreconnectedSpace X := pathPreconnectedSpace_of_locallyPathConnectedSpace
  have : PathPreconnectedSpace PseudoArcConstruction.Space :=
    pathPreconnectedSpace_of_prod_right (X := BetaHalfLine.Punctured)
  obtain ⟨p, q, hpq⟩ := exists_pair_ne PseudoArcConstruction.Space
  exact hpq (PseudoArcConstruction.totallyPathDisconnectedSpace.eq_of_joined p q
    (PathPreconnectedSpace.joined p q))

end TopologyByExample.OpenProblems.Resolved.SeparableCubeExamples
