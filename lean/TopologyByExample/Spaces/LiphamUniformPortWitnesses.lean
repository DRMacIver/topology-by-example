/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.LiphamSeparationWitnesses

/-!
# Port bouquets of the uniform metric bridge tree over normal fibres

The port bouquet of copies of the uniform metric bridge tree over a normal fibre `B` is normal,
and it is perfectly normal exactly as `B` is; it is not paracompact when `B` is not (the fibre
embeds as a closed subspace). Over `ω₁` and over Bing's example H this gives two more Lipham
spaces, both meagre in themselves, without a countable dispersion set and not first countable.

## Main declarations

* `TopologyByExample.LiphamUniformPort.normalSpace`,
  `TopologyByExample.LiphamUniformPort.perfectlyNormalSpace`: separation transfers from the fibre.
* The witnesses `UniformPortOmegaOne` and `UniformPortBing`, each with one declaration per
  property value.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.LiphamUniformPort

open PortBouquet MetricBridge LiphamBouquet

section Normal

variable (B : Type) [TopologicalSpace B]

theorem normalSpace [NormalSpace B] : NormalSpace (Over B) := by
  let := metrizableSpaceMetric (MetricBridge.Space SequentialBridge.I)
  exact LiphamBouquet.normal uFrame B

theorem perfectlyNormalSpace [PerfectlyNormalSpace B] : PerfectlyNormalSpace (Over B) := by
  let := metrizableSpaceMetric (MetricBridge.Space SequentialBridge.I)
  exact (LiphamBouquet.perfect uFrame (B := B)).1 inferInstance

theorem not_perfectlyNormalSpace (h : ¬PerfectlyNormalSpace B) :
    ¬PerfectlyNormalSpace (Over B) := fun _ ↦
  h (isClosedEmbedding_base B (port uFrame) uFrame.closed).isInducing.perfectlyNormalSpace

theorem not_paracompactSpace (h : ¬ParacompactSpace B) : ¬ParacompactSpace (Over B) := fun _ ↦
  h (isClosedEmbedding_base B (port uFrame) uFrame.closed).paracompactSpace

end Normal

/-- The port bouquet of copies of the uniform metric bridge tree over `ω₁`. -/
abbrev UniformPortOmegaOne := Over OmegaOne

/-- The port bouquet of copies of the uniform metric bridge tree over Bing's example H. -/
abbrev UniformPortBing := Over BingExampleH.Space

namespace UniformPortOmegaOne

theorem nontrivial : Nontrivial UniformPortOmegaOne := LiphamUniformPort.nontrivial _

theorem t1Space : T1Space UniformPortOmegaOne := LiphamUniformPort.t1Space _

theorem biconnectedSpace : BiconnectedSpace UniformPortOmegaOne :=
  LiphamUniformPort.biconnectedSpace _

theorem not_hasDispersionPoint : ¬HasDispersionPoint UniformPortOmegaOne :=
  LiphamUniformPort.not_hasDispersionPoint _

theorem normalSpace : NormalSpace UniformPortOmegaOne := LiphamUniformPort.normalSpace _

theorem t2Space : T2Space UniformPortOmegaOne := LiphamUniformPort.t2Space _

theorem regularSpace : RegularSpace UniformPortOmegaOne :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace UniformPortOmegaOne :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace UniformPortOmegaOne :=
  LiphamUniformPort.not_perfectlyNormalSpace _ OmegaOne.not_perfectlyNormalSpace

theorem not_paracompactSpace : ¬ParacompactSpace UniformPortOmegaOne :=
  LiphamUniformPort.not_paracompactSpace _ LiphamSharp.omegaOne_not_paracompactSpace

theorem not_firstCountableTopology : ¬FirstCountableTopology UniformPortOmegaOne :=
  LiphamUniformPort.not_firstCountableTopology _

theorem not_separableSpace : ¬SeparableSpace UniformPortOmegaOne :=
  LiphamUniformPort.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology UniformPortOmegaOne := fun _ ↦
  not_separableSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace UniformPortOmegaOne := fun _ ↦
  not_firstCountableTopology inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace UniformPortOmegaOne :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace UniformPortOmegaOne :=
  LiphamUniformPort.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace UniformPortOmegaOne := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UniformPortOmegaOne := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace UniformPortOmegaOne := LiphamUniformPort.not_baireSpace _

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet UniformPortOmegaOne :=
  LiphamUniformPort.not_hasCountableDispersionSet _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UniformPortOmegaOne :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace UniformPortOmegaOne :=
  LiphamUniformPort.not_homogeneousSpace _

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace UniformPortOmegaOne :=
  not_separable_countableDenseHomogeneous not_separableSpace

end UniformPortOmegaOne

namespace UniformPortBing

theorem nontrivial : Nontrivial UniformPortBing := LiphamUniformPort.nontrivial _

theorem t1Space : T1Space UniformPortBing := LiphamUniformPort.t1Space _

theorem biconnectedSpace : BiconnectedSpace UniformPortBing :=
  LiphamUniformPort.biconnectedSpace _

theorem not_hasDispersionPoint : ¬HasDispersionPoint UniformPortBing :=
  LiphamUniformPort.not_hasDispersionPoint _

theorem normalSpace : NormalSpace UniformPortBing := LiphamUniformPort.normalSpace _

theorem t2Space : T2Space UniformPortBing := LiphamUniformPort.t2Space _

theorem regularSpace : RegularSpace UniformPortBing :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace UniformPortBing :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem perfectlyNormalSpace : PerfectlyNormalSpace UniformPortBing :=
  LiphamUniformPort.perfectlyNormalSpace _

theorem not_paracompactSpace : ¬ParacompactSpace UniformPortBing :=
  LiphamUniformPort.not_paracompactSpace _ BingExampleH.not_paracompactSpace

theorem not_firstCountableTopology : ¬FirstCountableTopology UniformPortBing :=
  LiphamUniformPort.not_firstCountableTopology _

theorem not_separableSpace : ¬SeparableSpace UniformPortBing :=
  LiphamUniformPort.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology UniformPortBing := fun _ ↦
  not_separableSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace UniformPortBing := fun _ ↦
  not_firstCountableTopology inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace UniformPortBing :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace UniformPortBing := LiphamUniformPort.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace UniformPortBing := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UniformPortBing := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace UniformPortBing := LiphamUniformPort.not_baireSpace _

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet UniformPortBing :=
  LiphamUniformPort.not_hasCountableDispersionSet _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UniformPortBing :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace UniformPortBing :=
  LiphamUniformPort.not_homogeneousSpace _

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace UniformPortBing :=
  not_separable_countableDenseHomogeneous not_separableSpace

end UniformPortBing

end TopologyByExample.LiphamUniformPort
