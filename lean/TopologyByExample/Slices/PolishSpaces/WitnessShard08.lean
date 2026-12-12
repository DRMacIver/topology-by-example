/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared00
import TopologyByExample.Slices.PolishSpaces.WitnessShared01
import TopologyByExample.Slices.PolishSpaces.WitnessShared02
import TopologyByExample.Slices.PolishSpaces.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.HyperbolicRegion
public import TopologyByExample.Spaces.HyperbolicRegionProperties
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PolishInterlace
public import TopologyByExample.Spaces.PolishInterlaceExamples
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesClassic3
import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 08 for explicit study spaces.

The generator was written by Codex (OpenAI's AI model), Gemini (Google's AI model) and
Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it
and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
open Set Filter Topology Cardinal
set_option maxRecDepth 20000
-- The shared proof engine clears local hypotheses also in cases where none remain.
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
-- Per-command style linters for hand-written source are a large share of these modules' cost.
set_option linter.dupNamespace false
set_option linter.unnecessarySeqFocus false
set_option linter.style.docString false
set_option linter.style.nameCheck false
set_option linter.internalConstructors false
set_option linter.tacticAnalysis false
set_option linter.overlappingInstances false
set_option linter.concreteInstances false
set_option linter.unusedDecidableInType false
set_option linter.unusedFintypeInType false
set_option linter.style.whitespace false
@[expose] public section
namespace TopologyByExample.Slices.PolishSpaces.Witnesses
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
private noncomputable abbrev sp0 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)
private noncomputable abbrev sp1 := (TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)
private noncomputable abbrev sp2 := ((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp3 := ((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp4 := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit
private noncomputable abbrev sp5 := (ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)
private noncomputable abbrev sp6 := (ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp7 := TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)
private noncomputable abbrev sp8 := (Bool) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp9 := (Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp10 := (ℕ) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp11 := (ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp12 := (ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty (ℕ → unitInterval) := by
  have h2 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.InfiniteCage := by
  have h4 : Nonempty TopologyByExample.InfiniteCage := inferInstance
  exact h4
private theorem fact2 : ¬(PreconnectedSpace (sp5)) :=
  have _h3 : Nonempty (ℕ → unitInterval) := condition0
  have _h5 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h8 : Nonempty (ℕ → unitInterval) := condition0
  have _h9 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact4 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_locallyConnectedSpace
private theorem fact5 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic27 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact6 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact7 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic36 _ _ _ Shared01.fact109 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact137 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact11 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact140 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact12 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact145 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact13 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact127 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact14 : ¬(DiscreteTopology (sp5)) :=
  propLogic36 _ _ _ Shared01.fact107 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact15 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact125 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact16 : ¬(ContractibleSpace (sp5)) :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact17 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact18 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_weaklyLocallyCompactSpace
private theorem fact19 : ¬(CompactSpace TopologyByExample.InfiniteCage) :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact20 : ¬(CompactSpace (sp5)) :=
  propLogic27 _ _ _ fact19 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact21 : ¬(LocallyCompactSpace TopologyByExample.InfiniteCage) :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact22 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic27 _ _ _ fact21 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact23 : SigmaCompactSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.sigmaCompactSpace
private theorem fact24 : SigmaCompactSpace (sp5) :=
  propLogic44 _ _ _ Shared01.fact133 fact23 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact25 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact120 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact26 : PreconnectedSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.preconnectedSpace
private theorem fact27 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.isCompletelyMetrizableSpace
private theorem fact28 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteCage :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact29 : T2Space TopologyByExample.InfiniteCage :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteCage)))
private theorem fact30 : T1Space TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteCage)))
private theorem fact31 : ¬(DiscreteTopology TopologyByExample.InfiniteCage) :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact32 : ¬(Subsingleton TopologyByExample.InfiniteCage) :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.InfiniteCage)))
private theorem fact33 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteCage) :=
  propLogic15 _ _ _ _ fact26 fact30 fact32 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteCage)))
private theorem fact34 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic39 _ _ _ Shared01.fact111 fact33 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h64 : Nonempty (ℕ → unitInterval) := condition0
  have _h65 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic240 _ _ _ Shared01.fact117 fact4 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact37 : LindelofSpace TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteCage)))
private theorem fact38 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteCage :=
  propLogic11 _ _ _ fact28 fact37 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact39 : SecondCountableTopology TopologyByExample.InfiniteCage :=
  propLogic10 _ _ _ fact28 fact38 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact40 : SecondCountableTopology (sp5) :=
  propLogic44 _ _ _ Shared01.fact130 fact39 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact41 : T2Space (sp5) :=
  propLogic44 _ _ _ Shared01.fact135 fact29 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact42 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic86 _ _ _ _ _ fact24 fact40 fact41 fact22 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp5)))
private theorem fact43 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact44 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic31 _ _ _ Shared01.fact126 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact45 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic36 _ _ _ Shared01.fact108 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h88 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h85 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact40 fact45 h88
  exact h85
private theorem fact47 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact104 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact48 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact103 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact49 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact102 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact50 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact141 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact51 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic44 _ _ _ Shared01.fact91 fact27 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact52 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic44 _ _ _ Shared01.fact132 fact38 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition53 : Nonempty (ℕ → Bool) := by
  have h103 : Nonempty (ℕ → Bool) := inferInstance
  exact h103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition54 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := by
  have h104 : Nonempty (ℕ → Bool) := condition53
  let : Nonempty (ℕ → Bool) := h104
  have h102 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  exact h102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition55 : Nonempty TopologyByExample.HilbertCubeWithTail := by
  have h106 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  exact h106
private theorem fact56 : ¬(PreconnectedSpace (sp2)) :=
  have _h105 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h107 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic53 _ _ _ Shared03.fact365 («conditional_rule.product-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact57 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h110 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h111 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic53 _ _ _ Shared03.fact366 («conditional_rule.product-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact58 : ¬(LocallyConnectedSpace (sp2)) :=
  have _h114 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h115 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic53 _ _ _ Shared03.fact391 («conditional_rule.product-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact59 : ¬(Subsingleton ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic3 _ _ Shared03.fact374 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact60 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic117 _ _ _ fact59 Shared00.fact176 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact61 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact62 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have _h124 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h125 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic47 _ _ _ Shared00.fact193 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact63 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have _h128 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h129 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic47 _ _ _ Shared00.fact187 («conditional_rule.product-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact64 : ¬(TotallySeparatedSpace (sp2)) :=
  have _h132 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h133 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic47 _ _ _ Shared00.fact194 («conditional_rule.product-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h136 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h137 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic47 _ _ _ Shared00.fact195 («conditional_rule.product-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact66 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h140 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h141 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic47 _ _ _ Shared00.fact190 («conditional_rule.product-scattered» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact67 : ¬(DiscreteTopology (sp2)) :=
  have _h144 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic34 _ _ Shared03.fact374 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact68 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have _h147 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h148 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic119 _ _ _ Shared00.fact188 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact69 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have _h151 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h152 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic119 _ _ _ Shared00.fact174 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact70 : ¬(ContractibleSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact367 («conditional_rule.product-contractible» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact71 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic118 _ _ _ Shared03.fact378 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact72 : ¬(CompactSpace (sp2)) :=
  have _h159 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h160 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic53 _ _ _ Shared03.fact362 («conditional_rule.product-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact73 : LocallyCompactSpace (sp2) :=
  propLogic12 _ _ _ Shared03.fact390 Shared00.fact182 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact74 : SigmaCompactSpace (sp2) :=
  propLogic12 _ _ _ Shared03.fact395 Shared00.fact192 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact75 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact392 Shared00.fact186 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact76 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic47 _ _ _ Shared00.fact177 («conditional_rule.product-has-isolated-point» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact77 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h171 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h172 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic243 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact396 Shared00.fact163 Shared00.fact178 («conditional_rule.product-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact78 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact79 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h177 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h178 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic244 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact396 Shared03.fact393 Shared00.fact163 Shared00.fact165 Shared00.fact178 («conditional_rule.product-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact80 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact81 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have _h183 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h184 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic119 _ _ _ Shared00.fact189 («conditional_rule.product-rigid-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact82 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h187 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h188 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic245 _ _ _ _ _ Shared00.fact157 Shared00.fact179 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact83 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have _h191 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h192 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic119 _ _ _ Shared00.fact173 («conditional_rule.product-embeddable-in-real-line-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact84 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h195 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h196 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic119 _ _ _ Shared00.fact171 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact85 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have _h199 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h200 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic119 _ _ _ Shared00.fact170 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact86 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have _h203 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h204 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic119 _ _ _ Shared00.fact167 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact87 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have _h207 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h208 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic119 _ _ _ Shared00.fact166 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact88 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic12 _ _ _ Shared03.fact363 Shared00.fact158 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact89 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic12 _ _ _ Shared03.fact393 Shared00.fact191 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition90 : Nonempty ℕ := by
  have h216 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h216
  have h215 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h216
    exact (inferInstance))
  exact h215
private theorem fact91 : ¬(PreconnectedSpace (sp10)) :=
  have _h217 : Nonempty ℕ := condition90
  have _h218 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic36 _ _ _ Shared03.fact50 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact92 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h221 : Nonempty ℕ := condition90
  have _h222 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic36 _ _ _ Shared03.fact52 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact93 : LocallyConnectedSpace (sp10) :=
  propLogic29 _ _ _ Shared03.fact388 Shared00.fact183 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact94 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic136 _ _ _ Shared03.fact49 Shared00.fact176 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact95 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic3 _ _ fact94 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp10)))
private theorem fact96 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  have _h231 : Nonempty ℕ := condition90
  have _h232 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic27 _ _ _ Shared00.fact193 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact97 : ¬(TotallyDisconnectedSpace (sp10)) :=
  have _h235 : Nonempty ℕ := condition90
  have _h236 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic27 _ _ _ Shared00.fact187 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact98 : ¬(TotallySeparatedSpace (sp10)) :=
  have _h239 : Nonempty ℕ := condition90
  have _h240 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic27 _ _ _ Shared00.fact194 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact99 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h243 : Nonempty ℕ := condition90
  have _h244 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic27 _ _ _ Shared00.fact195 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact100 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  have _h247 : Nonempty ℕ := condition90
  have _h248 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic27 _ _ _ Shared00.fact190 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact101 : ¬(DiscreteTopology (sp10)) :=
  have _h251 : Nonempty ℕ := condition90
  propLogic34 _ _ Shared00.fact172 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact102 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  have _h254 : Nonempty ℕ := condition90
  have _h255 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic35 _ _ _ Shared00.fact188 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact103 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  have _h258 : Nonempty ℕ := condition90
  have _h259 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic35 _ _ _ Shared00.fact174 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact104 : ¬(ContractibleSpace (sp10)) :=
  propLogic36 _ _ _ Shared03.fact53 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact105 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic31 _ _ _ Shared03.fact71 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact106 : ¬(CompactSpace (sp10)) :=
  have _h266 : Nonempty ℕ := condition90
  have _h267 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic36 _ _ _ Shared03.fact40 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact107 : LocallyCompactSpace (sp10) :=
  propLogic29 _ _ _ Shared03.fact389 Shared00.fact182 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact108 : SigmaCompactSpace (sp10) :=
  propLogic29 _ _ _ Shared03.fact394 Shared00.fact192 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact109 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic39 _ _ _ Shared01.fact326 Shared00.fact186 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact110 : ¬(TopologyByExample.HasIsolatedPoint (sp10)) :=
  propLogic27 _ _ _ Shared00.fact177 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact111 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h278 : Nonempty ℕ := condition90
  have _h279 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic194 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact76 Shared00.fact163 Shared00.fact178 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact112 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact113 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  have _h284 : Nonempty ℕ := condition90
  have _h285 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact76 Shared03.fact90 Shared00.fact163 Shared00.fact165 Shared00.fact178 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact114 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact115 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  have _h290 : Nonempty ℕ := condition90
  have _h291 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic31 _ _ _ Shared01.fact191 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact116 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) :=
  have _h294 : Nonempty ℕ := condition90
  have _h295 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic195 _ _ _ _ _ Shared00.fact157 Shared00.fact179 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact117 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  have _h298 : Nonempty ℕ := condition90
  have _h299 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic35 _ _ _ Shared00.fact173 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact118 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  have _h302 : Nonempty ℕ := condition90
  have _h303 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic35 _ _ _ Shared00.fact171 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact119 : ¬(TopologyByExample.FiniteDimensionalSpace (sp10)) :=
  have _h306 : Nonempty ℕ := condition90
  have _h307 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic35 _ _ _ Shared00.fact170 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact120 : ¬(TopologyByExample.CountableDimensionalSpace (sp10)) :=
  have _h310 : Nonempty ℕ := condition90
  have _h311 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic35 _ _ _ Shared00.fact167 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact121 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10)) :=
  have _h314 : Nonempty ℕ := condition90
  have _h315 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic35 _ _ _ Shared00.fact166 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact122 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic29 _ _ _ Shared03.fact43 Shared00.fact158 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact123 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic29 _ _ _ Shared03.fact90 Shared00.fact191 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact124 : ¬(PreconnectedSpace (sp6)) :=
  have _h322 : Nonempty (ℕ → Bool) := condition53
  have _h323 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact125 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h326 : Nonempty (ℕ → Bool) := condition53
  have _h327 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact126 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact133 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact127 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact128 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic27 _ _ _ Shared00.fact174 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact129 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic3 _ _ fact128 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact130 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic27 _ _ _ Shared00.fact193 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact131 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic27 _ _ _ Shared00.fact187 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact132 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic27 _ _ _ Shared00.fact194 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact133 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic27 _ _ _ Shared00.fact195 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact134 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact151 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact135 : ¬(DiscreteTopology (sp6)) :=
  propLogic36 _ _ _ Shared03.fact118 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact136 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic27 _ _ _ Shared00.fact188 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact137 : ¬(ContractibleSpace (sp6)) :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact138 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic3 _ _ fact124 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact139 : CompactSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact104 Shared00.fact157 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact140 : LocallyCompactSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact132 Shared00.fact182 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact141 : SigmaCompactSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact154 Shared00.fact192 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact142 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact136 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact143 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic39 _ _ _ Shared03.fact127 Shared00.fact177 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition144 : Nontrivial TopologyByExample.HilbertCubeWithTail := by
  have h367 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  exact h367
private theorem fact145 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h366 : Nonempty (ℕ → Bool) := condition53
  have _h368 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition144
  propLogic246 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact162 Shared00.fact163 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact146 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact147 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h373 : Nonempty (ℕ → Bool) := condition53
  have _h374 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition144
  propLogic247 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact153 Shared00.fact191 Shared03.fact162 Shared00.fact163 Shared00.fact164 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact148 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic4 _ _ fact146 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact149 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic31 _ _ _ Shared03.fact150 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact150 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic248 _ _ _ _ _ Shared03.fact104 Shared00.fact157 Shared00.fact179 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact151 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic27 _ _ _ Shared00.fact173 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact152 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic27 _ _ _ Shared00.fact171 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact153 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic27 _ _ _ Shared00.fact170 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact154 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic27 _ _ _ Shared00.fact167 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact155 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic27 _ _ _ Shared00.fact166 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact156 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact100 Shared00.fact158 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact157 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact153 Shared00.fact191 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition158 : Nonempty Bool := by
  have h398 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h398
  have h397 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h398
    exact (inferInstance))
  exact h397
private theorem fact159 : ¬(PreconnectedSpace (sp8)) :=
  have _h399 : Nonempty Bool := condition158
  have _h400 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic53 _ _ _ Shared03.fact108 («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact160 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h403 : Nonempty Bool := condition158
  have _h404 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic53 _ _ _ Shared03.fact110 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact161 : LocallyConnectedSpace (sp8) :=
  propLogic12 _ _ _ Shared02.fact27 Shared00.fact183 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact162 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic117 _ _ _ Shared03.fact107 Shared00.fact176 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact163 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic3 _ _ fact162 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact164 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h413 : Nonempty Bool := condition158
  have _h414 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic47 _ _ _ Shared00.fact193 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact165 : ¬(TotallyDisconnectedSpace (sp8)) :=
  have _h417 : Nonempty Bool := condition158
  have _h418 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic47 _ _ _ Shared00.fact187 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact166 : ¬(TotallySeparatedSpace (sp8)) :=
  have _h421 : Nonempty Bool := condition158
  have _h422 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic47 _ _ _ Shared00.fact194 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact167 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h425 : Nonempty Bool := condition158
  have _h426 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic47 _ _ _ Shared00.fact195 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact168 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h429 : Nonempty Bool := condition158
  have _h430 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic47 _ _ _ Shared00.fact190 («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact169 : ¬(DiscreteTopology (sp8)) :=
  have _h433 : Nonempty Bool := condition158
  propLogic34 _ _ Shared00.fact172 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact170 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  have _h436 : Nonempty Bool := condition158
  have _h437 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic119 _ _ _ Shared00.fact188 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact171 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  have _h440 : Nonempty Bool := condition158
  have _h441 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic119 _ _ _ Shared00.fact174 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact172 : ¬(ContractibleSpace (sp8)) :=
  propLogic53 _ _ _ Shared03.fact111 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact173 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic118 _ _ _ Shared03.fact121 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact174 : CompactSpace (sp8) :=
  propLogic12 _ _ _ Shared03.fact103 Shared00.fact157 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact175 : LocallyCompactSpace (sp8) :=
  propLogic12 _ _ _ Shared03.fact131 Shared00.fact182 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact176 : SigmaCompactSpace (sp8) :=
  propLogic12 _ _ _ Shared03.fact410 Shared00.fact192 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact177 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic66 _ _ _ Shared02.fact32 Shared00.fact186 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact178 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic47 _ _ _ Shared00.fact177 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact179 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h458 : Nonempty Bool := condition158
  have _h459 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic243 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact140 Shared00.fact163 Shared00.fact178 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact180 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact179 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact181 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h464 : Nonempty Bool := condition158
  have _h465 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic244 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact140 Shared03.fact152 Shared00.fact163 Shared00.fact165 Shared00.fact178 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact182 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic4 _ _ fact180 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact183 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  have _h470 : Nonempty Bool := condition158
  have _h471 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic118 _ _ _ Shared02.fact36 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact184 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h474 : Nonempty Bool := condition158
  have _h475 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic245 _ _ _ _ _ Shared00.fact157 Shared00.fact179 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact185 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  have _h478 : Nonempty Bool := condition158
  have _h479 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic119 _ _ _ Shared00.fact173 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact186 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  have _h482 : Nonempty Bool := condition158
  have _h483 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic119 _ _ _ Shared00.fact171 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact187 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  have _h486 : Nonempty Bool := condition158
  have _h487 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic119 _ _ _ Shared00.fact170 («conditional_rule.product-finite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact188 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  have _h490 : Nonempty Bool := condition158
  have _h491 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic119 _ _ _ Shared00.fact167 («conditional_rule.product-countable-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact189 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  have _h494 : Nonempty Bool := condition158
  have _h495 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic119 _ _ _ Shared00.fact166 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact190 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic12 _ _ _ Shared03.fact99 Shared00.fact158 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact191 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic12 _ _ _ Shared03.fact152 Shared00.fact191 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact192 : ¬(PreconnectedSpace (sp3)) :=
  have _h502 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h503 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic116 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact193 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h506 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h507 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact194 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic53 _ _ _ Shared03.fact391 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact195 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic4 _ _ fact192 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact196 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic47 _ _ _ Shared00.fact174 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact197 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic3 _ _ fact196 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact198 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic47 _ _ _ Shared00.fact193 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact199 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic47 _ _ _ Shared00.fact187 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact200 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic47 _ _ _ Shared00.fact194 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact201 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic47 _ _ _ Shared00.fact195 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact202 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic47 _ _ _ Shared00.fact190 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact203 : ¬(DiscreteTopology (sp3)) :=
  propLogic47 _ _ _ Shared00.fact172 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact204 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic47 _ _ _ Shared00.fact188 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact205 : ¬(ContractibleSpace (sp3)) :=
  propLogic4 _ _ fact193 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact206 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic3 _ _ fact192 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact207 : ¬(CompactSpace (sp3)) :=
  propLogic53 _ _ _ Shared03.fact362 («conditional_rule.sum-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact208 : LocallyCompactSpace (sp3) :=
  propLogic50 _ _ _ Shared03.fact390 Shared00.fact182 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact209 : SigmaCompactSpace (sp3) :=
  propLogic50 _ _ _ Shared03.fact395 Shared00.fact192 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact210 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic47 _ _ _ Shared00.fact186 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact211 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic170 _ _ _ Shared03.fact383 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact212 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h546 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h547 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition144
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact396 Shared00.fact163 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact213 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact212 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact214 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h552 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition54
  have _h553 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition144
  propLogic249 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact393 Shared00.fact191 Shared03.fact396 Shared00.fact163 Shared00.fact164 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact215 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic4 _ _ fact213 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact216 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic119 _ _ _ Shared00.fact189 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact217 : SecondCountableTopology (sp3) :=
  propLogic50 _ _ _ Shared03.fact385 Shared00.fact165 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact218 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic47 _ _ _ Shared00.fact173 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h564 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h559 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact217 fact218 h564
  exact h559
private theorem fact220 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic47 _ _ _ Shared00.fact171 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact221 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic47 _ _ _ Shared00.fact170 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact222 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic47 _ _ _ Shared00.fact167 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact223 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic47 _ _ _ Shared00.fact166 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact224 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic50 _ _ _ Shared03.fact363 Shared00.fact158 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact225 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic50 _ _ _ Shared03.fact393 Shared00.fact191 («conditional_rule.sum-separable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact226 : ¬(PreconnectedSpace (sp11)) :=
  have _h578 : Nonempty ℕ := condition90
  have _h579 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact227 : ¬(TopologyByExample.PathPreconnectedSpace (sp11)) :=
  have _h582 : Nonempty ℕ := condition90
  have _h583 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact228 : LocallyConnectedSpace (sp11) :=
  propLogic44 _ _ _ Shared03.fact388 Shared00.fact183 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact229 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic4 _ _ fact226 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp11)))
private theorem fact230 : ¬(TopologyByExample.HasCountableDispersionSet (sp11)) :=
  propLogic27 _ _ _ Shared00.fact174 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact231 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp11)))
private theorem fact232 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  propLogic27 _ _ _ Shared00.fact193 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact233 : ¬(TotallyDisconnectedSpace (sp11)) :=
  propLogic27 _ _ _ Shared00.fact187 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact234 : ¬(TotallySeparatedSpace (sp11)) :=
  propLogic27 _ _ _ Shared00.fact194 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact235 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic27 _ _ _ Shared00.fact195 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact236 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  propLogic27 _ _ _ Shared00.fact190 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact237 : ¬(DiscreteTopology (sp11)) :=
  propLogic27 _ _ _ Shared00.fact172 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact238 : ¬(TopologyByExample.PunctiformSpace (sp11)) :=
  propLogic27 _ _ _ Shared00.fact188 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact239 : ¬(ContractibleSpace (sp11)) :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp11)))
private theorem fact240 : ¬(TopologyByExample.FixedPointProperty (sp11)) :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp11)))
private theorem fact241 : ¬(CompactSpace (sp11)) :=
  propLogic36 _ _ _ Shared03.fact40 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact242 : LocallyCompactSpace (sp11) :=
  propLogic44 _ _ _ Shared03.fact389 Shared00.fact182 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact243 : SigmaCompactSpace (sp11) :=
  propLogic44 _ _ _ Shared03.fact394 Shared00.fact192 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact244 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp11)) :=
  propLogic36 _ _ _ Shared01.fact326 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact245 : TopologyByExample.HasIsolatedPoint (sp11) :=
  propLogic199 _ _ _ Shared03.fact382 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact246 : ¬(TopologyByExample.HomogeneousSpace (sp11)) :=
  have _h622 : Nonempty ℕ := condition90
  have _h623 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition144
  propLogic246 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact76 Shared00.fact163 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact247 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact248 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp11)) :=
  have _h628 : Nonempty ℕ := condition90
  have _h629 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition144
  propLogic247 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact90 Shared00.fact191 Shared03.fact76 Shared00.fact163 Shared00.fact164 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact249 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact250 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  propLogic31 _ _ _ Shared01.fact191 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact251 : SecondCountableTopology (sp11) :=
  propLogic44 _ _ _ Shared03.fact61 Shared00.fact165 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact252 : ¬(TopologyByExample.EmbeddableInRealLine (sp11)) :=
  propLogic27 _ _ _ Shared00.fact173 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := by
  have h640 : (SecondCountableTopology (sp11)) → (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp11)) := by
    clear * -
    let X : Type _ := sp11
    intro h1 h2
    let : SecondCountableTopology (sp11) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp11))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp11))
  have h635 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp11)) (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) (SecondCountableTopology (sp11)) fact251 fact252 h640
  exact h635
private theorem fact254 : ¬(TopologyByExample.DimAtMostOneSpace (sp11)) :=
  propLogic27 _ _ _ Shared00.fact171 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact255 : ¬(TopologyByExample.FiniteDimensionalSpace (sp11)) :=
  propLogic27 _ _ _ Shared00.fact170 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact256 : ¬(TopologyByExample.CountableDimensionalSpace (sp11)) :=
  propLogic27 _ _ _ Shared00.fact167 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact257 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11)) :=
  propLogic27 _ _ _ Shared00.fact166 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact258 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic44 _ _ _ Shared03.fact43 Shared00.fact158 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact259 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic44 _ _ _ Shared03.fact90 Shared00.fact191 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact260 : ¬(PreconnectedSpace (sp9)) :=
  have _h654 : Nonempty Bool := condition158
  have _h655 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact261 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h658 : Nonempty Bool := condition158
  have _h659 : Nonempty TopologyByExample.HilbertCubeWithTail := condition55
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact262 : LocallyConnectedSpace (sp9) :=
  propLogic50 _ _ _ Shared02.fact27 Shared00.fact183 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact263 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic4 _ _ fact260 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact264 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic47 _ _ _ Shared00.fact174 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact265 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic3 _ _ fact264 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact266 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic47 _ _ _ Shared00.fact193 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact267 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic47 _ _ _ Shared00.fact187 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact268 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic47 _ _ _ Shared00.fact194 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact269 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic47 _ _ _ Shared00.fact195 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact270 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic47 _ _ _ Shared00.fact190 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact271 : ¬(DiscreteTopology (sp9)) :=
  propLogic47 _ _ _ Shared00.fact172 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact272 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic47 _ _ _ Shared00.fact188 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact273 : ¬(ContractibleSpace (sp9)) :=
  propLogic4 _ _ fact261 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact274 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic3 _ _ fact260 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact275 : CompactSpace (sp9) :=
  propLogic50 _ _ _ Shared03.fact103 Shared00.fact157 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact276 : LocallyCompactSpace (sp9) :=
  propLogic50 _ _ _ Shared03.fact131 Shared00.fact182 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact277 : SigmaCompactSpace (sp9) :=
  propLogic50 _ _ _ Shared03.fact410 Shared00.fact192 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact278 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic53 _ _ _ Shared02.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact279 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic170 _ _ _ Shared03.fact405 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact280 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h698 : Nonempty Bool := condition158
  have _h699 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition144
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact140 Shared00.fact163 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact281 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic4 _ _ fact280 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact282 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h704 : Nonempty Bool := condition158
  have _h705 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition144
  propLogic249 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact152 Shared00.fact191 Shared03.fact140 Shared00.fact163 Shared00.fact164 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact283 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact284 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic118 _ _ _ Shared02.fact36 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact285 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic127 _ _ _ _ _ Shared03.fact103 Shared00.fact157 Shared00.fact179 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact286 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic47 _ _ _ Shared00.fact173 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact287 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic47 _ _ _ Shared00.fact171 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact288 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic47 _ _ _ Shared00.fact170 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact289 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic47 _ _ _ Shared00.fact167 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact290 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic47 _ _ _ Shared00.fact166 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact291 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic50 _ _ _ Shared03.fact99 Shared00.fact158 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact292 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic50 _ _ _ Shared03.fact152 Shared00.fact191 («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition293 : Nonempty TopologyByExample.InfiniteBroom := by
  have h728 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  exact h728
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition294 : Nonempty TopologyByExample.PolCompactum := by
  have h730 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  exact h730
private theorem fact295 : ¬(PreconnectedSpace (sp1)) :=
  have _h729 : Nonempty TopologyByExample.InfiniteBroom := condition293
  have _h731 : Nonempty TopologyByExample.PolCompactum := condition294
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact296 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h734 : Nonempty TopologyByExample.InfiniteBroom := condition293
  have _h735 : Nonempty TopologyByExample.PolCompactum := condition294
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact297 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
private theorem fact298 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic53 _ _ _ fact297 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact299 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact300 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic47 _ _ _ Shared01.fact261 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact301 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic3 _ _ fact300 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact302 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
private theorem fact303 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic53 _ _ _ fact302 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact304 : ¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic4 _ _ fact302 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact305 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic53 _ _ _ fact304 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact306 : ¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom) :=
  propLogic3 _ _ fact304 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact307 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic53 _ _ _ fact306 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact308 : PreconnectedSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.preconnectedSpace
private theorem fact309 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
private theorem fact310 : ¬(IndiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic4 _ _ fact309 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact311 : ¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom) :=
  propLogic18 _ _ _ fact308 fact310 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact312 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic53 _ _ _ fact311 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact313 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
private theorem fact314 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact313 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact315 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InfiniteBroom) :=
  propLogic89 _ _ _ fact314 fact311 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact316 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic53 _ _ _ fact315 («conditional_rule.sum-scattered» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact317 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
private theorem fact318 : ¬(DiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic4 _ _ fact317 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact319 : ¬(DiscreteTopology (sp1)) :=
  propLogic53 _ _ _ fact318 («conditional_rule.sum-discrete» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact320 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.InfiniteBroom) :=
  propLogic4 _ _ fact302 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact321 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic53 _ _ _ fact320 («conditional_rule.sum-punctiform» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact322 : ¬(ContractibleSpace (sp1)) :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact323 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic3 _ _ fact295 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact324 : ¬(CompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic4 _ _ fact317 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact325 : ¬(CompactSpace (sp1)) :=
  propLogic53 _ _ _ fact324 («conditional_rule.sum-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact326 : ¬(LocallyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic4 _ _ fact317 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact327 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic53 _ _ _ fact326 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact328 : SigmaCompactSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.sigmaCompactSpace
private theorem fact329 : SigmaCompactSpace (sp1) :=
  propLogic50 _ _ _ fact328 Shared01.fact258 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact330 : T2Space TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact314 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact331 : BaireSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact313 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact332 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_fixedPointProperty
private theorem fact333 : ¬(Subsingleton TopologyByExample.InfiniteBroom) :=
  have _h796 : Nonempty TopologyByExample.InfiniteBroom := condition293
  propLogic3 _ _ fact332 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact334 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic250 _ _ _ _ _ fact330 fact331 fact328 fact333 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact335 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic53 _ _ _ fact334 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact336 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic55 _ _ _ Shared01.fact262 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact337 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h803 : Nonempty TopologyByExample.InfiniteBroom := condition293
  have _h804 : Nonempty TopologyByExample.PolCompactum := condition294
  propLogic198 _ _ _ _ _ fact326 Shared01.fact263 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact338 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact337 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact339 : LindelofSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact328 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact340 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteBroom :=
  propLogic11 _ _ _ fact314 fact339 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact341 : SecondCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic10 _ _ _ fact314 fact340 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact342 : SecondCountableTopology (sp1) :=
  propLogic50 _ _ _ fact341 Shared01.fact254 («conditional_rule.sum-second-countable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact343 : T2Space (sp1) :=
  propLogic50 _ _ _ fact330 Shared01.fact259 («conditional_rule.sum-t2» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact344 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic86 _ _ _ _ _ fact329 fact342 fact343 fact327 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact345 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic4 _ _ fact338 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact346 : ¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_rigid
private theorem fact347 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic118 _ _ _ fact346 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact348 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_embeddableInRealLine
private theorem fact349 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic53 _ _ _ fact348 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h827 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h824 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact342 fact349 h827
  exact h824
private theorem fact351 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic47 _ _ _ Shared01.fact257 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact352 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ Shared01.fact256 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact353 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ Shared01.fact252 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact354 : ParacompactSpace TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact314 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact355 : NormalSpace TopologyByExample.InfiniteBroom :=
  propLogic12 _ _ _ fact354 fact330 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact356 : RegularSpace TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact314 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact357 : T1Space TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact330 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact358 : TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom := TopologyByExample.PolishSpaces.infiniteBroom_hasCountableDispersionSet
private theorem fact359 : TopologyByExample.DimAtMostOneSpace TopologyByExample.InfiniteBroom :=
  propLogic77 _ _ _ _ _ fact328 fact356 fact357 fact358 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact360 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact359 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact361 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic11 _ _ _ fact355 fact360 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact362 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic50 _ _ _ fact361 Shared01.fact264 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact363 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic50 _ _ _ fact313 Shared01.fact250 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact364 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic50 _ _ _ fact340 Shared01.fact253 («conditional_rule.sum-separable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition365 : Nonempty ℝ := by
  have h856 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h856
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition366 : Nonempty (ℝ × ℝ) := by
  have h857 : Nonempty ℝ := condition365
  let : Nonempty ℝ := h857
  have h858 : Nonempty ℝ := condition365
  let : Nonempty ℝ := h858
  have h855 : Nonempty (ℝ × ℝ) := inferInstance
  exact h855
private theorem fact367 : ¬(PreconnectedSpace (sp12)) :=
  have _h859 : Nonempty (ℝ × ℝ) := condition366
  have _h860 : Nonempty TopologyByExample.InfiniteBroom := condition293
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact368 : ¬(TopologyByExample.PathPreconnectedSpace (sp12)) :=
  have _h863 : Nonempty (ℝ × ℝ) := condition366
  have _h864 : Nonempty TopologyByExample.InfiniteBroom := condition293
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact369 : ¬(LocallyConnectedSpace (sp12)) :=
  propLogic27 _ _ _ fact297 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact370 : ¬(TopologyByExample.BiconnectedSpace (sp12)) :=
  propLogic4 _ _ fact367 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp12)))
private theorem fact371 : ¬(TopologyByExample.HasCountableDispersionSet (sp12)) :=
  propLogic36 _ _ _ Shared02.fact110 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact372 : ¬(TopologyByExample.HasDispersionPoint (sp12)) :=
  propLogic3 _ _ fact371 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp12)))
private theorem fact373 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp12)) :=
  propLogic27 _ _ _ fact302 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact374 : ¬(TotallyDisconnectedSpace (sp12)) :=
  propLogic27 _ _ _ fact304 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact375 : ¬(TotallySeparatedSpace (sp12)) :=
  propLogic27 _ _ _ fact306 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact376 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic27 _ _ _ fact311 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact377 : ¬(TopologyByExample.ScatteredSpace (sp12)) :=
  propLogic27 _ _ _ fact315 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact378 : ¬(DiscreteTopology (sp12)) :=
  propLogic27 _ _ _ fact318 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact379 : ¬(TopologyByExample.PunctiformSpace (sp12)) :=
  propLogic27 _ _ _ fact320 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact380 : ¬(ContractibleSpace (sp12)) :=
  propLogic4 _ _ fact368 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp12)))
private theorem fact381 : ¬(TopologyByExample.FixedPointProperty (sp12)) :=
  propLogic3 _ _ fact367 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp12)))
private theorem fact382 : ¬(CompactSpace (sp12)) :=
  propLogic27 _ _ _ fact324 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact383 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic27 _ _ _ fact326 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact384 : SigmaCompactSpace (sp12) :=
  propLogic44 _ _ _ Shared02.fact143 fact328 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact385 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp12)) :=
  propLogic27 _ _ _ fact334 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact386 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteBroom) :=
  propLogic15 _ _ _ _ fact308 fact357 fact333 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact387 : ¬(TopologyByExample.HasIsolatedPoint (sp12)) :=
  propLogic39 _ _ _ Shared02.fact115 fact386 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact388 : ¬(TopologyByExample.HomogeneousSpace (sp12)) :=
  have _h905 : Nonempty (ℝ × ℝ) := condition366
  have _h906 : Nonempty TopologyByExample.InfiniteBroom := condition293
  propLogic240 _ _ _ Shared02.fact121 fact297 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact389 : ¬(TopologyByExample.BihomogeneousSpace (sp12)) :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp12)))
private theorem fact390 : SecondCountableTopology (sp12) :=
  propLogic44 _ _ _ Shared02.fact138 fact341 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact391 : T2Space (ℝ × ℝ) :=
  propLogic63 _ _ Shared03.fact355 Shared03.fact355 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact392 : T2Space (sp12) :=
  propLogic44 _ _ _ fact391 fact330 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact393 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp12)) :=
  propLogic86 _ _ _ _ _ fact384 fact390 fact392 fact383 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp12)))
private theorem fact394 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp12)) :=
  propLogic4 _ _ fact389 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp12)))
private theorem fact395 : ¬(TopologyByExample.RigidSpace (sp12)) :=
  propLogic35 _ _ _ fact346 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact396 : ¬(TopologyByExample.EmbeddableInRealLine (sp12)) :=
  propLogic27 _ _ _ fact348 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : ¬(∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) := by
  have h925 : (SecondCountableTopology (sp12)) → (∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp12)) := by
    clear * -
    let X : Type _ := sp12
    intro h1 h2
    let : SecondCountableTopology (sp12) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp12))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp12))
  have h922 : ¬(∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp12)) (∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) (SecondCountableTopology (sp12)) fact390 fact396 h925
  exact h922
private theorem fact398 : ¬(TopologyByExample.DimAtMostOneSpace (sp12)) :=
  propLogic36 _ _ _ Shared02.fact103 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact399 : TopologyByExample.FiniteDimensionalSpace (sp12) :=
  propLogic44 _ _ _ Shared02.fact109 fact360 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact400 : TopologyByExample.CountableDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic68 _ _ _ _ fact360 fact341 fact356 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact401 : TopologyByExample.CountableDimensionalSpace (sp12) :=
  propLogic44 _ _ _ Shared02.fact102 fact400 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact402 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp12) :=
  propLogic44 _ _ _ Shared02.fact150 fact361 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact403 : TopologicalSpace.IsCompletelyMetrizableSpace (sp12) :=
  propLogic44 _ _ _ Shared02.fact95 fact313 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact404 : TopologicalSpace.SeparableSpace (sp12) :=
  propLogic44 _ _ _ Shared02.fact140 fact340 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact405 : ¬(PreconnectedSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_preconnectedSpace
private theorem fact406 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic3 _ _ fact405 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact407 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact408 : LocallyPathConnectedSpace TopologyByExample.HyperbolicRegion :=
  propLogic1 _ _ fact407 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact409 : LocallyConnectedSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact408 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact410 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic4 _ _ fact405 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact411 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_hasCountableDispersionSet
private theorem fact412 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HyperbolicRegion) :=
  propLogic3 _ _ fact411 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact413 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_countableDenseHomogeneous
private theorem fact414 : ¬(DiscreteTopology TopologyByExample.HyperbolicRegion) :=
  propLogic3 _ _ fact413 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact415 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ _ fact408 fact414 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact416 : ¬(TotallyDisconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic3 _ _ fact411 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact417 : ¬(TotallySeparatedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic3 _ _ fact416 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact418 : SecondCountableTopology TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact419 : LindelofSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact418 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact420 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_dimAtMostOne
private theorem fact421 : ¬(ZeroDimensionalSpace TopologyByExample.HyperbolicRegion) :=
  propLogic43 _ _ _ fact419 fact420 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact422 : ¬(Countable TopologyByExample.HyperbolicRegion) :=
  propLogic4 _ _ fact411 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact423 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HyperbolicRegion) :=
  propLogic25 _ _ _ fact418 fact422 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact424 : LocallyCompactSpace TopologyByExample.HyperbolicRegion := TopologyByExample.PolishSpaces.hyperbolicRegion_locallyCompact
private theorem fact425 : TopologicalSpace.MetrizableSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact426 : T2Space TopologyByExample.HyperbolicRegion :=
  propLogic1 _ _ fact425 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact427 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HyperbolicRegion) :=
  propLogic196 _ _ _ _ fact424 fact426 fact416 (fun _ _ _ ↦ «conditional_rule.locally-compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact428 : ¬(ContractibleSpace TopologyByExample.HyperbolicRegion) :=
  propLogic4 _ _ fact406 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact429 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HyperbolicRegion) :=
  propLogic3 _ _ fact405 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact430 : ¬(CompactSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_compactSpace
private theorem fact431 : WeaklyLocallyCompactSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact432 : SigmaCompactSpace TopologyByExample.HyperbolicRegion :=
  propLogic10 _ _ _ fact419 fact431 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.HyperbolicRegion)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition433 : Nonempty TopologyByExample.HyperbolicRegion := by
  have h977 : Nonempty TopologyByExample.HyperbolicRegion := inferInstance
  exact h977
private theorem fact434 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HyperbolicRegion) :=
  have _h978 : Nonempty TopologyByExample.HyperbolicRegion := condition433
  propLogic9 _ _ fact431 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact435 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_hasIsolatedPoint
private theorem fact436 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_homogeneous
private theorem fact437 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HyperbolicRegion) :=
  propLogic4 _ _ fact436 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact438 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HyperbolicRegion) :=
  propLogic4 _ _ fact437 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact439 : ¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_rigid
private theorem fact440 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : ¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) := by
  have h985 : (SecondCountableTopology TopologyByExample.HyperbolicRegion) → (∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) := by
    clear * -
    let X : Type _ := TopologyByExample.HyperbolicRegion
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.HyperbolicRegion := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)
  have h984 : ¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) (∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) (SecondCountableTopology TopologyByExample.HyperbolicRegion) fact418 fact440 h985
  exact h984
private theorem fact442 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion := TopologyByExample.PolishSpaces.hyperbolicRegion_finiteDimensional
private theorem fact443 : RegularSpace TopologyByExample.HyperbolicRegion :=
  propLogic1 _ _ fact425 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact444 : TopologyByExample.CountableDimensionalSpace TopologyByExample.HyperbolicRegion :=
  propLogic68 _ _ _ _ fact442 fact418 fact443 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact445 : ParacompactSpace TopologyByExample.HyperbolicRegion :=
  propLogic1 _ _ fact425 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact446 : NormalSpace TopologyByExample.HyperbolicRegion :=
  propLogic12 _ _ _ fact445 fact426 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact447 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HyperbolicRegion :=
  propLogic11 _ _ _ fact446 fact442 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact448 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HyperbolicRegion :=
  propLogic12 _ _ _ fact425 fact431 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact449 : TopologicalSpace.SeparableSpace TopologyByExample.HyperbolicRegion :=
  propLogic1 _ _ fact418 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HyperbolicRegion)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition450 : Nonempty TopologyByExample.CombSpace := by
  have h1003 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h1003
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition451 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := by
  have h1002 : Nonempty (ℕ → Bool) := condition53
  let : Nonempty (ℕ → Bool) := h1002
  have h1004 : Nonempty TopologyByExample.CombSpace := condition450
  let : Nonempty TopologyByExample.CombSpace := h1004
  have h1001 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  exact h1001
private theorem fact452 : ¬(PreconnectedSpace (sp0)) :=
  have _h1005 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition451
  have _h1006 : Nonempty TopologyByExample.InfiniteBroom := condition293
  propLogic116 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact453 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h1009 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition451
  have _h1010 : Nonempty TopologyByExample.InfiniteBroom := condition293
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact454 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact297 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact455 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact456 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic53 _ _ _ Shared03.fact310 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact457 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic3 _ _ fact456 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact458 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact302 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact459 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact304 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact460 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic47 _ _ _ fact306 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact461 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic47 _ _ _ fact311 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact462 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic47 _ _ _ fact315 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact463 : ¬(DiscreteTopology (sp0)) :=
  propLogic47 _ _ _ fact318 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact464 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic47 _ _ _ fact320 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact465 : ¬(ContractibleSpace (sp0)) :=
  propLogic4 _ _ fact453 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact466 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic3 _ _ fact452 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact467 : ¬(CompactSpace (sp0)) :=
  propLogic47 _ _ _ fact324 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact468 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic47 _ _ _ fact326 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact469 : SigmaCompactSpace (sp0) :=
  propLogic50 _ _ _ Shared03.fact316 fact328 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact470 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic47 _ _ _ fact334 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact471 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic66 _ _ _ Shared03.fact311 fact386 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact472 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h1049 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition451
  have _h1050 : Nonempty TopologyByExample.InfiniteBroom := condition293
  propLogic135 _ _ _ _ _ Shared03.fact312 fact326 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact473 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact472 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact474 : SecondCountableTopology (sp0) :=
  propLogic50 _ _ _ Shared03.fact314 fact341 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact475 : T2Space ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic29 _ _ _ Shared03.fact161 Shared03.fact185 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact476 : T2Space (sp0) :=
  propLogic50 _ _ _ fact475 fact330 («conditional_rule.sum-t2» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact477 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic86 _ _ _ _ _ fact469 fact474 fact476 fact468 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact478 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic4 _ _ fact473 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact479 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic119 _ _ _ fact346 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact480 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic47 _ _ _ fact348 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1069 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h1066 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact474 fact480 h1069
  exact h1066
private theorem fact482 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic50 _ _ _ Shared03.fact308 fact359 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact483 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic50 _ _ _ Shared03.fact309 fact360 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact484 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic50 _ _ _ Shared03.fact307 fact400 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact485 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic50 _ _ _ Shared03.fact317 fact361 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact486 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic50 _ _ _ Shared03.fact306 fact313 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact487 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic50 _ _ _ Shared03.fact315 fact340 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact488 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic14 _ _ _ fact330 fact302 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact489 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.InfiniteBroom) :=
  propLogic3 _ _ fact488 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact490 : ¬(ContractibleSpace TopologyByExample.InfiniteBroom) :=
  propLogic4 _ _ fact309 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact491 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_homogeneous
private theorem fact492 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.InfiniteBroom) :=
  propLogic4 _ _ fact491 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact493 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.InfiniteBroom) :=
  propLogic86 _ _ _ _ _ fact328 fact341 fact330 fact326 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact494 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.InfiniteBroom) :=
  propLogic4 _ _ fact492 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : ¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) := by
  have h1095 : (∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.InfiniteBroom) → (LocallyConnectedSpace TopologyByExample.InfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.InfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.InfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.InfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.InfiniteBroom)
  have h1094 : ¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) := propLogic89 (PreconnectedSpace TopologyByExample.InfiniteBroom) (∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.InfiniteBroom) fact308 fact297 h1095
  exact h1094
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition496 : Nonempty TopologyByExample.PolishInterlace.Space := by
  have h1097 : Nonempty TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.nonempty
  exact h1097
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition497 : Nonempty (ℕ → ℕ) := by
  have h1099 : Nonempty (ℕ → ℕ) := inferInstance
  exact h1099
private theorem fact498 : ¬(PreconnectedSpace (sp7)) :=
  have _h1098 : Nonempty TopologyByExample.PolishInterlace.Space := condition496
  have _h1100 : Nonempty (ℕ → ℕ) := condition497
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact499 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h1103 : Nonempty TopologyByExample.PolishInterlace.Space := condition496
  have _h1104 : Nonempty (ℕ → ℕ) := condition497
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact500 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic251 _ _ _ Shared03.fact83 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact501 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic4 _ _ fact498 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact502 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.completelyMetrizable
private theorem fact503 : TopologicalSpace.MetrizableSpace TopologyByExample.PolishInterlace.Space :=
  propLogic1 _ _ fact502 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact504 : T2Space TopologyByExample.PolishInterlace.Space :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact505 : T1Space TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact504 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact506 : T1Space (sp7) :=
  propLogic252 _ _ _ fact505 Shared03.fact68 («conditional_rule.sum-t1» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact507 : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.embeddableInRealLine
private theorem fact508 : ¬(TotallyDisconnectedSpace TopologyByExample.PolishInterlace.Space) := TopologyByExample.PolishInterlace.not_totallyDisconnected
private theorem fact509 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic18 _ _ _ fact507 fact508 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact510 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic175 _ _ _ fact509 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact511 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic0 _ _ _ fact506 fact510 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact512 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic175 _ _ _ fact508 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact513 : ¬(TotallySeparatedSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic3 _ _ fact508 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact514 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic175 _ _ _ fact513 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact515 : T0Space TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact505 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact516 : ¬(ZeroDimensionalSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic16 _ _ _ fact515 fact513 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact517 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic175 _ _ _ fact516 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact518 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic251 _ _ _ Shared03.fact88 («conditional_rule.sum-scattered» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact519 : ¬(DiscreteTopology (sp7)) :=
  propLogic251 _ _ _ Shared03.fact65 («conditional_rule.sum-discrete» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact520 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic4 _ _ fact509 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact521 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic175 _ _ _ fact520 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact522 : TopologyByExample.HasCountableDispersionSet TopologyByExample.PolishInterlace.Space :=
  propLogic1 _ _ fact507 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact523 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic252 _ _ _ fact522 Shared03.fact78 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact524 : ¬(ContractibleSpace (sp7)) :=
  propLogic4 _ _ fact499 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact525 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic3 _ _ fact498 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact526 : ¬(CompactSpace (sp7)) :=
  propLogic251 _ _ _ Shared03.fact41 («conditional_rule.sum-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact527 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic251 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact528 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic251 _ _ _ Shared03.fact92 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact529 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolishInterlace.Space) := TopologyByExample.PolishInterlace.not_nowhereLocallyCompact
private theorem fact530 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic175 _ _ _ fact529 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact531 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PolishInterlace.Space) := TopologyByExample.PolishInterlace.not_hasIsolatedPoint
private theorem fact532 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic178 _ _ _ fact531 Shared03.fact80 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact533 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h1163 : Nonempty TopologyByExample.PolishInterlace.Space := condition496
  have _h1164 : Nonempty (ℕ → ℕ) := condition497
  propLogic191 _ _ _ _ _ fact508 Shared03.fact77 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact534 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact533 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact535 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic252 _ _ _ fact502 Shared03.fact44 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact536 : TopologyByExample.EmbeddableInRealLine (sp7) :=
  propLogic252 _ _ _ fact507 Shared03.fact69 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact537 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := TopologyByExample.PolishInterlace.not_orderable_baire
private theorem fact538 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic253 _ _ _ _ _ fact535 fact536 fact527 fact537 (fun _ _ _ h4 ↦ «conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := (sp7)) (h4 := h4))
private theorem fact539 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic4 _ _ fact534 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact540 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic254 _ _ _ Shared03.fact87 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact541 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact507 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact542 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic252 _ _ _ fact541 Shared03.fact64 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact543 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic1 _ _ fact541 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact544 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic252 _ _ _ fact543 Shared03.fact70 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact545 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact507 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact546 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic252 _ _ _ fact545 Shared03.fact59 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact547 : ParacompactSpace TopologyByExample.PolishInterlace.Space :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact548 : NormalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic12 _ _ _ fact547 fact504 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact549 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic11 _ _ _ fact548 fact543 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact550 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic252 _ _ _ fact549 Shared03.fact97 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact551 : SecondCountableTopology TopologyByExample.PolishInterlace.Space :=
  propLogic1 _ _ fact507 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact552 : TopologicalSpace.SeparableSpace TopologyByExample.PolishInterlace.Space :=
  propLogic1 _ _ fact551 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact553 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic252 _ _ _ fact552 Shared03.fact91 («conditional_rule.sum-separable» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition554 : Nonempty (sp7) := by
  have h1206 : Nonempty TopologyByExample.PolishInterlace.Space := condition496
  let : Nonempty TopologyByExample.PolishInterlace.Space := h1206
  have h1205 : Nonempty (sp7) := inferInstance
  exact h1205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition555 : Nonempty Unit := by
  have h1208 : Nonempty Unit := inferInstance
  exact h1208
private theorem fact556 : ¬(PreconnectedSpace (sp4)) :=
  have _h1207 : Nonempty (sp7) := condition554
  have _h1209 : Nonempty Unit := condition555
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (sp7)) (Y := (Unit)))
private theorem fact557 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h1212 : Nonempty (sp7) := condition554
  have _h1213 : Nonempty Unit := condition555
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (sp7)) (Y := (Unit)))
private theorem fact558 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic53 _ _ _ fact500 («conditional_rule.sum-locally-connected» (X := (sp7)) (Y := (Unit)))
private theorem fact559 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic4 _ _ fact556 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact560 : T1Space (sp4) :=
  propLogic50 _ _ _ fact506 Shared03.fact303 («conditional_rule.sum-t1» (X := (sp7)) (Y := (Unit)))
private theorem fact561 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic53 _ _ _ fact510 («conditional_rule.sum-totally-path-disconnected» (X := (sp7)) (Y := (Unit)))
private theorem fact562 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic0 _ _ _ fact560 fact561 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact563 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic53 _ _ _ fact512 («conditional_rule.sum-totally-disconnected» (X := (sp7)) (Y := (Unit)))
private theorem fact564 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic53 _ _ _ fact514 («conditional_rule.sum-totally-separated» (X := (sp7)) (Y := (Unit)))
private theorem fact565 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic53 _ _ _ fact517 («conditional_rule.sum-zero-dimensional» (X := (sp7)) (Y := (Unit)))
private theorem fact566 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic53 _ _ _ fact518 («conditional_rule.sum-scattered» (X := (sp7)) (Y := (Unit)))
private theorem fact567 : ¬(DiscreteTopology (sp4)) :=
  propLogic53 _ _ _ fact519 («conditional_rule.sum-discrete» (X := (sp7)) (Y := (Unit)))
private theorem fact568 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic53 _ _ _ fact521 («conditional_rule.sum-punctiform» (X := (sp7)) (Y := (Unit)))
private theorem fact569 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic50 _ _ _ fact523 Shared03.fact290 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp7)) (Y := (Unit)))
private theorem fact570 : ¬(ContractibleSpace (sp4)) :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact571 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic3 _ _ fact556 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact572 : ¬(CompactSpace (sp4)) :=
  propLogic53 _ _ _ fact526 («conditional_rule.sum-compact» (X := (sp7)) (Y := (Unit)))
private theorem fact573 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic53 _ _ _ fact527 («conditional_rule.sum-locally-compact» (X := (sp7)) (Y := (Unit)))
private theorem fact574 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic53 _ _ _ fact528 («conditional_rule.sum-sigma-compact» (X := (sp7)) (Y := (Unit)))
private theorem fact575 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic53 _ _ _ fact530 («conditional_rule.sum-nowhere-locally-compact» (X := (sp7)) (Y := (Unit)))
private theorem fact576 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic55 _ _ _ Shared03.fact292 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp7)) (Y := (Unit)))
private theorem fact577 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h1254 : Nonempty (sp7) := condition554
  have _h1255 : Nonempty Unit := condition555
  propLogic149 _ _ _ fact500 Shared03.fact294 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp7)) (Y := (Unit)))
private theorem fact578 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact577 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact579 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic190 _ _ _ _ _ _ _ _ _ _ fact553 Shared03.fact301 fact532 Shared03.fact283 fact538 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp7)) (Y := (Unit)))
private theorem fact580 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic4 _ _ fact578 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact581 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic118 _ _ _ fact540 («conditional_rule.sum-not-rigid-clauses» (X := (sp7)) (Y := (Unit)))
private theorem fact582 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := TopologyByExample.PolishInterlace.not_orderable_point
private theorem fact583 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic50 _ _ _ fact536 Shared03.fact280 («conditional_rule.sum-embeddable-in-real-line» (X := (sp7)) (Y := (Unit)))
private theorem fact584 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic50 _ _ _ fact542 Shared03.fact288 («conditional_rule.sum-dim-at-most-one» (X := (sp7)) (Y := (Unit)))
private theorem fact585 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic50 _ _ _ fact544 Shared03.fact289 («conditional_rule.sum-finite-dimensional» (X := (sp7)) (Y := (Unit)))
private theorem fact586 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic50 _ _ _ fact546 Shared03.fact286 («conditional_rule.sum-countable-dimensional» (X := (sp7)) (Y := (Unit)))
private theorem fact587 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic50 _ _ _ fact550 Shared03.fact305 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp7)) (Y := (Unit)))
private theorem fact588 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic50 _ _ _ fact535 Shared03.fact284 («conditional_rule.sum-completely-metrizable» (X := (sp7)) (Y := (Unit)))
private theorem fact589 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic50 _ _ _ fact553 Shared03.fact301 («conditional_rule.sum-separable» (X := (sp7)) (Y := (Unit)))
-- 0000000000000000010000000000000: sum(hilbert-cube, infinite-cage)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) := ⟨fact2, fact3, fact5, fact6, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact7, fact16, fact17, fact20, fact22, fact24, fact25, fact34, fact35, fact36, fact42, fact43, fact44, fact46, fact45, fact47, fact48, fact49, fact50⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) = (fun i ↦ (131072 : Nat).testBit i.val) :=
  Core.mk_realises 131072 (dec_false fact2) (dec_false fact3) (dec_false fact5) (dec_false fact6) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact7) (dec_false fact16) (dec_false fact17) (dec_false fact20) (dec_false fact22) (dec_true fact24) (dec_false fact25) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact46) (dec_false fact45) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131072 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), inferInstance, ⟨fact51, fact52⟩, realises9⟩
-- 0000000000000000110000000000000: product(sum(cantor-set, discrete-naturals), hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact56, fact57, fact58, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (196608 : Nat).testBit i.val) :=
  Core.mk_realises 196608 (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_true fact73) (dec_true fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196608 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact88, fact89⟩, realises16⟩
-- 0010000000000000110000000000000: product(discrete-naturals, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((ℕ) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (196612 : Nat).testBit i.val) :=
  Core.mk_realises 196612 (dec_false fact91) (dec_false fact92) (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_true fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196612 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact122, fact123⟩, realises17⟩
-- 0000000000000001110000000000000: sum(cantor-set, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact124, fact125, fact126, fact127, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact128, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229376 : Nat).testBit i.val) :=
  Core.mk_realises 229376 (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact128) (dec_false fact137) (dec_false fact138) (dec_true fact139) (dec_true fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229376 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact156, fact157⟩, realises18⟩
-- 0010000000000001110000000000000: product(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow ((Bool) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229380 : Nat).testBit i.val) :=
  Core.mk_realises 229380 (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_true fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229380 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact190, fact191⟩, realises19⟩
-- 0000000000000000110100000000000: sum(sum(cantor-set, discrete-naturals), hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact192, fact193, fact194, fact195, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact196, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact219, fact218, fact220, fact221, fact222, fact223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (720896 : Nat).testBit i.val) :=
  Core.mk_realises 720896 (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact196) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_true fact208) (dec_true fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact219) (dec_false fact218) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720896 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact224, fact225⟩, realises31⟩
-- 0010000000000000110100000000000: sum(discrete-naturals, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact226, fact227, fact228, fact229, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact230, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact253, fact252, fact254, fact255, fact256, fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (720900 : Nat).testBit i.val) :=
  Core.mk_realises 720900 (dec_false fact226) (dec_false fact227) (dec_true fact228) (dec_false fact229) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact230) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_true fact243) (dec_false fact244) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact253) (dec_false fact252) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720900 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact258, fact259⟩, realises32⟩
-- 0010000000000001110100000000000: sum(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact260, fact261, fact262, fact263, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact264, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (753668 : Nat).testBit i.val) :=
  Core.mk_realises 753668 (dec_false fact260) (dec_false fact261) (dec_true fact262) (dec_false fact263) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact264) (dec_false fact273) (dec_false fact274) (dec_true fact275) (dec_true fact276) (dec_true fact277) (dec_false fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753668 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact291, fact292⟩, realises34⟩
-- 0000000000000000010100000000001: sum(infinite-broom, pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(PreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (SigmaCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) := ⟨fact295, fact296, fact298, fact299, fact301, fact303, fact305, fact307, fact312, fact316, fact319, fact321, fact300, fact322, fact323, fact325, fact327, fact329, fact335, fact336, fact337, fact338, fact344, fact345, fact347, fact350, fact349, fact351, fact352, fact353, fact362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  Core.mk_realises 1074397184 (dec_false fact295) (dec_false fact296) (dec_false fact298) (dec_false fact299) (dec_false fact301) (dec_false fact303) (dec_false fact305) (dec_false fact307) (dec_false fact312) (dec_false fact316) (dec_false fact319) (dec_false fact321) (dec_false fact300) (dec_false fact322) (dec_false fact323) (dec_false fact325) (dec_false fact327) (dec_true fact329) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_false fact344) (dec_false fact345) (dec_false fact347) (dec_false fact350) (dec_false fact349) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_true fact362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact363, fact364⟩, realises54⟩
-- 0000000000000000010000000000111: sum(plane, infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨fact367, fact368, fact369, fact370, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact371, fact380, fact381, fact382, fact383, fact384, fact385, fact387, fact388, fact389, fact393, fact394, fact395, fact397, fact396, fact398, fact399, fact401, fact402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  Core.mk_realises 1879179264 (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact371) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact397) (dec_false fact396) (dec_false fact398) (dec_true fact399) (dec_true fact401) (dec_true fact402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨fact403, fact404⟩, realises71⟩
-- 0010000000000000110000000000111: hyperbolic-region
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(PreconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (LocallyConnectedSpace TopologyByExample.HyperbolicRegion) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(DiscreteTopology TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion)) ∧ (¬(ContractibleSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HyperbolicRegion)) ∧ (¬(CompactSpace TopologyByExample.HyperbolicRegion)) ∧ (LocallyCompactSpace TopologyByExample.HyperbolicRegion) ∧ (SigmaCompactSpace TopologyByExample.HyperbolicRegion) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HyperbolicRegion) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HyperbolicRegion) := ⟨fact405, fact406, fact409, fact410, fact412, fact415, fact416, fact417, fact421, fact423, fact414, fact427, fact411, fact428, fact429, fact430, fact424, fact432, fact434, fact435, fact436, fact437, fact413, fact438, fact439, fact441, fact440, fact420, fact442, fact444, fact447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.HyperbolicRegion) = (fun i ↦ (1879244804 : Nat).testBit i.val) :=
  Core.mk_realises 1879244804 (dec_false fact405) (dec_false fact406) (dec_true fact409) (dec_false fact410) (dec_false fact412) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact421) (dec_false fact423) (dec_false fact414) (dec_false fact427) (dec_false fact411) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_true fact424) (dec_true fact432) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact413) (dec_false fact438) (dec_false fact439) (dec_false fact441) (dec_false fact440) (dec_false fact420) (dec_true fact442) (dec_true fact444) (dec_true fact447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244804 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HyperbolicRegion), inferInstance, ⟨fact448, fact449⟩, realises75⟩
-- 0000000000000000010000000001111: sum(product(cantor-set, comb-space), infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨fact452, fact453, fact454, fact455, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact456, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact477, fact478, fact479, fact481, fact480, fact482, fact483, fact484, fact485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  Core.mk_realises 2013396992 (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact456) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_true fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact481) (dec_false fact480) (dec_true fact482) (dec_true fact483) (dec_true fact484) (dec_true fact485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨fact486, fact487⟩, realises106⟩
-- 1000000000001000010000000001111: infinite-broom
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (PreconnectedSpace TopologyByExample.InfiniteBroom) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.InfiniteBroom)) ∧ (¬(DiscreteTopology TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.InfiniteBroom)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom) ∧ (¬(ContractibleSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom)) ∧ (¬(CompactSpace TopologyByExample.InfiniteBroom)) ∧ (¬(LocallyCompactSpace TopologyByExample.InfiniteBroom)) ∧ (SigmaCompactSpace TopologyByExample.InfiniteBroom) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom)) ∧ (¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.InfiniteBroom) := ⟨fact308, fact309, fact297, fact488, fact489, fact302, fact304, fact306, fact311, fact315, fact318, fact320, fact358, fact490, fact332, fact324, fact326, fact328, fact334, fact386, fact491, fact492, fact493, fact494, fact346, fact495, fact348, fact359, fact360, fact400, fact361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow (TopologyByExample.InfiniteBroom) = (fun i ↦ (2013401089 : Nat).testBit i.val) :=
  Core.mk_realises 2013401089 (dec_true fact308) (dec_false fact309) (dec_false fact297) (dec_false fact488) (dec_false fact489) (dec_false fact302) (dec_false fact304) (dec_false fact306) (dec_false fact311) (dec_false fact315) (dec_false fact318) (dec_false fact320) (dec_true fact358) (dec_false fact490) (dec_false fact332) (dec_false fact324) (dec_false fact326) (dec_true fact328) (dec_false fact334) (dec_false fact386) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact346) (dec_false fact495) (dec_false fact348) (dec_true fact359) (dec_true fact360) (dec_true fact400) (dec_true fact361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.InfiniteBroom), inferInstance, ⟨fact313, fact340⟩, realises109⟩
-- 0000000000001000000000000011111: interlaced-intervals-plus-baire
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness228 : (¬(PreconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)), @OrderTopology (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) := ⟨fact498, fact499, fact500, fact501, fact511, fact510, fact512, fact514, fact517, fact518, fact519, fact521, fact523, fact524, fact525, fact526, fact527, fact528, fact530, fact532, fact533, fact534, fact538, fact539, fact540, fact537, fact536, fact542, fact544, fact546, fact550⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises228 : Core.studyRow (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) = (fun i ↦ (2080378880 : Nat).testBit i.val) :=
  Core.mk_realises 2080378880 (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact511) (dec_false fact510) (dec_false fact512) (dec_false fact514) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact521) (dec_true fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact530) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact537) (dec_true fact536) (dec_true fact542) (dec_true fact544) (dec_true fact546) (dec_true fact550)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow228 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080378880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)), inferInstance, ⟨fact535, fact553⟩, realises228⟩
-- 0000000000001000000100000011111: interlaced-intervals-plus-baire-and-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness229 : (¬(PreconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(DiscreteTopology ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (¬(ContractibleSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(CompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit), @OrderTopology ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) := ⟨fact556, fact557, fact558, fact559, fact562, fact561, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises229 : Core.studyRow ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit) = (fun i ↦ (2080903168 : Nat).testBit i.val) :=
  Core.mk_realises 2080903168 (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact562) (dec_false fact561) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_true fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_true fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_true fact583) (dec_true fact584) (dec_true fact585) (dec_true fact586) (dec_true fact587)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080903168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit), inferInstance, ⟨fact588, fact589⟩, realises229⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
