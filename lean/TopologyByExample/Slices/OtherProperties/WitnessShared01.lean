/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.OtherProperties.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointBlowUp
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClopenTransversalSeed
import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedOrdinalFunctions
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DivisorMetacompactness
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.EllentuckAlmostDisjoint
public import TopologyByExample.Spaces.EllentuckBaire
public import TopologyByExample.Spaces.EllentuckCompactness
public import TopologyByExample.Spaces.EllentuckNormality
public import TopologyByExample.Spaces.FiniteSupportSequences
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PosetTwoZeros
import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableExtentEmbeddings
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubledCircleArcs
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MADLabelled
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleOriginArcs
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrdinalRayArcs
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PointAttachment
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.SquareConeArcs
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UpperMetacompactness
public import TopologyByExample.Theorems.WeightExamples
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 01).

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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared01
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact1 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact2 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact3 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact4 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic52 _ _ _ fact2 fact3 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact5 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact6 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact7 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact8 : NormalSpace TopologyByExample.Butterfly :=
  propLogic52 _ _ _ fact2 fact7 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact9 : R0Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact10 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic7 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact11 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact12 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact13 : ¬(CountablyCompactSpace TopologyByExample.Butterfly) :=
  propLogic27 _ _ _ fact7 fact1 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Butterfly)))
theorem fact14 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact15 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact16 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact17 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact18 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact19 : T25Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact18 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact20 : T2Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact19 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact21 : T1Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact20 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition22 : Nonempty TopologyByExample.Butterfly := by
  have h32 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h32
theorem fact23 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h33 : Nonempty TopologyByExample.Butterfly := condition22
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact24 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact25 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact24 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact26 : ¬(PreirreducibleSpace TopologyByExample.Butterfly) :=
  propLogic26 _ _ _ fact2 fact25 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact27 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact26 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact28 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact29 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact28 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact30 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact31 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact32 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic26 _ _ _ fact31 fact24 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact33 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic52 _ _ _ fact2 fact7 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact34 : ¬(SeqCompactSpace TopologyByExample.Butterfly) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact35 : T0Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact36 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ _ fact12 fact15 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact37 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact38 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic22 _ _ _ fact9 fact25 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact39 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ _ fact12 fact25 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact40 : Finite Bool :=
  have h64 : Finite Bool := inferInstance
  let : Finite Bool := h64
  (by
    let X := Bool
    let h_finite := h64
    exact (inferInstance))
theorem fact41 : CompactSpace Bool :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact42 : CompactSpace (ℕ → Bool) :=
  propLogic34 _ _ fact41 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact43 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact44 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h68 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h67 : CompletelyNormalSpace (ℕ → Bool) := propLogic4 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact43 h68
    exact h67
theorem fact45 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact46 : CompletelyRegularSpace Bool :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact47 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic34 _ _ fact46 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact48 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact49 : ¬(Subsingleton Bool) :=
  have h77 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h77
  (by
    let X := Bool
    let h_nontrivial := h77
    exact (not_subsingleton X))
theorem fact50 : ¬(PreconnectedSpace Bool) :=
  propLogic25 _ _ _ fact48 fact49 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact51 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic31 _ _ fact50 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact52 : CountablyCompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (ℕ → Bool)))
theorem fact53 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic89 _ _ fact49 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact54 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact55 : SecondCountableTopology Bool :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact56 : FirstCountableTopology Bool :=
  propLogic4 _ _ fact55 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact57 : FirstCountableTopology (ℕ → Bool) :=
  propLogic34 _ _ fact56 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact58 : TopologyByExample.ScatteredSpace Bool :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact59 : T0Space Bool :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition60 : Nonempty Bool := by
  have h97 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h97
  have h96 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h97
    exact (inferInstance))
  exact h96
theorem fact61 : TopologyByExample.HasClosedPoint Bool :=
  have _h98 : Nonempty Bool := condition60
  propLogic6 _ _ _ fact41 fact59 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact62 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic90 _ _ fact61 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact63 : SecondCountableTopology (ℕ → Bool) :=
  propLogic34 _ _ fact55 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact64 : LindelofSpace (ℕ → Bool) :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
theorem fact65 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic91 _ _ _ fact50 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact66 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact67 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic92 _ _ _ fact66 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact68 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact69 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic34 _ _ fact68 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact70 : NormalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact71 : ParacompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact72 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic31 _ _ fact66 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact73 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact74 : RegularSpace Bool :=
  propLogic3 _ _ fact46 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact75 : RegularSpace (ℕ → Bool) :=
  propLogic34 _ _ fact74 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact76 : TopologicalSpace.SeparableSpace Bool :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact77 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic34 _ _ fact76 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact78 : SeqCompactSpace Bool :=
  propLogic33 _ _ _ fact41 fact58 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact79 : SeqCompactSpace (ℕ → Bool) :=
  propLogic34 _ _ fact78 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem fact80 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic93 _ _ fact41 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact81 : TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool) :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℕ → Bool)))
theorem fact82 : T0Space (ℕ → Bool) :=
  propLogic34 _ _ fact59 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact83 : T2Space Bool :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact84 : T1Space Bool :=
  propLogic4 _ _ fact83 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact85 : T1Space (ℕ → Bool) :=
  propLogic34 _ _ fact84 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact86 : T2Space (ℕ → Bool) :=
  propLogic34 _ _ fact83 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact87 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact88 : TotallyDisconnectedSpace Bool :=
  propLogic94 _ _ _ _ fact41 fact54 fact87 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact89 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic34 _ _ fact88 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact90 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact91 : TotallySeparatedSpace Bool :=
  propLogic95 _ _ _ fact90 fact50 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact92 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic34 _ _ fact91 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact93 : T25Space Bool :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact94 : T25Space (ℕ → Bool) :=
  propLogic34 _ _ fact93 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact95 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic93 _ _ fact41 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact96 : ZeroDimensionalSpace Bool :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact97 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic34 _ _ fact96 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact98 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.arcConnectedSpace_circle
theorem fact99 : CompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.compactSpace
theorem fact100 : ¬(PrespectralSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_prespectralSpace
theorem fact101 : T1Space TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.t1Space
theorem fact102 : R0Space TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact103 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_semiregularSpace
theorem fact104 : ¬(RegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact105 : ¬(CompletelyRegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact106 : ¬(NormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic45 _ _ _ fact102 fact105 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact107 : ¬(CompletelyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact106 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact108 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact109 : PreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact108 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact110 : CountablyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact111 : LocallyCompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_locallyCompactSpace
theorem fact112 : ¬(ZeroDimensionalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic22 _ _ _ fact111 fact100 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact113 : ¬(DiscreteTopology TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact112 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact114 : SecondCountableTopology TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.secondCountableTopology
theorem fact115 : FirstCountableTopology TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact116 : FrechetUrysohnSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact115 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CircleTwoOrigins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition117 : Nonempty TopologyByExample.CircleTwoOrigins := by
  have h196 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  exact h196
theorem fact118 : TopologyByExample.HasClosedPoint TopologyByExample.CircleTwoOrigins :=
  have _h197 : Nonempty TopologyByExample.CircleTwoOrigins := condition117
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact119 : LindelofSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact120 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.locallyArcConnectedSpace
theorem fact121 : LocallyPathConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact120 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact122 : LocallyConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact123 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact124 : ¬(PerfectlyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact125 : TopologicalSpace.SeparableSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact114 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact126 : SequentialSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact127 : SeqCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic9 _ _ _ fact126 fact110 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact128 : SigmaCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact129 : T0Space TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact130 : WeaklyLocallyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact131 : ¬(T2Space TopologyByExample.CircleTwoOrigins) :=
  propLogic45 _ _ _ fact130 fact104 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact132 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic8 _ _ _ fact109 fact113 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact133 : ¬(TotallySeparatedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact134 : ¬(T25Space TopologyByExample.CircleTwoOrigins) :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact135 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact136 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact137 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic31 _ _ fact136 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact138 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic15 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact139 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact140 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact139 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact141 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact142 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic31 _ _ fact141 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact143 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic20 _ _ _ fact138 fact142 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition144 : Nonempty TopologyByExample.AttachedDispersionFan := by
  have h245 : Nonempty TopologyByExample.AttachedDispersionFan := ⟨TopologyByExample.PointAttachment.point TopologyByExample.KnasterKuratowski.apexPt⟩
  exact h245
theorem fact145 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h246 : Nonempty TopologyByExample.AttachedDispersionFan := condition144
  propLogic14 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact146 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact145 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact147 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact148 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact149 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact150 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact151 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic31 _ _ fact150 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact152 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact153 : FirstCountableTopology TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact152 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact154 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic34 _ _ fact153 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact155 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasClosedPoint
theorem fact156 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic3 _ _ fact155 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact157 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact152 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact158 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic34 _ _ fact157 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact159 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact160 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic4 _ _ fact159 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact161 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h273 : Nonempty TopologyByExample.AttachedDispersionFan := condition144
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact162 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact163 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic3 _ _ fact138 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact164 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
theorem fact165 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact166 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic31 _ _ fact165 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact167 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic10 _ _ _ fact163 fact166 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact168 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h285 : Nonempty TopologyByExample.AttachedDispersionFan := condition144
  propLogic14 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact169 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact170 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic31 _ _ fact169 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact171 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic31 _ _ fact135 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact172 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact173 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic34 _ _ fact172 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact174 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h296 : Nonempty TopologyByExample.AttachedDispersionFan := condition144
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact175 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h299 : Nonempty TopologyByExample.AttachedDispersionFan := condition144
  propLogic14 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact176 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h302 : Nonempty TopologyByExample.AttachedDispersionFan := condition144
  propLogic14 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact177 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact178 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact179 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic31 _ _ fact178 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact180 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h309 : Nonempty TopologyByExample.AttachedDispersionFan := condition144
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AttachedDispersionFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition181 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h313 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h314 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h313
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h314
  have h312 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h313
    let h_nonempty := h314
    exact (inferInstance))
  exact h312
theorem fact182 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h315 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition181
  propLogic14 _ («conditional_rule.closed-extension-not-arc-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact183 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h319 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h319
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact184 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic34 _ _ fact183 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact185 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact186 : TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic34 _ _ fact185 («conditional_rule.closed-extension-hereditarily-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact187 : CompletelyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact188 : ¬(RegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h328 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition181
  propLogic14 _ («conditional_rule.closed-extension-not-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact189 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact190 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact191 : PreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact190 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact192 : CountablyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact183 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact193 : CountablyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic34 _ _ fact192 («conditional_rule.closed-extension-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact194 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact195 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact194 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact196 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic34 _ _ fact195 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact197 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact198 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have _h347 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition181
  propLogic6 _ _ _ fact183 fact197 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact199 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact198 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact200 : SigmaCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact183 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact201 : LindelofSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact200 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact202 : LindelofSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic34 _ _ fact201 («conditional_rule.closed-extension-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact203 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact204 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact205 : ¬(T2Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h362 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition181
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact206 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact207 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact185 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact208 : TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic34 _ _ fact207 («conditional_rule.closed-extension-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact209 : NormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact208 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact210 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h372 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition181
  propLogic14 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact211 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h377 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h377
  have h378 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h377
    let h_countable_bounded := h378
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact212 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact213 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic31 _ _ fact212 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact214 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ («conditional_rule.closed-extension-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact215 : SeqCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ _ fact183 fact207 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact216 : SeqCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic34 _ _ fact215 («conditional_rule.closed-extension-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact217 : SigmaCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic34 _ _ fact200 («conditional_rule.closed-extension-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact218 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic34 _ _ fact197 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact219 : ¬(T1Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h392 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition181
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact220 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h395 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition181
  propLogic14 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact221 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h398 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition181
  propLogic14 _ («conditional_rule.closed-extension-not-totally-separated» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact222 : ¬(T25Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact223 : WeaklyLocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact183 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact224 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic34 _ _ fact223 («conditional_rule.closed-extension-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact225 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h407 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition181
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact226 : ¬(TopologyByExample.ArcConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.OrdinalRayArcs.closedRay.1
theorem fact227 : CompletelyNormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact185 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact228 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact185 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact229 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact228 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact230 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact212 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact231 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic20 _ _ _ fact229 fact230 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact232 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact233 : PreconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact232 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact234 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact235 : ¬(TopologyByExample.CountableDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic96 _ _ _ _ fact197 fact185 fact234 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-hereditarily-connected-implies-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact236 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact192 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact237 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact238 : LocallyPathConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact194 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact239 : LocallyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact238 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact240 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact237 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact241 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact242 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact243 : NormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact227 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact244 : ¬(R0Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic10 _ _ _ fact197 fact240 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact245 : ¬(PerfectlyNormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact244 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact246 : ¬(RegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact244 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact247 : ¬(TotallyDisconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact248 : ¬(TotallySeparatedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact241 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact249 : ¬(T25Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact241 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact250 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact251 : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h456 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h456
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem fact252 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h458 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h459 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h458
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h459
  have h460 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h458
    let h_uncountable := h459
    exact (inferInstance))
  let : Infinite ℝ := h460
  (by
    let X := ℝ
    let h_continuum := h458
    let h_uncountable := h459
    let h_infinite := h460
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact253 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact254 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact255 : TopologyByExample.HereditarilyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact256 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact257 : ∀ S : Set (Set (CofiniteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact256 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (CofiniteTopology ℝ)))
theorem fact258 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact259 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact253 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact260 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h474 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h475 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h474
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h475
  (by
    let X := ℝ
    let h_continuum := h474
    let h_uncountable := h475
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact261 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic8 _ _ _ fact259 fact260 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact262 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic97 _ _ _ _ _ fact255 fact257 fact258 fact261 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (CofiniteTopology ℝ)) (h2 := h2))
theorem fact263 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact262 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact264 : T0Space (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact265 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h485 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h486 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h485
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h486
  have h487 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h485
    let h_uncountable := h486
    exact (inferInstance))
  let : Infinite ℝ := h487
  (by
    let X := ℝ
    let h_continuum := h485
    let h_uncountable := h486
    let h_infinite := h487
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact266 : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact267 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogic25 _ _ _ fact264 fact266 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact268 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact269 : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h492 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h493 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h492
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h493
  have h494 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h492
    let h_uncountable := h493
    exact (inferInstance))
  let : Infinite ℝ := h494
  (by
    let X := ℝ
    let h_continuum := h492
    let h_uncountable := h493
    let h_infinite := h494
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition270 : Nonempty (CofiniteTopology ℝ) := by
  have h497 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h498 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h497
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h498
  have h499 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h497
    let h_uncountable := h498
    exact (inferInstance))
  let : Infinite ℝ := h499
  have h496 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h497
    let h_uncountable := h498
    let h_infinite := h499
    exact (inferInstance))
  exact h496
theorem fact271 : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have _h500 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact272 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h503 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h504 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h503
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h504
  have h505 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h503
    let h_uncountable := h504
    exact (inferInstance))
  let : Infinite ℝ := h505
  (by
    let X := ℝ
    let h_continuum := h503
    let h_uncountable := h504
    let h_infinite := h505
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact273 : SigmaCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact253 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact274 : LindelofSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact273 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact275 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h511 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h511
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact276 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact277 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact275 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact278 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact265 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact279 : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact251 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact280 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact281 : SeqCompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact282 : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact252 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact283 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic8 _ _ _ fact269 fact282 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact284 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact285 : WeaklyLocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact253 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact286 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic2 _ _ _ fact264 fact284 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact287 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_biconnected
theorem fact288 : CompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.compactSpace
theorem fact289 : PreirreducibleSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.preirreducible
theorem fact290 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact289 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact291 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.totallyPathDisconnected
theorem fact292 : ¬(Subsingleton TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact293 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic20 _ _ _ fact291 fact292 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact294 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact293 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact295 : ¬(NormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic10 _ _ _ fact290 fact294 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact296 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact295 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact297 : T1Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact291 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact298 : T0Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact297 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact299 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic25 _ _ _ fact290 fact292 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact300 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic26 _ _ _ fact298 fact299 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact301 : PreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact290 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact302 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_separable
theorem fact303 : ¬(Countable TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact302 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact304 : ∀ S : Set (Set TopologyByExample.CofiniteRightRayOmegaOnePlusOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact289 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact305 : CountablyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact288 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact306 : ¬(DiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic5 _ _ _ fact304 fact303 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (h1 := h1))
theorem fact307 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.weightAtMostContinuum
theorem fact308 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic26 _ _ _ fact307 fact302 (fun _ _ ↦ «conditional_rule.dyadic-weight-at-most-c-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact309 : ¬(SequentialSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
theorem fact310 : ¬(FrechetUrysohnSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact309 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact311 : ¬(FirstCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition312 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := by
  have h569 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := inferInstance
  exact h569
theorem fact313 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  have _h570 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := condition312
  propLogic4 _ _ fact297 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact314 : ¬(SecondCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact302 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact315 : ¬(IndiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact314 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact316 : SigmaCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact288 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact317 : LindelofSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact316 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact318 : LocallyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact289 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact319 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic23 _ _ _ fact301 fact293 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact320 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact288 fact308 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact321 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact305 fact311 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact322 : ¬(RegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact289 fact315 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact323 : SeqCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.seqCompactSpace
theorem fact324 : ¬(T2Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact289 fact292 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact325 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact301 fact306 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact326 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact327 : ¬(T25Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact328 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact288 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact329 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact301 fact315 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact330 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact331 : TopologicalSpace.MetrizableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact330 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact332 : ParacompactSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact331 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact333 : T2Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact331 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact334 : NormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic7 _ _ _ fact332 fact333 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact335 : TotallyDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact336 : T1Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact335 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact337 : T0Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact336 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact338 : ¬(TotallySeparatedSpace TopologyByExample.ClopenTransversalSeed.Space) := TopologyByExample.ClopenTransversalSeed.not_totallySeparatedSpace
theorem fact339 : ¬(ZeroDimensionalSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic2 _ _ _ fact337 fact338 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact340 : ¬(SigmaCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic98 _ _ _ _ _ fact334 fact333 fact335 fact339 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact341 : ¬(CompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic1 _ _ fact340 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact342 : PerfectlyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact331 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact343 : CompletelyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact342 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact344 : R0Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact336 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact345 : CompletelyRegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic7 _ _ _ fact334 fact344 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact346 : ¬(DiscreteTopology TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic1 _ _ fact339 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact347 : ¬(PreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic26 _ _ _ fact335 fact346 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact348 : SecondCountableTopology TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact349 : LindelofSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact348 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact350 : ¬(CountablyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic27 _ _ _ fact349 fact341 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact351 : FirstCountableTopology TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact348 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact352 : ¬(LocallyConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic45 _ _ _ fact335 fact346 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact353 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact335 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact354 : ¬(LocallyPathConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic27 _ _ _ fact353 fact346 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact355 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic0 _ _ fact347 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact356 : RegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact331 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact357 : TopologicalSpace.SeparableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact348 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact358 : ¬(SeqCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic5 _ _ _ fact331 fact341 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact359 : T25Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic9 _ _ _ fact337 fact356 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact360 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic99 _ _ _ _ fact333 fact335 fact339 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact361 : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.arcConnectedSpace
theorem fact362 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact363 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact364 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact365 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic6 _ _ _ fact362 fact364 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact366 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact365 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact367 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact361 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact368 : PreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact367 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact369 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact362 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact370 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact369 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact371 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact372 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact371 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact373 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact364 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition374 : Nonempty TopologyByExample.ConeLexicographicSquare := by
  have h673 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  exact h673
theorem fact375 : TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare :=
  have _h674 : Nonempty TopologyByExample.ConeLexicographicSquare := condition374
  propLogic4 _ _ fact373 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact376 : SigmaCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact362 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact377 : LindelofSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact376 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact378 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact379 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact380 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact381 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact380 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact382 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic6 _ _ _ fact362 fact364 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact383 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact362 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact384 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ _ fact364 fact383 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact385 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact386 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact385 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact387 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact372 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact388 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic9 _ _ _ fact387 fact369 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact389 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact373 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact390 : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic8 _ _ _ fact378 fact379 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact391 : ¬(TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic100 _ _ _ _ fact364 fact383 fact390 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact392 : ¬(TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 _ _ fact391 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact393 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic9 _ _ _ fact389 fact384 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact394 : T2Space TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact395 : ¬(NormalSpace TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_normalSpace
theorem fact396 : ¬(CompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic26 _ _ _ fact394 fact395 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact397 : ¬(CompletelyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic1 _ _ fact395 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact398 : TopologyByExample.ScatteredSpace TopologyByExample.DeletedOrdinalSquare := TopologyByExample.DeletedOrdinalSquare.scatteredSpace
theorem fact399 : T1Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic4 _ _ fact394 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact400 : TotallyDisconnectedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic33 _ _ _ fact398 fact399 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact401 : ¬(FirstCountableTopology TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_firstCountableTopology
theorem fact402 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact401 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact403 : ¬(DiscreteTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact404 : ¬(PreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic26 _ _ _ fact400 fact403 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact405 : ¬(∀ S : Set (Set TopologyByExample.DeletedOrdinalSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.DeletedOrdinalSquare.not_countableChainCondition
theorem fact406 : WeaklyLocallyCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact407 : RegularSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic7 _ _ _ fact394 fact406 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact408 : ¬(LindelofSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic20 _ _ _ fact407 fact395 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact409 : ZeroDimensionalSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact410 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic27 _ _ _ fact406 fact401 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact411 : ¬(LocallyConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic26 _ _ _ fact409 fact410 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact412 : ¬(LocallyPathConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact411 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact413 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact404 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact414 : ¬(SecondCountableTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact401 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact415 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact405 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact416 : SeqCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact417 : ¬(SigmaCompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact408 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact418 : T0Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic3 _ _ fact398 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact419 : TotallySeparatedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic52 _ _ _ fact409 fact418 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact420 : T25Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic9 _ _ _ fact418 fact407 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact421 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
theorem fact422 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h747 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h747
  have h748 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h747
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h748
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h747
    let h_infinite := h748
    exact (Infinite.not_finite))
theorem fact423 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic25 _ _ _ fact421 fact422 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact424 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact421 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact425 : CompletelyRegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact424 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact426 : ¬(Subsingleton TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact422 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact427 : ¬(PreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic25 _ _ _ fact421 fact426 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact428 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h759 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h759
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h759
    exact (not_countable))
theorem fact429 : ¬(∀ S : Set (Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic45 _ _ _ fact421 fact428 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h1 := h1))
theorem fact430 : ¬(∀ s : Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic27 _ _ _ fact421 fact428 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h2 := h2))
theorem fact431 : TopologyByExample.FullyT4Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact421 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact432 : ¬(CountablyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic45 _ _ _ fact431 fact423 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact433 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact421 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact434 : FirstCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact433 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact435 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact433 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact436 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact435 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition437 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h778 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h778
  have h779 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h778
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h779
  have h777 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h778
    let h_infinite := h779
    exact (inferInstance))
  exact h777
theorem fact438 : TopologyByExample.HasClosedPoint TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  have _h780 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition437
  propLogic4 _ _ fact436 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact439 : ¬(LindelofSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact430 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact440 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact421 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact441 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact421 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact442 : LocallyPathConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact440 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact443 : NormalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact431 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact444 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact427 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact445 : RegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact433 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact446 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact421 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact447 : ¬(SecondCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic22 _ _ _ fact446 fact428 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact448 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact429 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact449 : ¬(SeqCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic5 _ _ _ fact433 fact423 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact450 : ¬(SigmaCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact439 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact451 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact446 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact452 : TotallySeparatedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic52 _ _ _ fact424 fact451 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact453 : TotallyDisconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact454 : T25Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic9 _ _ _ fact451 fact445 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact455 : WeaklyLocallyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact421 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact456 : AlexandrovDiscrete TopologyByExample.DivisorTopology := inferInstance
theorem fact457 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_locallyRelativelyCompactSpace
theorem fact458 : ¬(CompactSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact457 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact459 : ¬(CompletelyNormalSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_completelyNormalSpace
theorem fact460 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_semiregularSpace
theorem fact461 : ¬(RegularSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DivisorTopology)))
theorem fact462 : ¬(CompletelyRegularSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact461 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact463 : TopologyByExample.UltraconnectedSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.ultraconnectedSpace
theorem fact464 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact463 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact465 : PreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact464 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact466 : Countable TopologyByExample.DivisorTopology := inferInstance
theorem fact467 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_countablyMetacompactSpace
theorem fact468 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact467 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact469 : ¬(CountablyCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact468 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact470 : FirstCountableTopology TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact456 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact471 : LindelofSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact466 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.DivisorTopology)))
theorem fact472 : LocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact456 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact473 : LocallyPathConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact456 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact474 : LocallyConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact473 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact475 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact467 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact476 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact461 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact477 : NormalSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact463 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact478 : ¬(PerfectlyNormalSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact459 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact479 : TopologyByExample.ScatteredSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.scatteredSpace
theorem fact480 : SecondCountableTopology TopologyByExample.DivisorTopology :=
  propLogic33 _ _ _ fact466 fact470 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact481 : TopologicalSpace.SeparableSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact466 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.DivisorTopology)))
theorem fact482 : ¬(SeqCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact483 : SigmaCompactSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact466 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact484 : T0Space TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact479 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DivisorTopology)))
theorem fact485 : ¬(T1Space TopologyByExample.DivisorTopology) :=
  propLogic8 _ _ _ fact466 fact475 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact486 : ¬(T2Space TopologyByExample.DivisorTopology) :=
  propLogic5 _ _ _ fact483 fact475 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact487 : ¬(TotallyDisconnectedSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact485 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.DivisorTopology)))
theorem fact488 : ¬(TotallySeparatedSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact486 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact489 : ¬(T25Space TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact486 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact490 : WeaklyLocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact472 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact491 : ¬(ZeroDimensionalSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact462 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact492 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_weaklyLocallyCompactSpace
theorem fact493 : ¬(CompactSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact494 : ¬(NormalSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_normalSpace
theorem fact495 : ¬(CompletelyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact494 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact496 : ZeroDimensionalSpace TopologyByExample.Ellentuck := inferInstance
theorem fact497 : CompletelyRegularSpace TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact496 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact498 : ¬(∀ S : Set (Set TopologyByExample.Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.Ellentuck.not_countableChainCondition
theorem fact499 : ¬(∀ s : Set TopologyByExample.Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.Ellentuck.not_countableExtent
theorem fact500 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_countablyParacompactSpace
theorem fact501 : ¬(CountablyCompactSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact500 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact502 : FirstCountableTopology TopologyByExample.Ellentuck := inferInstance
theorem fact503 : ¬(LindelofSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact499 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Ellentuck)))
theorem fact504 : ¬(PerfectlyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact500 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact505 : ¬(LocallyConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic26 _ _ _ fact496 fact504 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact506 : ¬(LocallyPathConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact507 : RegularSpace TopologyByExample.Ellentuck :=
  propLogic3 _ _ fact497 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact508 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact498 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ellentuck)))
theorem fact509 : ¬(SecondCountableTopology TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact508 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact510 : ¬(SigmaCompactSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact503 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact511 : T1Space TopologyByExample.Ellentuck := inferInstance
theorem fact512 : T0Space TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact511 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact513 : TotallySeparatedSpace TopologyByExample.Ellentuck :=
  propLogic52 _ _ _ fact496 fact512 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Ellentuck)))
theorem fact514 : T2Space TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact513 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact515 : T25Space TopologyByExample.Ellentuck :=
  propLogic3 _ _ fact513 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Ellentuck)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact516 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h906 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h905 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic3 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact48 h906
    exact h905
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact517 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h907 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h904 : CompletelyNormalSpace Bool := propLogic4 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact516 h907
    exact h904
theorem fact518 : CountablyCompactSpace Bool :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact519 : TopologyByExample.FullyT4Space Bool :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact520 : LindelofSpace Bool :=
  propLogic4 _ _ fact55 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Bool)))
theorem fact521 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact522 : LocallyConnectedSpace Bool :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact523 : LocallyPathConnectedSpace Bool :=
  propLogic3 _ _ fact521 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact524 : NormalSpace Bool :=
  propLogic3 _ _ fact519 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact525 : PerfectlyNormalSpace Bool :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
theorem fact526 : SigmaCompactSpace Bool :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact527 : WeaklyLocallyCompactSpace Bool :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact528 : TopologyByExample.ArcConnectedSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.arcConnectedSpace
theorem fact529 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportSequences)) := TopologyByExample.FiniteSupportSequences.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition530 : Nonempty TopologyByExample.FiniteSupportSequences := by
  have h929 : Nonempty TopologyByExample.FiniteSupportSequences := inferInstance
  exact h929
theorem fact531 : ¬(BaireSpace TopologyByExample.FiniteSupportSequences) :=
  have _h930 : Nonempty TopologyByExample.FiniteSupportSequences := condition530
  propLogic1 _ _ fact529 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact532 : TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.metrizableSpace
theorem fact533 : RegularSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact532 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact534 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic45 _ _ _ fact533 fact531 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact535 : ¬(CompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic1 _ _ fact534 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact536 : PerfectlyNormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact532 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact537 : CompletelyNormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact536 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact538 : TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact528 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact539 : PreconnectedSpace TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact538 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact540 : FirstCountableTopology TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact532 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact541 : T2Space TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact532 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact542 : T1Space TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact541 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact543 : TopologyByExample.HasClosedPoint TopologyByExample.FiniteSupportSequences :=
  have _h953 : Nonempty TopologyByExample.FiniteSupportSequences := condition530
  propLogic4 _ _ fact542 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact544 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.FiniteSupportSequences) :=
  propLogic1 _ _ fact529 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact545 : SigmaCompactSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.sigmaCompactSpace
theorem fact546 : LindelofSpace TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact545 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact547 : ParacompactSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact532 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact548 : NormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic7 _ _ _ fact547 fact541 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact549 : TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportSequences :=
  propLogic9 _ _ _ fact532 fact546 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact550 : SecondCountableTopology TopologyByExample.FiniteSupportSequences :=
  propLogic6 _ _ _ fact532 fact549 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact551 : ¬(SeqCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic0 _ _ fact534 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact552 : ¬(Subsingleton TopologyByExample.FiniteSupportSequences) :=
  have _h970 : Nonempty TopologyByExample.FiniteSupportSequences := condition530
  propLogic0 _ _ fact544 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact553 : T0Space TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact542 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact554 : ¬(TotallyDisconnectedSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic8 _ _ _ fact539 fact552 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact555 : ¬(TotallySeparatedSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic0 _ _ fact554 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact556 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic5 _ _ _ fact533 fact531 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact557 : ¬(ZeroDimensionalSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic2 _ _ _ fact553 fact555 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact558 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact559 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact560 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic4 _ _ fact559 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact561 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact562 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact561 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact563 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic22 _ _ _ fact560 fact562 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact564 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic10 _ _ _ fact558 fact563 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact565 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact564 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact566 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic20 _ _ _ fact558 fact562 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact567 : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
theorem fact568 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic25 _ _ _ fact558 fact567 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact569 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact570 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition571 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h999 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h999
theorem fact572 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h1000 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition571
  propLogic4 _ _ fact570 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact573 : ¬(LindelofSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic20 _ _ _ fact559 fact564 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact574 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact575 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic0 _ _ fact568 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact576 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact575 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact577 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact578 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic0 _ _ fact565 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact579 : ¬(SecondCountableTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic101 _ _ _ _ fact559 fact569 fact576 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact580 : T0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic4 _ _ fact570 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact581 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ _ fact577 fact567 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact582 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact581 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact583 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic0 _ _ fact568 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact584 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic5 _ _ _ fact559 fact566 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact585 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic8 _ _ _ fact574 fact561 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact586 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic15 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact587 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact588 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic39 _ _ _ fact586 fact587 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact589 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact590 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact589 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact591 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact590 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact592 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic34 _ _ fact591 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact593 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic39 _ _ _ fact586 fact592 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition594 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h1040 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h1040
theorem fact595 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1041 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition594
  propLogic14 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact596 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic55 _ _ _ fact586 fact595 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact597 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact598 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic39 _ _ _ fact586 fact597 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact599 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact600 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact599 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact601 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic34 _ _ fact600 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact602 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic39 _ _ _ fact586 fact601 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact603 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic15 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact604 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic43 _ _ _ fact586 fact603 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact605 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact606 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic34 _ _ fact605 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact607 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic43 _ _ _ fact586 fact606 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact608 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact609 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact610 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic25 _ _ _ fact599 fact609 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact611 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact610 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact612 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic27 _ _ _ fact608 fact611 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact613 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic31 _ _ fact612 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact614 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic56 _ _ _ fact586 fact613 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact615 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1075 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition594
  propLogic14 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact616 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic56 _ _ _ fact586 fact615 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact617 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic1 _ _ fact616 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact618 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic15 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact619 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic43 _ _ _ fact586 fact618 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact620 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1085 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition594
  propLogic14 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact621 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic56 _ _ _ fact586 fact620 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact622 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic34 _ _ fact599 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact623 : SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic43 _ _ _ fact586 fact622 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact624 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact599 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact625 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic34 _ _ fact624 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact626 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic43 _ _ _ fact586 fact625 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact627 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic15 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact628 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic43 _ _ _ fact586 fact627 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact629 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic15 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact630 : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic43 _ _ _ fact586 fact629 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact631 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic57 _ _ fact586 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact632 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic0 _ _ fact631 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact633 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic15 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact634 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic43 _ _ _ fact586 fact633 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact635 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic45 _ _ _ fact634 fact616 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact636 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic57 _ _ fact586 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact637 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic1 _ _ fact636 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact638 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic0 _ _ fact635 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact639 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic0 _ _ fact635 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact640 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic57 _ _ fact586 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact641 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic15 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact642 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact643 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact642 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact644 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic34 _ _ fact643 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact645 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic39 _ _ _ fact641 fact644 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition646 : Nonempty TopologyByExample.CountableBouquet := by
  have h1136 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h1136
theorem fact647 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h1137 : Nonempty TopologyByExample.CountableBouquet := condition646
  propLogic14 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact648 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic55 _ _ _ fact641 fact647 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact649 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact650 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic39 _ _ _ fact641 fact649 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact651 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact652 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic31 _ _ fact651 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact653 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic55 _ _ _ fact641 fact652 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact654 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic15 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact655 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic43 _ _ _ fact641 fact654 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact656 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact657 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact656 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact658 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic34 _ _ fact657 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact659 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic43 _ _ _ fact641 fact658 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact660 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.locallyArcConnectedSpace
theorem fact661 : LocallyPathConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact660 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact662 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic34 _ _ fact661 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact663 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic43 _ _ _ fact641 fact662 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact664 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h1167 : Nonempty TopologyByExample.CountableBouquet := condition646
  propLogic14 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact665 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic56 _ _ _ fact641 fact664 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact666 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic1 _ _ fact665 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact667 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic15 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact668 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic43 _ _ _ fact641 fact667 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact669 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h1177 : Nonempty TopologyByExample.CountableBouquet := condition646
  propLogic14 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact670 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic56 _ _ _ fact641 fact669 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact671 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic0 _ _ fact651 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact672 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic31 _ _ fact671 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact673 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic56 _ _ _ fact641 fact672 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact674 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact675 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic34 _ _ fact674 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CountableBouquet)))
theorem fact676 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic43 _ _ _ fact641 fact675 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact677 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic15 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact678 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic43 _ _ _ fact641 fact677 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact679 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic57 _ _ fact641 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact680 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic0 _ _ fact679 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact681 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic15 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact682 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic43 _ _ _ fact641 fact681 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact683 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic45 _ _ _ fact682 fact665 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact684 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic57 _ _ fact641 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact685 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic1 _ _ fact684 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact686 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic0 _ _ fact683 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact687 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic0 _ _ fact683 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact688 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic57 _ _ fact641 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact689 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact690 : T1Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact689 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition691 : Nonempty TopologyByExample.ContinuumCube := by
  have h1219 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h1219
theorem fact692 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h1220 : Nonempty TopologyByExample.ContinuumCube := condition691
  propLogic4 _ _ fact690 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact693 : TopologyByExample.HasClosedPoint ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic58 _ _ _ fact692 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact694 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact695 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact694 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact696 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact695 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact697 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact696 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact698 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic59 _ _ _ fact693 fact697 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact699 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact700 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic30 _ _ _ fact699 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact701 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic59 _ _ _ fact693 fact700 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact702 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact703 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact704 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic10 _ _ _ fact702 fact703 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact705 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact704 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact706 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact705 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact707 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact706 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact708 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic59 _ _ _ fact693 fact707 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact709 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact710 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact709 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact711 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact712 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact711 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact713 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact710 fact712 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact714 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact693 fact713 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact715 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact716 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic16 _ _ fact715 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact717 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic17 _ _ _ _ fact709 fact690 fact716 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact718 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic30 _ _ _ fact717 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact719 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic59 _ _ _ fact693 fact718 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact720 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact694 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact721 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact693 fact720 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact722 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact705 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact723 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact693 fact722 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact724 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic1 _ _ fact723 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact725 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ _ fact709 fact689 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact726 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact727 : NormalSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact726 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact728 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact725 fact727 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact729 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact693 fact728 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact730 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact699 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact731 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic30 _ _ _ fact730 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact732 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact693 fact731 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact733 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact717 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact734 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic30 _ _ _ fact733 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact735 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact693 fact734 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact736 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact737 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact738 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact736 fact737 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact739 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact693 fact738 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact740 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact741 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic30 _ _ _ fact740 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact742 : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact693 fact741 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact743 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact695 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact744 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact693 fact743 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact745 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic57 _ _ fact693 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact746 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic0 _ _ fact745 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact747 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact709 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact748 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact749 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact747 fact748 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact750 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact693 fact749 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact751 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic45 _ _ _ fact750 fact723 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact752 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic0 _ _ fact751 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact753 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact754 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact753 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact755 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact754 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact756 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact757 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact756 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact758 : AlexandrovDiscrete (WithTopology (ℝ) ⊤) :=
  propLogic7 _ _ _ fact755 fact757 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithTopology (ℝ) ⊤)))
theorem fact759 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact760 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact756 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact761 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact760 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact762 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact757 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact763 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact756 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact764 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact760 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact765 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h1338 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1338
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1338
    exact (not_subsingleton X))
theorem fact766 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic10 _ _ _ fact756 fact765 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact767 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact768 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact767 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact769 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact756 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact770 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ _ fact769 fact765 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact771 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact770 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact772 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact756 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact773 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact772 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact774 : TopologyByExample.PSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact758 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (WithTopology (ℝ) ⊤)))
theorem fact775 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact762 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact776 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact767 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact777 : SigmaCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact759 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact778 : TopologyByExample.SigmaLocallyFiniteBase (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact767 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (WithTopology (ℝ) ⊤)))
theorem fact779 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ _ fact756 fact765 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact780 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact779 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact781 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ _ fact763 fact766 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact782 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact770 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact783 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact770 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact784 : WeaklyLocallyCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact759 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact785 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact786 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_biconnected
theorem fact787 : ¬(Subsingleton TopologyByExample.IntegerBroom) :=
  propLogic0 _ _ fact786 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact788 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic25 _ _ _ fact785 fact787 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact789 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact790 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact791 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact792 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact791 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact793 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact792 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact794 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact795 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact794 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact796 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact795 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact797 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact789 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact798 : FirstCountableTopology TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.firstCountableTopology
theorem fact799 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition800 : Nonempty TopologyByExample.IntegerBroom := by
  have h1390 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h1390
theorem fact801 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h1391 : Nonempty TopologyByExample.IntegerBroom := condition800
  propLogic6 _ _ _ fact789 fact799 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact802 : LindelofSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact785 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.IntegerBroom)))
theorem fact803 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact804 : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic0 _ _ fact803 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact805 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact792 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact806 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact794 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact807 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic0 _ _ fact790 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact808 : SecondCountableTopology TopologyByExample.IntegerBroom :=
  propLogic33 _ _ _ fact785 fact798 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.IntegerBroom)))
theorem fact809 : TopologicalSpace.SeparableSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact785 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.IntegerBroom)))
theorem fact810 : SeqCompactSpace TopologyByExample.IntegerBroom :=
  propLogic6 _ _ _ fact789 fact794 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact811 : SigmaCompactSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact789 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact812 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic102 _ _ _ _ fact785 fact806 fact807 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact813 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact789 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact814 : ¬(T2Space TopologyByExample.IntegerBroom) :=
  propLogic45 _ _ _ fact813 fact792 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact815 : ¬(TotallyDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic0 _ _ fact812 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.IntegerBroom)))
theorem fact816 : ¬(TotallySeparatedSpace TopologyByExample.IntegerBroom) :=
  propLogic0 _ _ fact814 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact817 : ¬(T25Space TopologyByExample.IntegerBroom) :=
  propLogic0 _ _ fact814 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact818 : ¬(ZeroDimensionalSpace TopologyByExample.IntegerBroom) :=
  propLogic0 _ _ fact793 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact819 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact820 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
theorem fact821 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic1 _ _ fact820 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact822 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact823 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact822 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact824 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact823 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact825 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact824 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact826 : ParacompactSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact823 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact827 : T2Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact823 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact828 : NormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic7 _ _ _ fact826 fact827 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact829 : RegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact823 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact830 : R0Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact829 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact831 : CompletelyRegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic7 _ _ _ fact828 fact830 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact832 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact819 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact833 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact832 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact834 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact835 : LindelofSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact834 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact836 : ¬(CountablyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic27 _ _ _ fact835 fact821 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact837 : FirstCountableTopology TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact834 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact838 : TopologyByExample.SubmetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact823 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact839 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact838 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact840 : T1Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact827 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition841 : Nonempty TopologyByExample.IrrationalCoordinatePlane := by
  have h1462 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  exact h1462
theorem fact842 : TopologyByExample.HasClosedPoint TopologyByExample.IrrationalCoordinatePlane :=
  have _h1463 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition841
  propLogic4 _ _ fact840 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact843 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
theorem fact844 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic0 _ _ fact821 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact845 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact846 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact845 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact847 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact846 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact848 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact834 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact849 : ¬(SeqCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ _ fact823 fact821 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact850 : T0Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact840 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact851 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic0 _ _ fact843 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact852 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic0 _ _ fact851 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact853 : T25Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic3 _ _ fact839 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact854 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
theorem fact855 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic8 _ _ _ fact833 fact844 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact856 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact857 : ¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact856 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact858 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact859 : PreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact858 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
theorem fact860 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact861 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact860 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact862 : CountablyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact861 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact863 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact864 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1499 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1498 : T2Space TopologyByExample.OmegaOne := propLogic3 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact863 h1499
    exact h1498
theorem fact865 : T1Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact864 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition866 : Nonempty TopologyByExample.OmegaOne := by
  have h1501 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1501
theorem fact867 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h1502 : Nonempty TopologyByExample.OmegaOne := condition866
  propLogic4 _ _ fact865 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact868 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact867 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact869 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic22 _ _ _ fact861 fact856 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact870 : ¬(LindelofSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact869 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact871 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic15 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact872 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1513 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h1512 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic9 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact863 fact861 h1513
    exact h1512
theorem fact873 : SeqCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact872 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact874 : ¬(SigmaCompactSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact869 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact875 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact874 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact876 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact877 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact876 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact878 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic31 _ _ fact856 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact879 : ¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic18 _ _ fact878 («conditional_rule.closed-extension-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact880 : T1Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic34 _ _ fact865 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition881 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := by
  have h1529 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h1529
theorem fact882 : ¬(NormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1530 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := condition881
  propLogic13 _ _ fact880 («conditional_rule.closed-extension-not-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact883 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact882 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition884 : Nonempty (ℕ → TopologyByExample.OmegaOne) := by
  have h1535 : Nonempty (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h1535
theorem fact885 : ¬(RegularSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1536 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition884
  propLogic14 _ («conditional_rule.closed-extension-not-regular» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact886 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact885 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact887 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic34 _ _ fact872 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact888 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact887 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact889 : CountablyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic12 _ _ fact888 («conditional_rule.closed-extension-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact890 : PreirreducibleSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic15 _ («conditional_rule.closed-extension-hyperconnected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact891 : ExtremallyDisconnected (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact890 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact892 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact893 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic34 _ _ fact892 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact894 : FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic12 _ _ fact893 («conditional_rule.closed-extension-first-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact895 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ fact869 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact896 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic18 _ _ fact895 («conditional_rule.closed-extension-lindelof» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact897 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact898 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact897 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact899 : ¬(T2Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1563 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition884
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact900 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact899 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact901 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1567 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition884
  propLogic14 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact902 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact903 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact902 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact904 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact903 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact905 : ¬(SecondCountableTopology (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic31 _ _ fact904 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact906 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic18 _ _ fact905 («conditional_rule.closed-extension-second-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact907 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic15 _ («conditional_rule.closed-extension-separable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact908 : SeqCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic12 _ _ fact887 («conditional_rule.closed-extension-sequentially-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact909 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic37 _ _ fact856 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact910 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic18 _ _ fact909 («conditional_rule.closed-extension-sigma-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact911 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact912 : T0Space TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact911 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact913 : T0Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic34 _ _ fact912 («conditional_rule.countable-power-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact914 : T0Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic12 _ _ fact913 («conditional_rule.closed-extension-t0» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact915 : ¬(T1Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1592 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition884
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact916 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1595 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition884
  propLogic14 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact917 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1598 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition884
  propLogic14 _ («conditional_rule.closed-extension-not-totally-separated» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact918 : ¬(T25Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic0 _ _ fact899 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact919 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic37 _ _ fact856 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact920 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic18 _ _ fact919 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact921 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1607 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition884
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact922 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact923 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact924 : CompactSpace Unit :=
  propLogic40 _ _ _ fact922 fact923 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact925 : Subsingleton Unit := inferInstance
theorem fact926 : IndiscreteTopology Unit :=
  propLogic4 _ _ fact925 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact927 : PerfectlyNormalSpace Unit :=
  propLogic3 _ _ fact926 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact928 : CompletelyNormalSpace Unit :=
  propLogic4 _ _ fact927 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact929 : CountablyCompactSpace Unit :=
  propLogic3 _ _ fact924 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact930 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact931 : DiscreteTopology Unit :=
  propLogic4 _ _ fact925 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact932 : ExtremallyDisconnected Unit :=
  propLogic3 _ _ fact931 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact933 : SecondCountableTopology Unit :=
  propLogic3 _ _ fact923 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact934 : FirstCountableTopology Unit :=
  propLogic4 _ _ fact933 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact935 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact936 : T0Space Unit :=
  propLogic3 _ _ fact935 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition937 : Nonempty Unit := by
  have h1630 : Nonempty Unit := inferInstance
  exact h1630
theorem fact938 : TopologyByExample.HasClosedPoint Unit :=
  have _h1631 : Nonempty Unit := condition937
  propLogic6 _ _ _ fact924 fact936 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact939 : LocallyConnectedSpace Unit :=
  propLogic3 _ _ fact930 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact940 : LocallyPathConnectedSpace Unit :=
  propLogic3 _ _ fact930 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-path-connected» (X := (Unit)))
theorem fact941 : T2Space Unit :=
  propLogic3 _ _ fact930 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact942 : NormalSpace Unit :=
  propLogic6 _ _ _ fact924 fact941 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact943 : SeqCompactSpace Unit :=
  propLogic3 _ _ fact926 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact944 : WeaklyLocallyCompactSpace Unit :=
  propLogic3 _ _ fact924 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact945 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact946 : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact947 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic34 _ _ fact946 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact948 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic15 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact949 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic15 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact950 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
theorem fact951 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact952 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic33 _ _ _ fact950 fact951 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact953 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
theorem fact954 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact953 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact955 : ¬(LocallyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic45 _ _ _ fact952 fact954 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact956 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic31 _ _ fact955 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact957 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact955 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact958 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic31 _ _ fact957 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact959 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic15 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact960 : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
theorem fact961 : CountablyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic4 _ _ fact960 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact962 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
theorem fact963 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact962 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact964 : ¬(LindelofSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic22 _ _ _ fact961 fact963 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact965 : ¬(SecondCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact964 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact966 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic31 _ _ fact965 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact967 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
theorem fact968 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic34 _ _ fact967 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact969 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic15 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact970 : T0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic4 _ _ fact951 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact971 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic34 _ _ fact970 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact972 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic15 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact973 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
theorem fact974 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic31 _ _ fact263 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℝ)))
theorem fact975 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1692 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℝ)))
theorem fact976 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℝ)))
theorem fact977 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact978 : ExtremallyDisconnected (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic35 _ _ fact272 («conditional_rule.open-extension-extremally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact979 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic31 _ _ fact260 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact980 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic15 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact981 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic15 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact982 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic34 _ _ fact276 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℝ)))
theorem fact983 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic34 _ _ fact277 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact984 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1711 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact985 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic15 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℝ)))
theorem fact986 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic15 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact987 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1718 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℝ)))
theorem fact988 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1721 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℝ)))
theorem fact989 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic31 _ _ fact280 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact990 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic34 _ _ fact256 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℝ)))
theorem fact991 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic15 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℝ)))
theorem fact992 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic15 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact993 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic34 _ _ fact264 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact994 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1734 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact995 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1737 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact996 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1740 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact997 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1743 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact998 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1746 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact999 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic15 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact1000 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1751 : Nonempty (CofiniteTopology ℝ) := condition270
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact1001 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic31 _ _ fact363 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1002 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1756 : Nonempty TopologyByExample.ConeLexicographicSquare := condition374
  propLogic14 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1003 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1004 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic34 _ _ fact371 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1005 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic15 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1006 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic15 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1007 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic34 _ _ fact378 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1008 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic31 _ _ fact379 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1009 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1771 : Nonempty TopologyByExample.ConeLexicographicSquare := condition374
  propLogic14 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1010 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic15 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1011 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic15 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1012 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1778 : Nonempty TopologyByExample.ConeLexicographicSquare := condition374
  propLogic14 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1013 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1781 : Nonempty TopologyByExample.ConeLexicographicSquare := condition374
  propLogic14 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1014 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic31 _ _ fact386 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1015 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic31 _ _ fact385 («conditional_rule.open-extension-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1016 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic15 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1017 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic34 _ _ fact389 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1018 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1792 : Nonempty TopologyByExample.ConeLexicographicSquare := condition374
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1019 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1795 : Nonempty TopologyByExample.ConeLexicographicSquare := condition374
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1020 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1798 : Nonempty TopologyByExample.ConeLexicographicSquare := condition374
  propLogic14 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1021 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h1806 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1806
  (by
    let X := ℝ
    let h_uncountable := h1806
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact1022 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact1021 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1023 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1024 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h1812 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1812
  have h1811 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h1812
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h1811
theorem fact1025 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have _h1813 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition1024
  propLogic4 _ _ fact1023 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1026 : TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact1023 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1027 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
theorem fact1028 : ¬(TopologyByExample.FixedPointProperty (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1027 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1029 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic24 _ _ _ _ fact1025 fact1026 fact1028 (fun _ _ _ ↦ «conditional_rule.ultraconnected-closed-point-d-space-implies-fixed-point-property» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1030 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic10 _ _ _ fact1022 fact1029 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1031 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1030 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1032 : Nonempty (WithTopology Bool ⊤) := by
  have h1823 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1823
  have h1822 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1823
    exact (inferInstance))
  exact h1822
theorem fact1033 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1824 : Nonempty (WithTopology Bool ⊤) := condition1032
  propLogic21 _ _ fact1031 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1034 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic31 _ _ fact1033 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1035 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := by
  have h1829 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition1024
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h1829
  have h1830 : Nonempty (WithTopology Bool ⊤) := condition1032
  let : Nonempty (WithTopology Bool ⊤) := h1830
  have h1828 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  exact h1828
theorem fact1036 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h1831 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1035
  propLogic14 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1037 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1038 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1039 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact1040 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic6 _ _ _ fact1039 fact1023 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1041 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact1042 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact1041 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1043 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic27 _ _ _ fact1040 fact1042 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1044 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1043 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1045 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1848 : Nonempty (WithTopology Bool ⊤) := condition1032
  propLogic21 _ _ fact1044 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1046 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic31 _ _ fact1045 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1047 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic15 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1048 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact1021 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1049 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1050 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact1049 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1051 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1050 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact1052 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic6 _ _ _ fact1048 fact1051 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1053 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic34 _ _ fact1052 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1054 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact1040 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1055 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic27 _ _ _ fact1054 fact1042 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1056 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1870 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition1024
  have _h1871 : Nonempty (WithTopology Bool ⊤) := condition1032
  propLogic66 _ _ _ fact1055 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1057 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic31 _ _ fact1056 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1058 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h1875 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1035
  propLogic14 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1059 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic15 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1060 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic15 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1061 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h1882 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1035
  propLogic14 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1062 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h1885 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1035
  propLogic14 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1063 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h1891 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1891
  (by
    let X := ℝ
    let h_uncountable := h1891
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact1064 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1063 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1065 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1893 : Nonempty (WithTopology Bool ⊤) := condition1032
  propLogic21 _ _ fact1064 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1066 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic31 _ _ fact1065 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1067 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1898 : Nonempty (WithTopology Bool ⊤) := condition1032
  propLogic21 _ _ fact1063 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1068 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic31 _ _ fact1067 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1069 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic15 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1070 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1907 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1907
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1907
    exact (not_subsingleton X))
theorem fact1071 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact1049 fact1070 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1072 : ¬(T0Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1909 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition1024
  have _h1910 : Nonempty (WithTopology Bool ⊤) := condition1032
  propLogic67 _ _ _ fact1071 («conditional_rule.product-t0» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1073 : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic31 _ _ fact1072 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1074 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h1914 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1035
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1075 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h1917 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1035
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1076 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h1920 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1035
  propLogic14 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1077 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h1923 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1035
  propLogic14 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1078 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h1926 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1035
  propLogic14 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1079 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic15 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1080 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h1931 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1035
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1081 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1082 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact1083 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact1082 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1084 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic31 _ _ fact1083 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1085 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := by
  have h1940 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  exact h1940
theorem fact1086 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1941 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1085
  propLogic14 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1087 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1088 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1089 : Nonempty TopologyByExample.LongRay := by
  have h1949 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1949
theorem fact1090 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1950 : Nonempty TopologyByExample.LongRay := condition1089
  propLogic21 _ _ fact717 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1091 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic31 _ _ fact1090 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1092 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic15 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1093 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic15 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1094 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1095 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact1094 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1096 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact1095 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1097 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact1098 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact1097 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1099 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1098 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1100 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact1096 fact1099 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1101 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic34 _ _ fact1100 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1102 : LocallyPathConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact1095 fact1098 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1103 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic34 _ _ fact1102 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1104 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1974 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1085
  propLogic14 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1105 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic15 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1106 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic15 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1107 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1981 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1085
  propLogic14 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1108 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h1984 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1085
  propLogic14 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1109 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact1110 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact1109 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact1111 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact1110 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1112 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1992 : Nonempty TopologyByExample.ContinuumCube := condition691
  propLogic21 _ _ fact1111 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1113 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic31 _ _ fact1112 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1114 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1997 : Nonempty TopologyByExample.ContinuumCube := condition691
  propLogic21 _ _ fact1110 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1115 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic31 _ _ fact1114 («conditional_rule.open-extension-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1116 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic15 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1117 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic15 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1118 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1119 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h2009 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h2008 : T2Space TopologyByExample.LongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact1118 h2009
    exact h2008
theorem fact1120 : T1Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact1119 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact1121 : T0Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact1120 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact1122 : T0Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact690 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact1123 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact1121 fact1122 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1124 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic34 _ _ fact1123 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1125 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2017 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1085
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1126 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2020 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1085
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1127 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2023 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1085
  propLogic14 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1128 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2026 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1085
  propLogic14 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1129 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2029 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1085
  propLogic14 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1130 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic15 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1131 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2034 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1085
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1132 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact1133 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1132 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1134 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1135 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2039 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h2038 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic4 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact1134 h2039
    exact h2038
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1136 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2043 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h2042 : T2Space TopologyByExample.OpenLongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact1134 h2043
    exact h2042
theorem fact1137 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact1138 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic7 _ _ _ fact1136 fact1137 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1139 : CompletelyRegularSpace TopologyByExample.OpenLongRay :=
  propLogic7 _ _ _ fact1138 fact1137 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1140 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact1141 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact1140 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1142 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact1143 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact1144 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact1145 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1144 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact1146 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact1147 : T1Space TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact1136 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1148 : Nonempty TopologyByExample.OpenLongRay := by
  have h2053 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h2053
theorem fact1149 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h2054 : Nonempty TopologyByExample.OpenLongRay := condition1148
  propLogic4 _ _ fact1147 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact1150 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact1151 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1150 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1152 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact1153 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic28 _ _ _ fact1143 fact1152 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1154 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact1155 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact1154 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1156 : LocallyConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact1155 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1157 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1150 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1158 : NormalSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact1135 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1159 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact1142 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact1160 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1159 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact1161 : ¬(SeqCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact1132 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1162 : ¬(SigmaCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact1153 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenLongRay)))
theorem fact1163 : T0Space TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact1147 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1164 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ _ fact1141 fact1145 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1165 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact1164 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1166 : T25Space TopologyByExample.OpenLongRay :=
  propLogic9 _ _ _ fact1163 fact1138 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact1167 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ _ fact1141 fact1151 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1168 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1169 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact1170 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact1171 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1170 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1172 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic10 _ _ _ fact1169 fact1171 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1173 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact1174 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1175 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1176 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1177 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1176 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1178 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1175 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1179 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ _ fact1177 fact1178 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1180 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact1179 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1181 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1182 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1181 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1183 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1182 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1184 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1174 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1185 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1184 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1186 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1168 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1187 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1169 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1188 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2111 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2111
theorem fact1189 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h2112 : Nonempty TopologyByExample.PosetTwoZeros := condition1188
  propLogic6 _ _ _ fact1174 fact1187 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1190 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1173 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1191 : LindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1176 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1192 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1181 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1193 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1168 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1194 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact1178 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1195 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1196 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic33 _ _ _ fact1195 fact1182 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1197 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1196 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1198 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic33 _ _ _ fact1176 fact1186 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1199 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1176 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1200 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic33 _ _ _ fact1174 fact1169 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1201 : SigmaCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1174 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1202 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic102 _ _ _ _ fact1176 fact1195 fact1178 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1203 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1190 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1204 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1203 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1205 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1174 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1206 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic8 _ _ _ fact1192 fact1178 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1207 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2148 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2148
  have h2149 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2148
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2149
  have h2150 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2150
  have h2151 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2151
  have h2152 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2148
    let h_nonempty := h2149
    let h_no_bot := h2150
    let h_countable := h2151
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2148
    let h_nonempty := h2149
    let h_no_bot := h2150
    let h_countable := h2151
    let h_countable_coinitial := h2152
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact1208 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact1207 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1209 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1210 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact1209 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1211 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1209 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1212 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact1213 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h2164 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2164
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2164
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1214 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic26 _ _ _ fact1212 fact1213 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1215 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic8 _ _ _ fact1211 fact1214 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1216 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact1215 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1217 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h2169 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2169
  (by
    let X := ℕᵒᵈ
    let h_countable := h2169
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1218 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2171 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2171
  have h2172 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2171
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2172
  have h2173 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2173
  have h2174 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2174
  have h2175 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2171
    let h_nonempty := h2172
    let h_no_bot := h2173
    let h_countable := h2174
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2171
    let h_nonempty := h2172
    let h_no_bot := h2173
    let h_countable := h2174
    let h_countable_coinitial := h2175
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1219 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic0 _ _ fact1218 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1220 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h2179 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2179
  have h2180 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h2179
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h2179
    let h_countable_cofinal_below := h2180
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
theorem fact1221 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1209 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1222 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact1221 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1223 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1210 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1224 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic0 _ _ fact1219 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1225 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic33 _ _ _ fact1217 fact1220 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1226 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1209 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1227 : WeaklyLocallyCompactSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem fact1228 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic8 _ _ _ fact1222 fact1224 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1229 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
theorem fact1230 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
theorem fact1231 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic103 _ _ _ fact1229 fact1230 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
theorem fact1232 : CompactSpace (Ultrafilter ℕ) := inferInstance
theorem fact1233 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
theorem fact1234 : T2Space (Ultrafilter ℕ) := inferInstance
theorem fact1235 : TopologyByExample.RealcompactSpace (Ultrafilter ℕ) :=
  propLogic6 _ _ _ fact1232 fact1234 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (Ultrafilter ℕ)))
theorem fact1236 : CompletelyRegularSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1235 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (Ultrafilter ℕ)))
theorem fact1237 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1232 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
theorem fact1238 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
theorem fact1239 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic1 _ _ fact1238 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
theorem fact1240 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
theorem fact1241 : T1Space (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1234 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)))
theorem fact1242 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic17 _ _ _ _ fact1232 fact1241 fact1231 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (Ultrafilter ℕ)))
theorem fact1243 : NormalSpace (Ultrafilter ℕ) :=
  propLogic6 _ _ _ fact1232 fact1234 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Ultrafilter ℕ)))
theorem fact1244 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
theorem fact1245 : ¬(TopologyByExample.UltraconnectedSpace (Ultrafilter ℕ)) :=
  propLogic8 _ _ _ fact1232 fact1244 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
theorem fact1246 : ¬(TopologyByExample.StronglyConnectedSpace (Ultrafilter ℕ)) :=
  propLogic23 _ _ _ fact1243 fact1245 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (Ultrafilter ℕ)))
theorem fact1247 : ¬(PreirreducibleSpace (Ultrafilter ℕ)) :=
  propLogic1 _ _ fact1246 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Ultrafilter ℕ)))
theorem fact1248 : SigmaCompactSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1232 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Ultrafilter ℕ)))
theorem fact1249 : LindelofSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1248 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Ultrafilter ℕ)))
theorem fact1250 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic33 _ _ _ fact1240 fact1234 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)))
theorem fact1251 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1250 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)))
theorem fact1252 : ¬(LocallyConnectedSpace (Ultrafilter ℕ)) :=
  propLogic45 _ _ _ fact1251 fact1239 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact1253 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic6 _ _ _ fact1240 fact1234 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
theorem fact1254 : TopologyByExample.TotallyPathDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1253 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Ultrafilter ℕ)))
theorem fact1255 : ¬(LocallyPathConnectedSpace (Ultrafilter ℕ)) :=
  propLogic27 _ _ _ fact1254 fact1239 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact1256 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1232 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact1257 : RegularSpace (Ultrafilter ℕ) :=
  propLogic7 _ _ _ fact1234 fact1256 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
theorem fact1258 : ¬(SecondCountableTopology (Ultrafilter ℕ)) :=
  propLogic0 _ _ fact1242 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Ultrafilter ℕ)))
theorem fact1259 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
theorem fact1260 : T0Space (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1241 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Ultrafilter ℕ)))
theorem fact1261 : T25Space (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1250 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Ultrafilter ℕ)))
theorem fact1262 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic47 _ _ _ _ fact1234 fact1251 fact1256 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
theorem fact1263 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_less_than_continuum
theorem fact1264 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_continuum
theorem fact1265 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) :=
  propLogic103 _ _ _ fact1263 fact1264 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.StoneCechRemainder)) (h1 := h1) (h2 := h2))
theorem fact1266 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1267 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_completelyNormalSpace
theorem fact1268 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1269 : CompletelyRegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1268 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1270 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem fact1271 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1266 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1272 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_scatteredSpace
theorem fact1273 : ¬(DiscreteTopology TopologyByExample.StoneCechRemainder) :=
  propLogic1 _ _ fact1272 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1274 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1275 : T1Space TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1274 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1276 : ¬(FirstCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic17 _ _ _ _ fact1266 fact1275 fact1265 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1277 : SigmaCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1266 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1278 : LindelofSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1277 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1279 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 _ _ fact1267 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1280 : ¬(LocallyConnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic26 _ _ _ fact1268 fact1279 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1281 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1282 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1281 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1283 : ¬(LocallyPathConnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic27 _ _ _ fact1282 fact1273 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1284 : NormalSpace TopologyByExample.StoneCechRemainder :=
  propLogic6 _ _ _ fact1266 fact1274 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1285 : RegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1269 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1286 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 _ _ fact1270 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1287 : ¬(SecondCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic1 _ _ fact1286 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1288 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem fact1289 : T0Space TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1275 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1290 : TotallySeparatedSpace TopologyByExample.StoneCechRemainder :=
  propLogic52 _ _ _ fact1268 fact1289 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1291 : TotallyDisconnectedSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1290 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1292 : T25Space TopologyByExample.StoneCechRemainder :=
  propLogic9 _ _ _ fact1289 fact1285 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1293 : WeaklyLocallyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1266 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1294 : ¬(CompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic30 _ _ _ fact136 («conditional_rule.sum-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1295 : ¬(CompletelyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic48 _ _ _ fact699 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1296 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact1297 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic10 _ _ _ fact172 fact1296 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1298 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact1297 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1299 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact1298 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1300 : ¬(CompletelyRegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic30 _ _ _ fact1299 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1301 : ¬(PreconnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  have _h2301 : Nonempty TopologyByExample.AttachedDispersionFan := condition144
  have _h2302 : Nonempty TopologyByExample.ContinuumCube := condition691
  propLogic14 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1302 : ¬(CountablyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic30 _ _ _ fact150 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1303 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact1304 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact1303 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1305 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact710 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1306 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic54 _ _ _ fact1304 fact1305 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1307 : ¬(FirstCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic48 _ _ _ fact717 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1308 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact709 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1309 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1308 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1310 : LindelofSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic54 _ _ _ fact157 fact1309 («conditional_rule.sum-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1311 : ¬(LocallyConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic30 _ _ _ fact139 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1312 : ¬(LocallyPathConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic30 _ _ _ fact140 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1313 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact1314 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact1313 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1315 : NormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic54 _ _ _ fact1314 fact725 («conditional_rule.sum-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1316 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  have _h2329 : Nonempty TopologyByExample.AttachedDispersionFan := condition144
  have _h2330 : Nonempty TopologyByExample.ContinuumCube := condition691
  propLogic14 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1317 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact1297 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1318 : ¬(PerfectlyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic30 _ _ _ fact1317 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1319 : ¬(RegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic30 _ _ _ fact1298 («conditional_rule.sum-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1320 : ¬(SecondCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic48 _ _ _ fact733 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1321 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact152 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1322 : TopologicalSpace.SeparableSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic54 _ _ _ fact1321 fact736 («conditional_rule.sum-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1323 : ¬(SeqCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic30 _ _ _ fact169 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1324 : ¬(SigmaCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic30 _ _ _ fact135 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1325 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic30 _ _ _ fact178 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1326 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact609 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1327 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic30 _ _ _ fact1326 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1328 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1329 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1328 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1330 : ¬(CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic48 _ _ _ fact1329 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1331 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact589 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1332 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact589 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1333 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ _ fact1331 fact1332 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1334 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact608 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1335 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1334 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1336 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ _ fact1333 fact1335 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1337 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1338 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic54 _ _ _ fact1336 fact1337 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1339 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2374 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2374
theorem fact1340 : ¬(PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  have _h2373 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition594
  have _h2375 : Nonempty TopologyByExample.RealsContinuumPower := condition1339
  propLogic14 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1341 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact599 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1342 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic27 _ _ _ fact1341 fact1326 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1343 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic30 _ _ _ fact1342 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1344 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1345 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic48 _ _ _ fact1344 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1346 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1337 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1347 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic20 _ _ _ fact1346 fact1328 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1348 : ¬(LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic48 _ _ _ fact1347 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1349 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1350 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1349 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1351 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic54 _ _ _ fact605 fact1350 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1352 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic30 _ _ _ fact612 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1353 : ¬(NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic48 _ _ _ fact1328 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1354 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  have _h2400 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition594
  have _h2401 : Nonempty TopologyByExample.RealsContinuumPower := condition1339
  propLogic14 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1355 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1329 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1356 : ¬(PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic48 _ _ _ fact1355 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1357 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact589 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1358 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic54 _ _ _ fact1357 fact1346 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1359 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1344 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1360 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic48 _ _ _ fact1359 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1361 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1362 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic54 _ _ _ fact624 fact1361 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1363 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ _ fact589 fact1326 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1364 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic30 _ _ _ fact1363 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1365 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic30 _ _ _ fact609 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1366 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact1341 fact609 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1367 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic30 _ _ _ fact1366 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1368 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1369 : ¬(Finite ℕ) :=
  have h2431 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2431
  (by
    let X := ℕ
    let h_infinite := h2431
    exact (Infinite.not_finite))
theorem fact1370 : ¬(CompactSpace ℕ) :=
  propLogic25 _ _ _ fact1368 fact1369 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact1371 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic42 _ _ _ fact1370 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1372 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h2437 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h2436 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic3 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact1368 h2437
    exact h2436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1373 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h2438 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h2435 : CompletelyNormalSpace ℕ := propLogic4 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact1372 h2438
    exact h2435
theorem fact1374 : CompletelyNormalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact44 fact1373 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1375 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact1376 : CompletelyRegularSpace ℕ :=
  propLogic3 _ _ fact1375 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact1377 : CompletelyRegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact47 fact1376 («conditional_rule.sum-completely-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1378 : Nonempty (ℕ → Bool) := by
  have h2445 : Nonempty (ℕ → Bool) := inferInstance
  exact h2445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1379 : Nonempty ℕ := by
  have h2448 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2448
  have h2447 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h2448
    exact (inferInstance))
  exact h2447
theorem fact1380 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h2446 : Nonempty (ℕ → Bool) := condition1378
  have _h2449 : Nonempty ℕ := condition1379
  propLogic14 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1381 : Countable ℕ :=
  have h2455 : Countable ℕ := inferInstance
  let : Countable ℕ := h2455
  (by
    let X := ℕ
    let h_countable := h2455
    exact (inferInstance))
theorem fact1382 : LindelofSpace ℕ :=
  propLogic3 _ _ fact1381 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact1383 : ¬(CountablyCompactSpace ℕ) :=
  propLogic27 _ _ _ fact1382 fact1370 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact1384 : ¬(CountablyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic42 _ _ _ fact1383 («conditional_rule.sum-countably-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1385 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact1386 : SecondCountableTopology ℕ :=
  propLogic3 _ _ fact1385 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact1387 : FirstCountableTopology ℕ :=
  propLogic4 _ _ fact1386 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact1388 : FirstCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact57 fact1387 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1389 : TopologyByExample.HasClosedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic104 _ _ _ fact62 («conditional_rule.sum-has-closed-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1390 : LindelofSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact64 fact1382 («conditional_rule.sum-lindelof» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1391 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic38 _ _ _ fact65 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1392 : ¬(LocallyPathConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic38 _ _ _ fact67 («conditional_rule.sum-locally-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1393 : TopologyByExample.FullyT4Space ℕ :=
  propLogic3 _ _ fact1368 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact1394 : NormalSpace ℕ :=
  propLogic3 _ _ fact1393 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact1395 : NormalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact70 fact1394 («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1396 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic3 _ _ fact1368 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact1397 : ParacompactSpace ℕ :=
  propLogic3 _ _ fact1396 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact1398 : ParacompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact71 fact1397 («conditional_rule.sum-paracompact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1399 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h2486 : Nonempty (ℕ → Bool) := condition1378
  have _h2487 : Nonempty ℕ := condition1379
  propLogic14 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1400 : RegularSpace ℕ :=
  propLogic3 _ _ fact1376 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact1401 : RegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact75 fact1400 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1402 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact63 fact1386 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1403 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic3 _ _ fact1381 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact1404 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact77 fact1403 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1405 : ¬(SeqCompactSpace ℕ) :=
  propLogic5 _ _ _ fact1396 fact1370 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact1406 : ¬(SeqCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic42 _ _ _ fact1405 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1407 : SigmaCompactSpace ℕ :=
  propLogic3 _ _ fact1381 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact1408 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact80 fact1407 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1409 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic3 _ _ fact1368 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact1410 : T0Space ℕ :=
  propLogic3 _ _ fact1409 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact1411 : T0Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact82 fact1410 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1412 : T2Space ℕ :=
  propLogic3 _ _ fact1396 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact1413 : T1Space ℕ :=
  propLogic4 _ _ fact1412 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact1414 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact85 fact1413 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1415 : T2Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact86 fact1412 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1416 : ZeroDimensionalSpace ℕ :=
  propLogic3 _ _ fact1368 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact1417 : TotallySeparatedSpace ℕ :=
  propLogic52 _ _ _ fact1416 fact1410 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact1418 : TotallyDisconnectedSpace ℕ :=
  propLogic4 _ _ fact1417 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact1419 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact89 fact1418 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1420 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact92 fact1417 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1421 : T25Space ℕ :=
  propLogic9 _ _ _ fact1410 fact1400 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact1422 : T25Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact94 fact1421 («conditional_rule.sum-urysohn» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1423 : WeaklyLocallyCompactSpace ℕ :=
  propLogic3 _ _ fact1368 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact1424 : WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact95 fact1423 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1425 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic82 _ _ _ fact97 fact1416 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1426 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact712 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1427 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1305 fact1426 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1428 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact1429 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact1428 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1430 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1099 fact1429 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1431 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1098 fact1428 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1432 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact730 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1433 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic30 _ _ _ fact1432 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1434 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1122 fact702 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1435 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact703 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1436 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact703 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1437 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1436 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1438 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact1436 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1439 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1438 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1440 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1441 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1440 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact1442 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1441 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1443 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic82 _ _ _ fact1442 fact1269 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1444 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1445 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1444 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1446 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic82 _ _ _ fact1445 fact1271 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1447 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1440 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1448 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1447 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact1449 : NormalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic82 _ _ _ fact1448 fact1284 («conditional_rule.sum-normal» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1450 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1442 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1451 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic82 _ _ _ fact1450 fact1285 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1452 : ¬(TopologicalSpace.SeparableSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic42 _ _ _ fact1286 («conditional_rule.sum-separable» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1453 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic42 _ _ _ fact1288 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1454 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h2596 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2596
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2596
    exact (not_subsingleton X))
theorem fact1455 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic8 _ _ _ fact1440 fact1454 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1456 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic38 _ _ _ fact1455 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1457 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact1455 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact1458 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic38 _ _ _ fact1457 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1459 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1440 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1460 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact1461 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic25 _ _ _ fact1460 fact1454 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1462 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic22 _ _ _ fact1459 fact1461 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1463 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic38 _ _ _ fact1462 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1464 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1440 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1465 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic10 _ _ _ fact1440 fact1454 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1466 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic8 _ _ _ fact1464 fact1465 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1467 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic38 _ _ _ fact1466 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1468 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact1462 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1469 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic38 _ _ _ fact1468 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1470 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact1462 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1471 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic38 _ _ _ fact1470 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1472 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic82 _ _ _ fact1441 fact1268 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1473 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic21 _ _ fact296 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1474 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic80 _ _ fact300 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1475 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic15 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1476 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic4 _ _ fact1475 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))))
theorem fact1477 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic34 _ _ fact305 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1478 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic31 _ _ fact311 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1479 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic15 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1480 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic3 _ _ fact318 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1481 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic21 _ _ fact319 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1482 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic21 _ _ fact295 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1483 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic21 _ _ fact322 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1484 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic34 _ _ fact323 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1485 : T0Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic79 _ _ fact298 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1486 : T1Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic79 _ _ fact297 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1487 : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic21 _ _ fact324 («conditional_rule.uniform-cone-t2-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1488 : ¬(T25Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic80 _ _ fact327 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1489 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic79 _ _ fact288 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1490 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic21 _ _ fact493 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1491 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic21 _ _ fact495 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1492 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic79 _ _ fact497 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact1493 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic15 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact1494 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic4 _ _ fact1493 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))))
theorem fact1495 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic31 _ _ fact501 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1496 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic34 _ _ fact502 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.Ellentuck)))
theorem fact1497 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic15 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.Ellentuck)))
theorem fact1498 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic31 _ _ fact503 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact1499 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic21 _ _ fact505 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1500 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic21 _ _ fact506 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1501 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic21 _ _ fact494 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1502 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic31 _ _ fact504 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact1503 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic3 _ _ fact507 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact1504 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic21 _ _ fact509 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1505 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic31 _ _ fact508 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact1506 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic31 _ _ fact510 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1507 : T0Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic79 _ _ fact512 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact1508 : T1Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic79 _ _ fact511 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.Ellentuck)))
theorem fact1509 : T2Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic3 _ _ fact514 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact1510 : T25Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic79 _ _ fact515 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact1511 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic80 _ _ fact493 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1512 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact1513 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic19 _ _ _ fact1512 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1514 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic21 _ _ fact1513 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1515 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact1516 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact1517 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic72 _ _ _ fact1515 fact1516 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1518 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic32 _ _ fact1517 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1519 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic105 _ _ _ fact1518 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1520 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic21 _ _ fact1519 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1521 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact1522 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact1521 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1523 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact1524 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact1523 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1525 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic106 _ _ _ fact1522 fact1524 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1526 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic34 _ _ fact1525 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1527 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
theorem fact1528 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic105 _ _ _ fact1527 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1529 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic31 _ _ fact1528 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1530 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic15 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1531 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic22 _ _ _ fact1522 fact1512 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1532 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic19 _ _ _ fact1531 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1533 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic31 _ _ fact1532 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1534 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact1535 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact1536 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact1535 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1537 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact1538 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic47 _ _ _ _ fact1534 fact1536 fact1537 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1539 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact1540 : ¬(LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic26 _ _ _ fact1538 fact1539 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1541 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic19 _ _ _ fact1540 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1542 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic21 _ _ fact1541 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1543 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact1536 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1544 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact1539 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1545 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact1544 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1546 : ¬(LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic27 _ _ _ fact1543 fact1545 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1547 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic19 _ _ _ fact1546 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1548 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic21 _ _ fact1547 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1549 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact1550 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact1551 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact1552 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic73 _ _ _ _ fact1550 fact1551 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1553 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic106 _ _ _ fact1549 fact1552 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1554 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact1522 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1555 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact1524 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1556 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic106 _ _ _ fact1554 fact1555 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1557 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic81 _ _ _ fact1553 fact1556 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1558 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact1559 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic0 _ _ fact1558 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1560 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic19 _ _ _ fact1559 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1561 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic21 _ _ fact1560 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1562 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact1563 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic12 _ _ fact1515 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
theorem fact1564 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic106 _ _ _ fact1562 fact1563 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1565 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic34 _ _ fact1564 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1566 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic106 _ _ _ fact1521 fact1523 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1567 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic34 _ _ fact1566 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1568 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic0 _ _ fact1531 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1569 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic19 _ _ _ fact1568 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1570 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic31 _ _ fact1569 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1571 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact1572 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact1571 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1573 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact1574 : T0Space TopologyByExample.RationalSequence :=
  propLogic3 _ _ fact1573 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1575 : T0Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic12 _ _ fact1574 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1576 : T0Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic106 _ _ _ fact1572 fact1575 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1577 : T0Space (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic79 _ _ fact1576 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1578 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic80 _ _ fact1513 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1579 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact1580 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1579 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1581 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic21 _ _ fact1580 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1582 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact1583 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact1582 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1584 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact1585 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact1586 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic6 _ _ _ fact1584 fact1585 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1587 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic22 _ _ _ fact1586 fact1580 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1588 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ _ fact1583 fact1587 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1589 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1588 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1590 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic21 _ _ fact1589 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1591 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic15 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1592 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact1591 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact1593 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact1584 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1594 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic27 _ _ _ fact1593 fact1580 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1595 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic31 _ _ fact1594 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1596 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact1597 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic6 _ _ _ fact1596 fact1585 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1598 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1579 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1599 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic27 _ _ _ fact1597 fact1598 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1600 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1599 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1601 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic31 _ _ fact1600 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1602 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic34 _ _ fact1593 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1603 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact1582 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1604 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1603 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1605 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic33 _ _ _ fact1584 fact1585 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1606 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic27 _ _ _ fact1605 fact1598 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1607 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic21 _ _ fact1606 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1608 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic21 _ _ fact1588 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1609 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic45 _ _ _ fact1582 fact1594 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1610 : ¬(PerfectlyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact1609 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1611 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic31 _ _ fact1610 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1612 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact1600 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1613 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic21 _ _ fact1612 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1614 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact1584 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1615 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic34 _ _ fact1614 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1616 : SigmaCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact1584 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1617 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic34 _ _ fact1616 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1618 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact1585 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1619 : T0Space (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic79 _ _ fact1618 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1620 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic80 _ _ fact1580 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1621 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact1622 : T1Space TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact1621 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1623 : Nonempty TopologyByExample.Helly.Space := by
  have h2887 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h2887
theorem fact1624 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h2888 : Nonempty TopologyByExample.Helly.Space := condition1623
  propLogic4 _ _ fact1622 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact1625 : TopologyByExample.HasClosedPoint ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic58 _ _ _ fact1624 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1626 : ¬(CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact696 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1627 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic59 _ _ _ fact1625 fact1626 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1628 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic21 _ _ fact1627 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1629 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact1630 : ¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic30 _ _ _ fact1629 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1631 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic59 _ _ _ fact1625 fact1630 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1632 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic21 _ _ fact1631 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1633 : ¬(CompletelyRegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact706 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1634 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic59 _ _ _ fact1625 fact1633 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1635 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic80 _ _ fact1634 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1636 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1637 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1636 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1638 : CountablyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1637 fact712 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1639 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact1625 fact1638 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1640 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic34 _ _ fact1639 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1641 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact1642 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact1643 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1641 fact1642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1644 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact1625 fact1643 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1645 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic34 _ _ fact1644 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1646 : ¬(LindelofSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact694 («conditional_rule.sum-lindelof» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1647 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact1625 fact1646 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1648 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic31 _ _ fact1647 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1649 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact1650 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1649 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1651 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact1650 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1652 : LocallyConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1651 fact1429 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1653 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact1625 fact1652 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1654 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic3 _ _ fact1653 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1655 : LocallyPathConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1650 fact1428 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1656 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact1625 fact1655 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1657 : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic90 _ _ fact1656 («conditional_rule.uniform-cone-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1658 : ¬(RegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact705 («conditional_rule.sum-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1659 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact1625 fact1658 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1660 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic1 _ _ fact1659 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1661 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic21 _ _ fact1660 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1662 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ _ fact1636 fact1621 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1663 : NormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1662 fact727 («conditional_rule.sum-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1664 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact1625 fact1663 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1665 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic3 _ _ fact1639 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1666 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic81 _ _ _ fact1664 fact1665 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1667 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact1629 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1668 : ¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic30 _ _ _ fact1667 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1669 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact1625 fact1668 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1670 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic31 _ _ fact1669 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1671 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic21 _ _ fact1659 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1672 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact1673 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact1672 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1674 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic30 _ _ _ fact1673 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1675 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact1625 fact1674 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1676 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic21 _ _ fact1675 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1677 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1678 : TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1677 fact737 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1679 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact1625 fact1678 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1680 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic34 _ _ fact1679 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1681 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1641 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact1682 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1681 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact1683 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic9 _ _ _ fact1682 fact1637 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1684 : SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1683 fact711 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1685 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact1625 fact1684 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1686 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic34 _ _ fact1685 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1687 : ¬(SigmaCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact695 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1688 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact1625 fact1687 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1689 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic31 _ _ fact1688 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1690 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic57 _ _ fact1625 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1691 : ¬(T0Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic80 _ _ fact1690 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1692 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic0 _ _ fact1690 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1693 : ¬(T1Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic80 _ _ fact1692 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1694 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1636 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1695 : WeaklyLocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic54 _ _ _ fact1694 fact748 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1696 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact1625 fact1695 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1697 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic45 _ _ _ fact1696 fact1659 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1698 : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic21 _ _ fact1697 («conditional_rule.uniform-cone-t2-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1699 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic0 _ _ fact1697 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1700 : ¬(T25Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic80 _ _ fact1699 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1701 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic80 _ _ fact1627 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1702 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic30 _ _ _ fact1326 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1703 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic21 _ _ fact1702 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1704 : PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact590 fact642 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1705 : PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic34 _ _ fact1704 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1706 : CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic4 _ _ fact1705 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1707 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact643 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1708 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact1709 : R0Space TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1708 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1710 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic7 _ _ _ fact1707 fact1709 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1711 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact1336 fact1710 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1712 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic79 _ _ fact1711 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1713 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic15 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1714 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic4 _ _ fact1713 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1715 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic30 _ _ _ fact1342 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1716 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic31 _ _ fact1715 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1717 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic48 _ _ _ fact651 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1718 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic31 _ _ fact1717 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1719 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1720 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1719 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1721 : LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact1341 fact1720 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1722 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic34 _ _ fact1721 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1723 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact605 fact657 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1724 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic3 _ _ fact1723 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1725 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic30 _ _ _ fact612 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1726 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic21 _ _ fact1725 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1727 : NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact1333 fact1707 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1728 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact590 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1729 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact642 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1730 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact1728 fact1729 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1731 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic81 _ _ _ fact1727 fact1730 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1732 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1710 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1733 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact1357 fact1732 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1734 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic3 _ _ fact1733 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1735 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic48 _ _ _ fact671 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1736 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic21 _ _ fact1735 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1737 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ _ fact624 fact674 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1738 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic34 _ _ fact1737 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1739 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic30 _ _ _ fact1363 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1740 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic31 _ _ fact1739 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1741 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic30 _ _ _ fact609 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1742 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic31 _ _ fact1741 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1743 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic80 _ _ fact1702 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1744 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1745 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact1744 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1746 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic21 _ _ fact1745 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1747 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic30 _ _ _ fact363 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1748 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic21 _ _ fact1747 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1749 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1750 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3120 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h3119 : T2Space TopologyByExample.LongLine := propLogic3 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1749 h3120
    exact h3119
theorem fact1751 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1752 : RegularSpace TopologyByExample.LongLine :=
  propLogic7 _ _ _ fact1750 fact1751 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1753 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic7 _ _ _ fact1752 fact1751 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1754 : CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact366 fact1753 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1755 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic79 _ _ fact1754 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1756 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1757 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1756 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1758 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact369 fact1757 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1759 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic34 _ _ fact1758 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1760 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact1761 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact371 fact1760 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1762 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic34 _ _ fact1761 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1763 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic22 _ _ _ fact1757 fact1744 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1764 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact1763 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1765 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic31 _ _ fact1764 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1766 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1767 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1766 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1768 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1767 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1769 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact378 fact1768 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1770 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1769 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1771 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic30 _ _ _ fact379 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1772 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic21 _ _ fact1771 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1773 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic30 _ _ _ fact381 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1774 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic21 _ _ fact1773 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1775 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3161 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h3160 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic4 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1749 h3161
    exact h3160
theorem fact1776 : NormalSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1775 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1777 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact382 fact1776 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1778 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1757 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1779 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact370 fact1778 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1780 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic81 _ _ _ fact1777 fact1779 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1781 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic30 _ _ _ fact380 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1782 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic31 _ _ fact1781 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1783 : RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact384 fact1752 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1784 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1783 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1785 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic30 _ _ _ fact386 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1786 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic21 _ _ fact1785 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1787 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic30 _ _ _ fact385 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1788 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic31 _ _ fact1787 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1789 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact388 fact1756 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1790 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic34 _ _ fact1789 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1791 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic0 _ _ fact1763 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1792 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact1791 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1793 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic31 _ _ fact1792 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1794 : T1Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1750 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1795 : T0Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1794 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1796 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact389 fact1795 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1797 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic79 _ _ fact1796 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1798 : T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact373 fact1794 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1799 : T1Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic79 _ _ fact1798 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1800 : T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact364 fact1750 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1801 : T2Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1800 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1802 : T25Space TopologyByExample.LongLine :=
  propLogic9 _ _ _ fact1795 fact1752 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1803 : T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic54 _ _ _ fact393 fact1802 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1804 : T25Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic79 _ _ fact1803 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1805 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic80 _ _ fact1745 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1806 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic30 _ _ _ fact696 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1807 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic21 _ _ fact1806 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1808 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h3230 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3230
  (by
    let X := ℕ
    let h_infinite := h3230
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1809 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact1808 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact1810 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h3234 : Countable ℕ := inferInstance
  let : Countable ℕ := h3234
  have h3235 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3235
  (by
    let X := ℕ
    let h_countable := h3234
    let h_infinite := h3235
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1811 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact1810 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1812 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic10 _ _ _ fact1809 fact1811 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact1813 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1812 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact1814 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic31 _ _ fact1813 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1815 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic48 _ _ _ fact1814 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1816 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic21 _ _ fact1815 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1817 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic30 _ _ _ fact706 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1818 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic80 _ _ fact1817 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1819 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1820 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact712 fact1819 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1821 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic34 _ _ fact1820 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1822 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h3257 : Countable ℕ := inferInstance
  let : Countable ℕ := h3257
  (by
    let X := ℕ
    let h_countable := h3257
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact1823 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1822 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1824 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic34 _ _ fact1823 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1825 : FirstCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact1642 fact1824 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1826 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic34 _ _ fact1825 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1827 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic30 _ _ _ fact694 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1828 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic31 _ _ fact1827 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1829 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1830 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic34 _ _ fact1829 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1831 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact1429 fact1830 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1832 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic3 _ _ fact1831 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1833 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h3278 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3278
  (by
    let X := ℕ
    let h_infinite := h3278
    exact (inferInstance))
theorem fact1834 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic23 _ _ _ fact1833 fact1810 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1835 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic31 _ _ fact1834 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1836 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic48 _ _ _ fact1835 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1837 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic21 _ _ fact1836 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1838 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact1436 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1839 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic30 _ _ _ fact1838 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1840 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic21 _ _ fact1839 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1841 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic15 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1842 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact727 fact1841 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1843 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic15 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1844 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact1426 fact1843 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1845 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic81 _ _ _ fact1842 fact1844 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1846 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact704 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1847 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic30 _ _ _ fact1846 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1848 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic31 _ _ fact1847 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1849 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic30 _ _ _ fact705 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1850 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic21 _ _ fact1849 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1851 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact694 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1852 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic30 _ _ _ fact1851 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1853 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic21 _ _ fact1852 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1854 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1855 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic34 _ _ fact1854 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1856 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact737 fact1855 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1857 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic34 _ _ fact1856 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1858 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic15 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1859 : SeqCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact711 fact1858 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1860 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic34 _ _ fact1859 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1861 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic30 _ _ _ fact695 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1862 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic31 _ _ fact1861 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1863 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1864 : T0Space (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1863 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1865 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic34 _ _ fact1864 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1866 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact702 fact1865 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1867 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ fact1866 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1868 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic30 _ _ _ fact703 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1869 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic80 _ _ fact1868 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1870 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic30 _ _ _ fact1436 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1871 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic21 _ _ fact1870 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1872 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic30 _ _ _ fact1438 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1873 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic80 _ _ fact1872 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1874 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic80 _ _ fact1806 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1875 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact1876 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1877 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1878 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1879 : CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1876 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1880 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem fact1881 : ¬(PerfectlyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic8 _ _ _ fact1879 fact1880 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1882 : ¬(NormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic63 _ _ _ _ fact1877 fact1878 fact1881 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1883 : ¬(CompletelyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic1 _ _ fact1882 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1884 : T0Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact1878 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1885 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1886 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1885 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1887 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic0 _ _ fact1875 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1888 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic25 _ _ _ fact1886 fact1887 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1889 : ¬(CompletelyRegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic26 _ _ _ fact1884 fact1888 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1890 : PreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact1886 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1891 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := by
  have h3376 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
  exact h3376
theorem fact1892 : TopologyByExample.HasClosedPoint (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  have _h3377 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := condition1891
  propLogic4 _ _ fact1878 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1893 : HereditarilyLindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1877 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1894 : LindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1877 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1895 : LocallyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1885 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1896 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic33 _ _ _ fact1877 fact1878 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1897 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic20 _ _ _ fact1896 fact1887 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1898 : ¬(LocallyPathConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic23 _ _ _ fact1890 fact1897 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1899 : ¬(RegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic2 _ _ _ fact1893 fact1881 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1900 : ¬(SecondCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic0 _ _ fact1880 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1901 : TopologicalSpace.SeparableSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1877 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1902 : SeqCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic33 _ _ _ fact1876 fact1877 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1903 : SigmaCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1876 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1904 : WeaklyLocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ fact1876 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1905 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact1906 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact1905 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1907 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h3407 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h3407
theorem fact1908 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h3408 : Nonempty TopologyByExample.LexicographicHilbertCube := condition1907
  propLogic4 _ _ fact1906 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1909 : Nonempty TopologyByExample.LongLine := by
  have h3411 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h3411
theorem fact1910 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h3412 : Nonempty TopologyByExample.LongLine := condition1909
  propLogic4 _ _ fact1794 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact1911 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic107 _ _ _ _ _ fact1908 fact1910 fact1744 («conditional_rule.wedge-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1912 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1913 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3418 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h3417 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic3 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1912 h3418
    exact h3417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1914 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h3419 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h3416 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic4 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1913 h3419
    exact h3416
theorem fact1915 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic108 _ _ _ _ _ fact1908 fact1910 fact1914 fact1775 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1916 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h3425 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h3424 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic3 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact1913 h3425
    exact h3424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1917 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h3428 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h3427 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic4 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact1912 h3428
    exact h3427
theorem fact1918 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact1917 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1919 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic7 _ _ _ fact1916 fact1918 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1920 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic7 _ _ _ fact1919 fact1918 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1921 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic108 _ _ _ _ _ fact1908 fact1910 fact1920 fact1753 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1922 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact1923 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact1924 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1923 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact1925 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic108 _ _ _ _ _ fact1908 fact1910 fact1922 fact1924 («conditional_rule.wedge-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1926 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact1917 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1927 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic108 _ _ _ _ _ fact1908 fact1910 fact1926 fact1757 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1928 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact1929 : FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic108 _ _ _ _ _ fact1908 fact1910 fact1928 fact1760 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1930 : ¬(LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic109 _ _ _ _ _ fact1908 fact1910 fact1763 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1931 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact1932 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic110 _ _ _ _ _ fact1908 fact1910 fact1931 fact1768 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1933 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact1934 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact1933 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1935 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic8 _ _ _ fact1917 fact1934 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1936 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact1935 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1937 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic27 _ _ _ fact1905 fact1936 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1938 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic111 _ _ _ _ _ fact1908 fact1910 fact1937 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1939 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact1914 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1940 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic110 _ _ _ _ _ fact1908 fact1910 fact1939 fact1776 («conditional_rule.wedge-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1941 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact1933 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1942 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic112 _ _ _ _ fact1906 fact1931 fact1941 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1943 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact1942 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1944 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic20 _ _ _ fact1905 fact1943 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1945 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic111 _ _ _ _ _ fact1908 fact1910 fact1944 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1946 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact1917 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1947 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact1946 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1948 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact1933 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1949 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ _ fact1947 fact1948 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1950 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic111 _ _ _ _ _ fact1908 fact1910 fact1949 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1951 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic110 _ _ _ _ _ fact1908 fact1910 fact1919 fact1752 («conditional_rule.wedge-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1952 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 _ _ fact1933 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1953 : ¬(SecondCountableTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact1952 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1954 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic111 _ _ _ _ _ fact1908 fact1910 fact1953 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1955 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic111 _ _ _ _ _ fact1908 fact1910 fact1952 («conditional_rule.wedge-separable» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1956 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h3493 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h3492 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic9 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact1913 fact1926 h3493
    exact h3492
theorem fact1957 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic110 _ _ _ _ _ fact1908 fact1910 fact1956 fact1756 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1958 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine))) :=
  propLogic109 _ _ _ _ _ fact1908 fact1910 fact1791 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1959 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.LongLine)) :=
  propLogic110 _ _ _ _ _ fact1908 fact1910 fact1918 fact1751 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LongLine)))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared01
