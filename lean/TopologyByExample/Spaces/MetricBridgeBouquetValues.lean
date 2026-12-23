/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AmalgamBouquetValues

/-!
# Laws for port bouquets of the uniform metric bridge tree

The laws for port bouquets are applied to the uniform metric bridge tree, which is metrizable,
connected and not Lindelöf, and then to the four bases Arens's square, the space of countable
ordinals, the deleted Tychonoff plank and the Tychonoff corkscrew.

## Main results

* `TopologyByExample.LiphamUniformPort.metacompactSpace_iff`,
  `TopologyByExample.LiphamUniformPort.countablyMetacompactSpace_iff`,
  `TopologyByExample.LiphamUniformPort.semiregularSpace`,
  `TopologyByExample.LiphamUniformPort.sequentialSpace`,
  `TopologyByExample.LiphamUniformPort.not_frechetUrysohnSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

namespace LiphamUniformPort

open PortBouquet MetricBridge LiphamBouquet

private theorem nontrivial_model : Nontrivial Uniform :=
  ⟨⟨_, _, fun h ↦ (SharpBouquet.secondPort uFrame).ne (Subtype.ext h)⟩⟩

private theorem neBot (x : Uniform) : (𝓝[≠] x).NeBot :=
  have := nontrivial_model
  neBot_of_preconnected x

variable (B : Type) [TopologicalSpace B]

/-- The bouquet over a nonempty base `B` is metacompact exactly when `B` is. -/
theorem metacompactSpace_iff [Nonempty B] : MetacompactSpace (Over B) ↔ MetacompactSpace B :=
  PortBouquet.metacompactSpace_iff B _ uFrame.closed

/-- The bouquet over `B` is countably metacompact exactly when `B` is. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (Over B) ↔ CountablyMetacompactSpace B :=
  PortBouquet.countablyMetacompactSpace_iff B _ uFrame.closed

/-- The bouquet over a base that is not countably paracompact is not countably paracompact. -/
theorem not_countablyParacompactSpace (h : ¬CountablyParacompactSpace B) :
    ¬CountablyParacompactSpace (Over B) :=
  PortBouquet.not_countablyParacompactSpace B _ uFrame.closed h

/-- The bouquet over a base that is not functionally Hausdorff is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace (h : ¬FunctionallyHausdorffSpace B) :
    ¬FunctionallyHausdorffSpace (Over B) :=
  PortBouquet.not_functionallyHausdorffSpace B _ uFrame.closed h

/-- The bouquet over a base that is not a Urysohn space is not a Urysohn space. -/
theorem not_t25Space (h : ¬T25Space B) : ¬T25Space (Over B) :=
  PortBouquet.not_t25Space B _ uFrame.closed h

/-- The bouquet over a sequential base is sequential. -/
theorem sequentialSpace [SequentialSpace B] : SequentialSpace (Over B) :=
  PortBouquet.sequentialSpace B _

/-- If the base is first countable and T₁ and has a point that is not isolated, the bouquet is not
a Fréchet–Urysohn space. -/
theorem not_frechetUrysohnSpace [T1Space B] [FirstCountableTopology B] (b : B)
    [(𝓝[≠] b).NeBot] : ¬FrechetUrysohnSpace (Over B) := by
  obtain ⟨u, hu⟩ := exists_seq_tendsto (𝓝[≠] b)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hu.eventually_mem self_mem_nhdsWithin)
  exact PortBouquet.not_frechetUrysohnSpace B _ uFrame.closed (neBot _)
    (((tendsto_add_atTop_iff_nat N).mpr hu).mono_right nhdsWithin_le_nhds)
    fun n ↦ hN (n + N) (Nat.le_add_left N n)

/-- Every bouquet over a nonempty base is semiregular. -/
theorem semiregularSpace [Nonempty B] : SemiregularSpace (Over B) :=
  have : ParacompactSpace Uniform := by
    let := metrizableSpaceMetric Uniform
    infer_instance
  PortBouquet.semiregularSpace B _ uFrame.closed fun _ ↦ neBot _

/-- The bouquet over a completely normal base is completely normal. -/
theorem completelyNormalSpace [CompletelyNormalSpace B] : CompletelyNormalSpace (Over B) :=
  have : CompletelyNormalSpace (B ⊕ Other (port uFrame)) := inferInstance
  PortAdjunction.completelyNormalSpace uFrame.closed

/-- No bouquet over a nonempty base is pseudocompact. -/
theorem not_pseudocompactSpace [Nonempty B] : ¬PseudocompactSpace (Over B) :=
  PortBouquet.not_pseudocompactSpace B _ fun _ ↦ by
    let := metrizableSpaceMetric Uniform
    have := compactSpace_of_pseudocompact_metacompact (X := Uniform)
    exact MetricBridge.notLindelof (A := SequentialBridge.I) inferInstance

/-- No bouquet over a nonempty base is strongly connected. -/
theorem not_stronglyConnectedSpace [Nonempty B] : ¬StronglyConnectedSpace (Over B) :=
  have := nontrivial_model
  PortBouquet.not_stronglyConnectedSpace B _
    not_stronglyConnectedSpace_of_functionallyHausdorffSpace

/-! ### Two bases -/

/-- The port bouquet of the uniform tree over the countable ordinals is not Fréchet–Urysohn. -/
theorem omegaOne_not_frechetUrysohnSpace : ¬FrechetUrysohnSpace UniformPortOmegaOne := by
  obtain ⟨x, _⟩ := AmalgamBouquetValues.omegaOne_exists_neBot
  exact not_frechetUrysohnSpace _ x

/-- The port bouquet of the uniform tree over Arens's square is not Fréchet–Urysohn. -/
theorem arens_not_frechetUrysohnSpace : ¬FrechetUrysohnSpace UniformPortArens := by
  obtain ⟨x, _⟩ := AmalgamBouquetValues.arens_exists_neBot
  exact not_frechetUrysohnSpace _ x

/-- The port bouquet of the uniform tree over the countable ordinals is countably paracompact. -/
theorem omegaOne_countablyParacompactSpace : CountablyParacompactSpace UniformPortOmegaOne :=
  have : CountablyMetacompactSpace UniformPortOmegaOne :=
    (countablyMetacompactSpace_iff _).mpr inferInstance
  have := UniformPortOmegaOne.normalSpace
  countablyParacompactSpace_of_normal_countablyMetacompact

end LiphamUniformPort

end TopologyByExample
