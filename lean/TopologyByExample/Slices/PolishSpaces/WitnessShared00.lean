/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.ForbiddenTriples.LocalCharts
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityHomeomorphisms
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PolishInterlace
public import TopologyByExample.Spaces.PolishInterlaceExamples
public import TopologyByExample.Spaces.PolishLineGap
public import TopologyByExample.Spaces.RSWHomeoGroup
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CombBroomArcs
import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.ErdosInfinityFixed
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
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
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
import TopologyByExample.Theorems.SmallClasses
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 00).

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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem factRSWT63ZE73VV : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact4Z7JRZS7IMMT : ¬(Finite ℕ) :=
  have h5 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h5
  (by
    let X := ℕ
    let h_infinite := h5
    exact (Infinite.not_finite))
theorem factVFGF4EY7LHEF : ¬(CompactSpace ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem factBA33FGCTH5EN : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogicNKU4AAMQSKQG _ _ factVFGF4EY7LHEF («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem factP674HZ4WDDYT : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
theorem factAYT723KE6FN7 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem factBBYOC3E5WOK3 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factAYT723KE6FN7 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem factBM7UF4J5AFFP : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic5ZRIUPBRTMDM _ _ factVFGF4EY7LHEF («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem factVCVFE2XGV4WY : ¬(Countable (ℕ → ℕ)) :=
  propLogicHSOW4744KAQM _ _ factBM7UF4J5AFFP (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℕ)))
theorem factTTH5JFA3FRHK : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
theorem factRHPS45AXKOVD : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  propLogicB6XQEAJICZUX _ _ _ factBBYOC3E5WOK3 factTTH5JFA3FRHK (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → ℕ)))
theorem factBDRKDOJASCVW : ZeroDimensionalSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem factTIHFQXKXT73R : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factBDRKDOJASCVW («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem factIVZVLOMIR6MT : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factTIHFQXKXT73R (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem factBT6N3LDMDCVD : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem factQKYQHGSQS6WJ : SecondCountableTopology ℕ :=
  propLogic2ONNXVYZFURY _ _ factBT6N3LDMDCVD (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem factKH3PD26I725J : SecondCountableTopology (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factQKYQHGSQS6WJ («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact2JSCQAUO6DYR : LindelofSpace (ℕ → ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factKH3PD26I725J (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact37ECF7CLB6QH : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogicNA4FZDH3CX7X _ _ _ fact2JSCQAUO6DYR factTIHFQXKXT73R (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
theorem fact5LENA632WBRE : ¬(Subsingleton ℕ) :=
  propLogicBTI3WTX5LYSO _ _ fact4Z7JRZS7IMMT (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem factGSPCVKOYXBRA : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogicQVVFWS6YJUX6 _ _ fact5LENA632WBRE («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem factBDIO5CAMVCXU : TopologyByExample.StronglyTwoHomogeneousSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
theorem factJQXWITHINZAS : TopologyByExample.VanDouwenDSpace (ℕ) :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-van-douwen-d-space» (X := (ℕ)))
theorem factJLP57V5TYRIU : T1Space ℕ :=
  propLogicB6XQEAJICZUX _ _ _ factBDIO5CAMVCXU factJQXWITHINZAS (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-van-douwen-d-space-implies-t1» (X := (ℕ)) (h2 := h2))
theorem fact2BL7I3WPHVZ6 : T1Space (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factJLP57V5TYRIU («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem factI6J5PHW6NQ4D : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic2LR5MIIPGYPF _ _ _ _ factTIHFQXKXT73R factKH3PD26I725J fact2BL7I3WPHVZ6 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
theorem factFQWOGDOBUFFM : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic2ONNXVYZFURY _ _ fact37ECF7CLB6QH (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
theorem factJY2G4VY62ZXB : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem factUVHLNSEAZAAW : TotallyDisconnectedSpace ℕ :=
  propLogicVXPYTCAQVOBL _ _ _ factJY2G4VY62ZXB factJLP57V5TYRIU (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (ℕ)))
theorem factV7XBV4C2KWCK : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factUVHLNSEAZAAW («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem factRX3P67KREOVR : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factV7XBV4C2KWCK (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
theorem factGDJQ7ZHE2WSR : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogicKCAFC6BMS3ZN _ _ _ _ factVFGF4EY7LHEF («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem factA4WH2RFKMWJX : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic2LID34P6SCUI _ _ factGDJQ7ZHE2WSR (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
theorem factGFKFR5NLJZ3A : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogicZZGHTQPGM6GV _ _ _ factRSWT63ZE73VV fact5LENA632WBRE (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem factU3N3TVTXNVRE : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ)) :=
  propLogicAHLBXSEGHYIE _ _ factGFKFR5NLJZ3A («conditional_rule.countable-power-hfpp-reflects» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factZCGJ5KHQKX53 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h65 : (ZeroDimensionalSpace (ℕ → ℕ)) → (SecondCountableTopology (ℕ → ℕ)) → (T1Space (ℕ → ℕ)) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      intro h1 h2 h3
      let : ZeroDimensionalSpace (ℕ → ℕ) := h1
      let : SecondCountableTopology (ℕ → ℕ) := h2
      let : T1Space (ℕ → ℕ) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder)
    have h64 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℕ)) (T1Space (ℕ → ℕ)) (ZeroDimensionalSpace (ℕ → ℕ)) factTIHFQXKXT73R factKH3PD26I725J fact2BL7I3WPHVZ6 h65
    exact h64
theorem factHT7FBYJWUBAC : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogicT2NUDEUJ2DD7 _ _ _ factVFGF4EY7LHEF («conditional_rule.countable-power-locally-compact» (X := (ℕ)))
theorem factXTPYIX4NOJ7A : ¬(PreconnectedSpace ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact5LENA632WBRE (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem factVKESGRVJNIVL : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogicT2NUDEUJ2DD7 _ _ _ factXTPYIX4NOJ7A («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem factNHG6CL5TYFXT : TopologyByExample.PunctiformSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factUVHLNSEAZAAW (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem factEMKLXKW74JXR : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic2ONNXVYZFURY _ _ factNHG6CL5TYFXT (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
theorem fact7AMDM4YOZFDW : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factP674HZ4WDDYT (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact2ONFMS7XFVY7 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogicQVVFWS6YJUX6 _ _ fact5LENA632WBRE («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem factHOXYCXMPGV2K : Countable ℕ :=
  have h83 : Countable ℕ := inferInstance
  let : Countable ℕ := h83
  (by
    let X := ℕ
    let h_countable := h83
    exact (inferInstance))
theorem factDA5EWWZ2Q4L7 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem factS3AVZIU5ZFIB : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factDA5EWWZ2Q4L7 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem factYH63BDNP45YY : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogicVXPYTCAQVOBL _ _ _ factHOXYCXMPGV2K factJLP57V5TYRIU (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem factNP27VFGVYMOH : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factYH63BDNP45YY («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
theorem fact653MRF5ZY6ZJ : T0Space ℕ :=
  propLogic2ONNXVYZFURY _ _ factJY2G4VY62ZXB (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem factELKY6ICUKC7W : TotallySeparatedSpace ℕ :=
  propLogicILAKSUV5ZV37 _ _ _ factBDRKDOJASCVW fact653MRF5ZY6ZJ (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem factJBM57BVFZCP3 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factELKY6ICUKC7W («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
theorem factIJPSJOOJJUVA : TopologyByExample.UltrametrizableSpace (ℕ → ℕ) :=
  propLogicDA662PRTXB2T _ _ factRSWT63ZE73VV («conditional_rule.countable-power-discrete-ultrametrizable» (X := (ℕ)))
theorem factX7BS2IQNW7B5 : TopologyByExample.UltranormalSpace (ℕ → ℕ) :=
  propLogic2ONNXVYZFURY _ _ factIJPSJOOJJUVA (fun _ ↦ «conditional_rule.ultrametrizable-implies-ultranormal» (X := (ℕ → ℕ)))
theorem factODQBWEYKKRH5 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic2ONNXVYZFURY _ _ factX7BS2IQNW7B5 (fun _ ↦ «conditional_rule.ultranormal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact5IWEQYX7BZJ7 : Finite Bool :=
  have h105 : Finite Bool := inferInstance
  let : Finite Bool := h105
  (by
    let X := Bool
    let h_finite := h105
    exact (inferInstance))
theorem factDQORMFDCDOSA : CompactSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem factD66FVHDWD7OV : CompactSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factDQORMFDCDOSA («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact7MBE5QM3AHDX : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact4NCCQX6AJKOT : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem factF3TXXHE7LFMZ : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ fact4NCCQX6AJKOT («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact5RWTF7NYENFW : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factKSLWHEGVZ7VW : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h114 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h113 : CompletelyNormalSpace (ℕ → Bool) := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact5RWTF7NYENFW h114
    exact h113
theorem factI4CIH7HY653J : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem factKALV3EJUHS6L : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem factVDT2UMRDJT5N : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogicB6XQEAJICZUX _ _ _ factF3TXXHE7LFMZ factKALV3EJUHS6L (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
theorem factO6WFHAJMKSQZ : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem factZDS34OKY6BV2 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factO6WFHAJMKSQZ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact5VIXBCMLH6JQ : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factO6WFHAJMKSQZ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact6GFQAZL5XJ4F : ¬(Subsingleton Bool) :=
  have h123 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h123
  (by
    let X := Bool
    let h_nontrivial := h123
    exact (not_subsingleton X))
theorem factM6MNJHGZ2VKI : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ fact6GFQAZL5XJ4F («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact5SAU2OFNOG4O : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ fact5VIXBCMLH6JQ (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem factOILS73XWGSG5 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factO6WFHAJMKSQZ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem factMCX7EKVT3VTI : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem factQ4F3KMPHVJKR : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factMCX7EKVT3VTI (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem factZ7X4W6W3XNOM : TopologyByExample.HomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factQ4F3KMPHVJKR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem factZ4LIDUUYOPXW : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factZ7X4W6W3XNOM (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact3U4CR55TYHCD : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic7P4VMALEVM6E _ _ _ factZ4LIDUUYOPXW factM6MNJHGZ2VKI (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem factGPNRJDCK5KFE : AlexandrovDiscrete Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem factVMBVCLNHS643 : LocallyCompactSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factGPNRJDCK5KFE (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem factTTOL2UZI6OBG : LocallyCompactSpace (ℕ → Bool) :=
  propLogicSKMTQBF5QEOJ _ _ _ factVMBVCLNHS643 factDQORMFDCDOSA («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem factL2AEPAGEGLDJ : ¬(PreconnectedSpace Bool) :=
  propLogicNXLAYIACK4BU _ _ _ fact7MBE5QM3AHDX fact6GFQAZL5XJ4F (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem factZ66TQWN3CUB6 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogicT2NUDEUJ2DD7 _ _ _ factL2AEPAGEGLDJ («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem factTEEPTHUZSUJT : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogicLDO37SWA2XSL _ _ factDQORMFDCDOSA («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h150 : Nonempty (ℕ → Bool) := inferInstance
  exact h150
theorem fact3AJ6HM64QSIP : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  have _h151 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic27A7SAUGIGCQ _ _ factTEEPTHUZSUJT (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → Bool)))
theorem factUALHLJXZ5F6V : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact5HGB5JK5XPOU : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem factZ3ROQCLJ63DT : TotallyDisconnectedSpace Bool :=
  propLogicDPJCKFJ5PK3S _ _ _ _ factDQORMFDCDOSA factUALHLJXZ5F6V fact5HGB5JK5XPOU (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem factVEAI6L7Z6URU : TopologyByExample.PunctiformSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factZ3ROQCLJ63DT (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem factY2RQGTUFGCS6 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factVEAI6L7Z6URU (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
theorem factDS4YYQHAFCZ4 : CompletelyRegularSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factMCX7EKVT3VTI (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem factIMZZWLN3YTDU : RegularSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factDS4YYQHAFCZ4 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem factXV67EOTIOSKM : RegularSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factIMZZWLN3YTDU («conditional_rule.countable-power-regular» (X := (Bool)))
theorem factI6M7N4X37LMJ : ZeroDimensionalSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem factGEQMZFXENIYF : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factI6M7N4X37LMJ («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem factXPUREMU64WBM : SecondCountableTopology Bool :=
  propLogic2ONNXVYZFURY _ _ factUALHLJXZ5F6V (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem factBT7MKTLRPNFQ : SecondCountableTopology (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factXPUREMU64WBM («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem factSQAA5WZHYY7Z : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogicWBBTYHPJ47UW _ _ _ _ _ factGEQMZFXENIYF factF3TXXHE7LFMZ factBT7MKTLRPNFQ factM6MNJHGZ2VKI (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem factNNXT7O6VL4F6 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ fact6GFQAZL5XJ4F («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem factHBQD4VHIGSBB : TopologicalSpace.SeparableSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factXPUREMU64WBM (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem factK6ZP6FDQYJS2 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factHBQD4VHIGSBB («conditional_rule.countable-power-separable» (X := (Bool)))
theorem factH2QKYGLQH4PR : SigmaCompactSpace (ℕ → Bool) :=
  propLogicLDO37SWA2XSL _ _ factDQORMFDCDOSA («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem factOUEST6CZUD25 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogicVXPYTCAQVOBL _ _ _ fact7MBE5QM3AHDX fact5IWEQYX7BZJ7 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem factIVLTXHFEXM4G : T1Space Bool :=
  propLogic2ONNXVYZFURY _ _ factOUEST6CZUD25 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact5GLI347YJ3VN : T1Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factIVLTXHFEXM4G («conditional_rule.countable-power-t1» (X := (Bool)))
theorem factGV3FNNNYAAQM : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem factLKYBW25C66W2 : T2Space Bool :=
  propLogic2ONNXVYZFURY _ _ factGV3FNNNYAAQM (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem factE6LKLEVN3DST : T2Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factLKYBW25C66W2 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem factY4JKAKQJQ4AV : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factZ3ROQCLJ63DT («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem factV6SRVIS74AII : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factZ3ROQCLJ63DT (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem factJENTAEOU43NR : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factV6SRVIS74AII («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem factHCNIYY7Z4PX2 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factBT7MKTLRPNFQ factKSLWHEGVZ7VW factZDS34OKY6BV2 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem factUGFSLWTW37TR : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem factTSC4N3S2LMXY : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem factIY3QLZ5QH3WA : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem factWAWTMTDH57HF : T2Space Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem factZBOTCV46LJ37 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h209 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h209
theorem factE5O74DQ6ZXEW : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h210 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicMWKKQGY7A2YT _ _ factZBOTCV46LJ37 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem factM35NSLEKYFDJ : ¬(TopologyByExample.BiconnectedSpace Circle) :=
  propLogicPO62FX7M2V75 _ _ _ factWAWTMTDH57HF factE5O74DQ6ZXEW (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (Circle)))
theorem factO3ML7JGPAGWD : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factUGFSLWTW37TR (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem factZDGZINGKFVX6 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem factMIQEADWWAXHN : WeaklyLocallyCompactSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factZDGZINGKFVX6 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem factKXM4P5V2OUKI : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogicNA4FZDH3CX7X _ _ _ factIY3QLZ5QH3WA factMIQEADWWAXHN (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact3PQXF2TLSPZ4 : PerfectlyNormalSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem factSBD3ZWPS66YB : CompletelyNormalSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ fact3PQXF2TLSPZ4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact4KY3B2TUSJY7 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factTSC4N3S2LMXY (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact7IOEVKABKI3D : PreconnectedSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ fact4KY3B2TUSJY7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact5BF4YIWU5KYP : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem factWA4Q7P5DOF7M : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact4GQDWPDDYQYM : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact7LX3FDBDA6J2 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic2ONNXVYZFURY _ _ fact4GQDWPDDYQYM (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem factBWDBZK2R3JOV : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem factTGINRJEPPBZW : TopologicalSpace.SeparableSpace Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factBWDBZK2R3JOV factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem factZMIH2WLE7WN7 : SecondCountableTopology Circle :=
  propLogicB6XQEAJICZUX _ _ _ factIY3QLZ5QH3WA factTGINRJEPPBZW (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem factF4RIIKJRLRUL : RegularSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem factFSQKY2ONKWHO : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ fact7LX3FDBDA6J2 factZMIH2WLE7WN7 factF4RIIKJRLRUL (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem factHX7DJF3KQS3K : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem factUJDPTQDS4S74 : ¬(DiscreteTopology Circle) :=
  propLogicHSOW4744KAQM _ _ factHX7DJF3KQS3K (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact34FNPVYI4EDS : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem factX3D5YINU6XVZ : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem factGLFI637JXYDA : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogicHSOW4744KAQM _ _ factX3D5YINU6XVZ (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
theorem fact346XHJ7BJDIW : ¬(Subsingleton Circle) :=
  have _h243 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicBTI3WTX5LYSO _ _ fact5BF4YIWU5KYP (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem factOKAXLSZNSLYC : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogicZZGHTQPGM6GV _ _ _ factUGFSLWTW37TR fact346XHJ7BJDIW (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem factYNCBYVREKFPJ : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact2DLSVGBFGUA4 : ¬(TopologyByExample.HasDispersionPoint Circle) :=
  propLogicBTI3WTX5LYSO _ _ factM35NSLEKYFDJ (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Circle)))
theorem factEXYMZTG23734 : TopologyByExample.LocalModels.Charts Circle ℝ := TopologyByExample.LocalModels.circle
theorem factG3RFBMITES34 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic27A7SAUGIGCQ _ _ factEXYMZTG23734 (fun h1 ↦ «conditional_rule.locally-one-euclidean-implies-not-has-isolated-point» (X := (Circle)) (h1 := h1))
theorem fact3YBNUIIUYUH2 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factO3ML7JGPAGWD (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem factKVUTGW7ZLQ3D : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem factK6TBV6VPJPSI : LocallyCompactSpace Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factBWDBZK2R3JOV factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem factBAXPULWZJPXK : LocallyConnectedSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factBWDBZK2R3JOV (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem factQ6GHHWLBBBGU : NormalSpace Circle :=
  propLogicB6XQEAJICZUX _ _ _ factZDGZINGKFVX6 factWAWTMTDH57HF (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem factK6VRVHNZ5WVX : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) := TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
theorem factYXUGHMYWRI77 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact5L5GDQRN34BW : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogicBTI3WTX5LYSO _ _ factGLFI637JXYDA (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem factS7TSYJ6LNJIU : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogicHXGCY2TARWSJ _ _ _ factKVUTGW7ZLQ3D factUJDPTQDS4S74 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem factTEVRI4M5X6D6 : SigmaCompactSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factZDGZINGKFVX6 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem factOVXCWNN4WN4W : T1Space Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factWAWTMTDH57HF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem factSBM5QDAJRNIY : ¬(TotallyDisconnectedSpace Circle) :=
  propLogicBTI3WTX5LYSO _ _ factYXUGHMYWRI77 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact53BZCRRL74LC : ¬(TotallySeparatedSpace Circle) :=
  propLogicBTI3WTX5LYSO _ _ factSBM5QDAJRNIY (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem factWDQNWTA3PCSZ : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factQ6GHHWLBBBGU fact7LX3FDBDA6J2 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem factQXCBVKXH47MD : ¬(ZeroDimensionalSpace Circle) :=
  propLogicKOVK2WMUSBS6 _ _ _ _ _ factZDGZINGKFVX6 factWAWTMTDH57HF factIY3QLZ5QH3WA factHX7DJF3KQS3K (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact5AM7CWMOD6SE : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem factQYXZBQYYA5PO : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem factPLBZ6J73KGPA : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem factFX4TQUB37RL2 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic2ONNXVYZFURY _ _ factQYXZBQYYA5PO (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact2TC6EJBQUBTF : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogicNA4FZDH3CX7X _ _ _ factPLBZ6J73KGPA factFX4TQUB37RL2 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem factSYZGJNJHQAX7 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact2B2YZ4FBU24H : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factSYZGJNJHQAX7 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem factDYWTJPNPX6NG : ContractibleSpace TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_contractible
theorem fact6BNGVU6SKLRV : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic2ONNXVYZFURY _ _ factQYXZBQYYA5PO (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem factE7KXP2BZYADD : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic2ONNXVYZFURY _ _ factPLBZ6J73KGPA (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact6NLSTDJXRVRT : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogicB6XQEAJICZUX _ _ _ fact6BNGVU6SKLRV factE7KXP2BZYADD (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem factJU6ORPKVGYHM : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem factCGMJVOKGQFP5 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.CombSpace) :=
  propLogicCEAWPNL42FWE _ _ _ fact2B2YZ4FBU24H factJU6ORPKVGYHM (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
theorem fact7XCY5DW4GZJM : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogicNDFIW4KYMVYV _ _ _ fact6NLSTDJXRVRT factCGMJVOKGQFP5 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.CombSpace)))
theorem factLKYMJGTJ3BH2 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic2ONNXVYZFURY _ _ factQYXZBQYYA5PO (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem factGZHKK3O2KQCC : RegularSpace TopologyByExample.CombSpace :=
  propLogic2ONNXVYZFURY _ _ factPLBZ6J73KGPA (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem factJODATFTY4GTQ : T2Space TopologyByExample.CombSpace :=
  propLogic2ONNXVYZFURY _ _ factPLBZ6J73KGPA (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem factXJ4R3HF4XLE3 : T1Space TopologyByExample.CombSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factJODATFTY4GTQ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem factKKKO7XUVCIYP : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem factKVJTNGSLP4CB : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factLKYMJGTJ3BH2 factGZHKK3O2KQCC factXJ4R3HF4XLE3 factKKKO7XUVCIYP (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem factJK32BAIFUFZJ : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic2ONNXVYZFURY _ _ factKVJTNGSLP4CB (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem factLKU56JW3M7VW : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factJK32BAIFUFZJ fact6NLSTDJXRVRT factGZHKK3O2KQCC (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem factDZ6VV4LZVOMY : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem factU4LOY3RJIWU3 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogicHSOW4744KAQM _ _ factDZ6VV4LZVOMY (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem factYFH4NIZ2WQP3 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact2Z52AN6GOSPH : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem factFLDWCXMYT4O7 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogicBTI3WTX5LYSO _ _ fact2Z52AN6GOSPH (fun _ ↦ «conditional_rule.subsingleton-implies-rigid» (X := (TopologyByExample.CombSpace)))
theorem factAASJN4OWOGP5 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ fact2B2YZ4FBU24H factXJ4R3HF4XLE3 factFLDWCXMYT4O7 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem factAHCI5FDWO6DS : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogicNA4FZDH3CX7X _ _ _ factGZHKK3O2KQCC factFX4TQUB37RL2 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem factATEB32R5D3KI : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.CombSpace) :=
  propLogicRPXJ56LLA5CL _ _ _ _ factGZHKK3O2KQCC fact2B2YZ4FBU24H factDZ6VV4LZVOMY (fun _ _ _ ↦ «conditional_rule.locally-orderable-regular-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact2DYDEHNRKHO4 : NormalSpace TopologyByExample.CombSpace :=
  propLogicB6XQEAJICZUX _ _ _ factQYXZBQYYA5PO factJODATFTY4GTQ (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTK2L2AVUCAAR : Nonempty TopologyByExample.CombSpace := by
  have h317 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h317
theorem factK2UO2IWZZCW6 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  have _h318 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic27A7SAUGIGCQ _ _ factFX4TQUB37RL2 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem factZBN6AVXZRLEP : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2ONNXVYZFURY _ _ fact5AM7CWMOD6SE (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact4DEJJBYF3GYA : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogicCEAWPNL42FWE _ _ _ factZBN6AVXZRLEP factFLDWCXMYT4O7 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem factEZSX6IJH7QXB : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogicHSOW4744KAQM _ _ fact4DEJJBYF3GYA (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.CombSpace)))
theorem factRAFJHQKEUDSR : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic2ONNXVYZFURY _ _ fact6NLSTDJXRVRT (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem factZ5UWYR3SIGEA : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic35ABAMOZBBM3 _ _ _ fact2B2YZ4FBU24H factU4LOY3RJIWU3 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact4UW7C6AQJIKL : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogicBTI3WTX5LYSO _ _ factZ5UWYR3SIGEA (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem factXPPU7VBJX6JH : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.CombSpace) :=
  propLogic2ONNXVYZFURY _ _ factDYWTJPNPX6NG (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (TopologyByExample.CombSpace)))
theorem factSXZZWI3MCDUN : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogicIRMZMUXRMMDI _ _ _ fact2DYDEHNRKHO4 factJK32BAIFUFZJ (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem factQS6AUBSVE5MO : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogicHXGCY2TARWSJ _ _ _ factXPPU7VBJX6JH factJU6ORPKVGYHM (fun h1 _ ↦ «conditional_rule.weakly-contractible-zero-dimensional-implies-homogeneous» (X := (TopologyByExample.CombSpace)) (h1 := h1))
theorem fact4MWDKTT6UQMA : CompactSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.compactSpace
theorem factNBQMXDLUH76T : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
theorem factYPUGB2DEYQL6 : TopologicalSpace.MetrizableSpace TopologyByExample.CompactCubes :=
  propLogic2ONNXVYZFURY _ _ factNBQMXDLUH76T (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompactCubes)))
theorem factP5QT3VZ5S74O : PerfectlyNormalSpace TopologyByExample.CompactCubes :=
  propLogic2ONNXVYZFURY _ _ factYPUGB2DEYQL6 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactCubes)))
theorem factFGI4KZXZFY7K : CompletelyNormalSpace TopologyByExample.CompactCubes :=
  propLogicOVQ5B3QYRHE2 _ _ factP5QT3VZ5S74O (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompactCubes)))
theorem factDZFZIHQ4LPVN : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_countableDenseHomogeneous
theorem factGPTAKFMAMJB3 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.countableDimensionalSpace
theorem factLSXSSQPDTHM3 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
theorem factT5PGSBOO25PM : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes) :=
  propLogicHSOW4744KAQM _ _ factLSXSSQPDTHM3 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem factLIIWFY3TOXAQ : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_embeddableInRealLine
theorem factEUD64BZTMS5R : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasCountableDispersionSet
theorem factRZ7IEOGQSINB : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasIsolatedPoint
theorem factC4HFFYA3SET3 : SecondCountableTopology TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.secondCountableTopology
theorem fact5YCSBW54YGO7 : LindelofSpace TopologyByExample.CompactCubes :=
  propLogicOVQ5B3QYRHE2 _ _ factC4HFFYA3SET3 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompactCubes)))
theorem factEFHX6VD4WZVT : RegularSpace TopologyByExample.CompactCubes :=
  propLogic2ONNXVYZFURY _ _ factYPUGB2DEYQL6 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompactCubes)))
theorem factE3RKTDZDCO4K : WeaklyLocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic2ONNXVYZFURY _ _ fact4MWDKTT6UQMA (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem factC5ZXWJW27FAS : LocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogicNA4FZDH3CX7X _ _ _ factEFHX6VD4WZVT factE3RKTDZDCO4K (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTU6VUFOSIE7D : Nonempty TopologyByExample.CompactCubes := by
  have h355 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h355
theorem fact734EQTAX3J3O : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes) :=
  have _h356 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogic27A7SAUGIGCQ _ _ factE3RKTDZDCO4K (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact4LHF5CT2445M : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
theorem fact4ZYBHEO5WNRB : TopologicalSpace.SeparableSpace TopologyByExample.CompactCubes :=
  propLogic2ONNXVYZFURY _ _ factC4HFFYA3SET3 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompactCubes)))
theorem factN346WXLYRYZG : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
theorem factUVBDUXRH3ZXR : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogicHSOW4744KAQM _ _ factN346WXLYRYZG (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem factBJVEXTMOLXU3 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogicBTI3WTX5LYSO _ _ factUVBDUXRH3ZXR (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem factSUOTT6NUVB2T : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factC4HFFYA3SET3 factFGI4KZXZFY7K factGPTAKFMAMJB3 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem factEIUP33AT2JFL : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogicHXGCY2TARWSJ _ _ _ fact5YCSBW54YGO7 factT5PGSBOO25PM (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
theorem factUMH54C4ZSRBV : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CompleteErdosInfinity) := TopologyByExample.CompleteErdosInfinity.not_abelianHomeomorphismGroup
theorem factFY4VWGKKMUB7 : TopologyByExample.HasDispersionPoint TopologyByExample.CompleteErdosInfinity := inferInstance
theorem factGEPZMTEAUULP : TopologyByExample.BiconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogicOVQ5B3QYRHE2 _ _ factFY4VWGKKMUB7 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factRJ5ZWTZ5Q2ID : ¬(Subsingleton TopologyByExample.CompleteErdosInfinity) :=
  propLogicBTI3WTX5LYSO _ _ factUMH54C4ZSRBV (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factC32BEJKAKCA5 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogicNXLAYIACK4BU _ _ _ factGEPZMTEAUULP factRJ5ZWTZ5Q2ID (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factYGLOMGWWZNAP : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact53DC76DAO5CA : BaireSpace TopologyByExample.CompleteErdosInfinity :=
  propLogicOVQ5B3QYRHE2 _ _ factYGLOMGWWZNAP (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factIDNRMFDNLWA6 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.CompleteErdosInfinity.not_sigmaCompactSpace
theorem factYHD3EEAJGTAH : ¬(CompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogicHSOW4744KAQM _ _ factIDNRMFDNLWA6 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factWI5I3JBLH5MB : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CompleteErdosInfinity) := TopologyByExample.CompleteErdosInfinity.not_compactOpenHomeoGroup
theorem factP56HYTLRYQ2C : TopologyByExample.FixedPointProperty TopologyByExample.CompleteErdosInfinity := TopologyByExample.CompleteErdosInfinity.fixedPointProperty
theorem factCBK2L5ZTFLMD : PreconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogicOVQ5B3QYRHE2 _ _ factP56HYTLRYQ2C (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factBPTOTBOQ2CSG : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2ONNXVYZFURY _ _ factYGLOMGWWZNAP (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factKSEZP3XQ5W42 : T2Space TopologyByExample.CompleteErdosInfinity :=
  propLogic2ONNXVYZFURY _ _ factBPTOTBOQ2CSG (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factH22NC655MSIN : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic7P4VMALEVM6E _ _ _ factKSEZP3XQ5W42 factC32BEJKAKCA5 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factQSLVELL2HBNN : ¬(ContractibleSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogicHSOW4744KAQM _ _ factH22NC655MSIN (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factNRP4OC3XQU7A : SecondCountableTopology TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact6VNWCYJAQFA5 : T1Space TopologyByExample.CompleteErdosInfinity :=
  propLogicOVQ5B3QYRHE2 _ _ factKSEZP3XQ5W42 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factN7K4TBHCYFCB : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogicD64B6PB763CN _ _ _ _ factFY4VWGKKMUB7 fact6VNWCYJAQFA5 factRJ5ZWTZ5Q2ID (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factJWXMALTT2GC6 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogicQOILV35227B2 _ _ _ _ _ factCBK2L5ZTFLMD factNRP4OC3XQU7A fact53DC76DAO5CA factN7K4TBHCYFCB (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factJLHSEGYPENOU : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdosInfinity := TopologyByExample.PolishSpaces.completeErdosDispersion_dimAtMostOne
theorem factKUFNVX2H4YQG : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2ONNXVYZFURY _ _ factJLHSEGYPENOU (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact2BJDSQET7XWH : RegularSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2ONNXVYZFURY _ _ factBPTOTBOQ2CSG (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factZHCPTPBRBIXD : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factKUFNVX2H4YQG factNRP4OC3XQU7A fact2BJDSQET7XWH (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact3ZNBW4AQ7GRZ : ¬(DiscreteTopology TopologyByExample.CompleteErdosInfinity) :=
  propLogicBTI3WTX5LYSO _ _ factWI5I3JBLH5MB (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factJSFD5OK2IPQO : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_embeddableInRealLine
theorem factKU2H6NZE5NYX : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompleteErdosInfinity :=
  propLogicOVQ5B3QYRHE2 _ _ factFY4VWGKKMUB7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factDK7PQ3JE7TAX : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdosInfinity) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factCBK2L5ZTFLMD fact6VNWCYJAQFA5 factRJ5ZWTZ5Q2ID (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact5DHKRCCCLGZ6 : LindelofSpace TopologyByExample.CompleteErdosInfinity :=
  propLogicOVQ5B3QYRHE2 _ _ factNRP4OC3XQU7A (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factHCHMUFN5RKRF : ¬(∃ o : LinearOrder TopologyByExample.CompleteErdosInfinity, @OrderTopology TopologyByExample.CompleteErdosInfinity _ o.toPreorder) := by
  have h409 : (SecondCountableTopology TopologyByExample.CompleteErdosInfinity) → (∃ o : LinearOrder TopologyByExample.CompleteErdosInfinity, @OrderTopology TopologyByExample.CompleteErdosInfinity _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity) := by
    clear * -
    let X : Type _ := TopologyByExample.CompleteErdosInfinity
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CompleteErdosInfinity := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity)
  have h408 : ¬(∃ o : LinearOrder TopologyByExample.CompleteErdosInfinity, @OrderTopology TopologyByExample.CompleteErdosInfinity _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity) (∃ o : LinearOrder TopologyByExample.CompleteErdosInfinity, @OrderTopology TopologyByExample.CompleteErdosInfinity _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompleteErdosInfinity) factNRP4OC3XQU7A factJSFD5OK2IPQO h409
  exact h408
theorem factZXZ4M6MKOT5B : ¬(LocallyCompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogicQ2XM2R4GORBT _ _ _ _ factCBK2L5ZTFLMD factBPTOTBOQ2CSG factIDNRMFDNLWA6 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factH56YNGBZW4SX : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factGEPZMTEAUULP factKSEZP3XQ5W42 factRJ5ZWTZ5Q2ID (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact4PRLY7KGH5E2 : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogicRPXJ56LLA5CL _ _ _ _ fact2BJDSQET7XWH factCBK2L5ZTFLMD factH56YNGBZW4SX (fun _ _ _ ↦ «conditional_rule.locally-orderable-regular-connected-implies-locally-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact4VM4XERWRASZ : ParacompactSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2ONNXVYZFURY _ _ factBPTOTBOQ2CSG (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factPBUBJCSY4BU5 : NormalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogicNA4FZDH3CX7X _ _ _ fact4VM4XERWRASZ factKSEZP3XQ5W42 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factOGXKZLBEGCID : TopologyByExample.PunctiformSpace TopologyByExample.CompleteErdosInfinity :=
  propLogicILAKSUV5ZV37 _ _ _ factKSEZP3XQ5W42 factGEPZMTEAUULP (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factWLLP7L6CZMAL : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdosInfinity :=
  propLogicVWKSLQRFF7X5 _ _ _ _ _ factCBK2L5ZTFLMD factKSEZP3XQ5W42 factOGXKZLBEGCID factRJ5ZWTZ5Q2ID (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)) (h4 := h4))
theorem factRWUKDKPIDJHH : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_rigid
theorem factTZBHT6SAUFWG : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogicNXLAYIACK4BU _ _ _ factNRP4OC3XQU7A factIDNRMFDNLWA6 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factMFEDOZNEP6IZ : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2ONNXVYZFURY _ _ factNRP4OC3XQU7A (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factOHDXB27XANVC : ¬(TotallyDisconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic35ABAMOZBBM3 _ _ _ factCBK2L5ZTFLMD fact3ZNBW4AQ7GRZ (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factJCZ35ZFMFRNB : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogicVXPYTCAQVOBL _ _ _ factGEPZMTEAUULP factKSEZP3XQ5W42 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factT6QO53D2KP47 : ¬(TotallySeparatedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogicBTI3WTX5LYSO _ _ factOHDXB27XANVC (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factAUPZUBF5FSHT : ¬(TopologyByExample.UltraparacompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factBPTOTBOQ2CSG factHCHMUFN5RKRF (fun _ _ ↦ «conditional_rule.ultraparacompact-metrizable-implies-linearly-orderable» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factYYWKN2JSABOW : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogicIRMZMUXRMMDI _ _ _ factPBUBJCSY4BU5 factKUFNVX2H4YQG (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factU27K4OQZXCLS : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogicCEAWPNL42FWE _ _ _ fact5DHKRCCCLGZ6 factAUPZUBF5FSHT (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem factH5K62LYUTHVU : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem factXOBO2ILNO2ST : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact5VFSHOWHY74B : BaireSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factAYT723KE6FN7 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
theorem factCYLY27RV5ZLM : TopologyByExample.LocalModels.Fixed false ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-locally-n-euclidean» (X := (ℕ)))
theorem fact46ZZDQRL7VW3 : ¬(TopologyByExample.BiconnectedSpace ℕ) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factCYLY27RV5ZLM factVFGF4EY7LHEF (fun _ h2 ↦ «conditional_rule.biconnected-locally-n-euclidean-implies-compact» (X := (ℕ)) (h2 := h2))
theorem factDK2VU2T23QOX : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factXOBO2ILNO2ST (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem factNNUUC6HDAYDH : CompletelyRegularSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factXOBO2ILNO2ST (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact6HBVRYYHNB2Q : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogicBTI3WTX5LYSO _ _ factXTPYIX4NOJ7A (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact4LFCQEDUHDVY : ¬(ContractibleSpace ℕ) :=
  propLogicHSOW4744KAQM _ _ fact6HBVRYYHNB2Q (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact276S4DMEXZMQ : LocallyConnectedSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem factD6VHW4RVWGLK : LocallyCompactSpace ℕ :=
  propLogicILAKSUV5ZV37 _ _ _ fact276S4DMEXZMQ factBT6N3LDMDCVD (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem factIQ2O3MPG4YZI : TopologyByExample.CoreCompactSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factD6VHW4RVWGLK (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact5KWQUD5MS5TH : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem factVHFYU5U3RL45 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem factGVG62FCSBBWY : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factBT6N3LDMDCVD (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem factKKXKMMLHL6XY : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factGVG62FCSBBWY (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact5MDG3442QGXJ : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factBT6N3LDMDCVD factVFGF4EY7LHEF (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem factMFQIINNMXBMT : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem factVPPZLQ4ICURE : ¬(TopologyByExample.HasDispersionPoint ℕ) :=
  propLogicBTI3WTX5LYSO _ _ fact46ZZDQRL7VW3 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℕ)))
theorem fact3S65DDYYO3GP : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogicOVDERZ3OLIMO _ _ _ factJY2G4VY62ZXB factXOBO2ILNO2ST (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact3PQJRGBLGRZY : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem factQCVMVQCGXYVL : TopologyByExample.HereditarilyParacompactSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ fact3PQJRGBLGRZY (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ)))
theorem factHGPMQ6ALBPPA : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factDK2VU2T23QOX (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem factSKNEE3JBF5W7 : T2Space ℕ :=
  propLogic2ONNXVYZFURY _ _ fact3PQJRGBLGRZY (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem factYMJTYCTZIQN4 : TopologyByExample.KCSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factSKNEE3JBF5W7 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem factAXLUVNBQBBT5 : LindelofSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem factCB4WWIUZAGXW : WeaklyLocallyCompactSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h494 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h494
  have h493 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h494
    exact (inferInstance))
  exact h493
theorem factDT647Q4HHE2V : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  have _h495 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic27A7SAUGIGCQ _ _ factCB4WWIUZAGXW (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact64RFBAA7DS3F : RegularSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factNNUUC6HDAYDH (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem factRHOQJCC7R4IO : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogicBTI3WTX5LYSO _ _ factH5K62LYUTHVU (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem factAHSVUTKSGPLY : ¬ IsMeagre (Set.univ : Set ℕ) :=
  have _h502 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic2ONNXVYZFURY _ _ fact5VFSHOWHY74B (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ)))
theorem factSEID3ZHK6EUD : SigmaCompactSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem factXRG76ZSZSM6O : TopologyByExample.UltranormalSpace ℕ :=
  propLogicVXPYTCAQVOBL _ _ _ factXOBO2ILNO2ST factHOXYCXMPGV2K (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-countable-implies-ultranormal» (X := (ℕ)))
theorem factZSJIJK5E2GUL : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factXRG76ZSZSM6O (fun _ ↦ «conditional_rule.ultranormal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem factLFXFDB237QQL : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_admitsTopologicalGroupStructure
theorem factGR4LQJNUTVAW : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_biconnected
theorem factGM427PHMRZVR : TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ factLFXFDB237QQL (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factXLRFNUYB2Q6F : CompactSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem factOO27OHBZLT2N : TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem factUQIWML6CSQI6 : WeaklyLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ factXLRFNUYB2Q6F (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact53A5U2KIMSCO : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factOO27OHBZLT2N factUQIWML6CSQI6 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factO5X6XJ6GJDOF : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem factO64FDBHVQW7D : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_pathPreconnectedSpace
theorem factGCHUUDOQK63Y : ¬(ContractibleSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogicHSOW4744KAQM _ _ factO64FDBHVQW7D (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factKVOTFIS4NV56 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_hasCountableDispersionSet
theorem fact7XQUQPUZ5OHZ : ¬(Countable TopologyByExample.DyadicSolenoid.Space) :=
  propLogicHSOW4744KAQM _ _ factKVOTFIS4NV56 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factQJ4LHUIIIZC5 : ¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_locallyConnectedSpace
theorem factNYP6UA476ECZ : ¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogicHSOW4744KAQM _ _ factQJ4LHUIIIZC5 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact6LIPYSCUECZU : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_torsion
theorem factKANM4FJRJSLD : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogicHSOW4744KAQM _ _ fact6LIPYSCUECZU (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factVZ6NZ625DHES : ¬(Subsingleton TopologyByExample.DyadicSolenoid.Space) :=
  propLogicBTI3WTX5LYSO _ _ factGR4LQJNUTVAW (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factGQ73TLBJFTQH : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DyadicSolenoid.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factLFXFDB237QQL factVZ6NZ625DHES (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factXB27OBEESSPN : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DyadicSolenoid.Space) :=
  propLogicBTI3WTX5LYSO _ _ factGR4LQJNUTVAW (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact54C2NL2RTFHL : TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ factGM427PHMRZVR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factKIQ4W7IIG2NV : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7P4VMALEVM6E _ _ _ fact54C2NL2RTFHL factNYP6UA476ECZ (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factILPLUIRM4NGL : ¬(IndiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogicHSOW4744KAQM _ _ factO64FDBHVQW7D (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factD35MTLQN3HHG : ¬(∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) := by
  have h537 : (∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) → (LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DyadicSolenoid.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space)
  have h536 : ¬(∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) (∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) factO5X6XJ6GJDOF factQJ4LHUIIIZC5 h537
  exact h536
theorem factEWATEF2HCZK5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
theorem factCYV47U7HKWUL : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogicHSOW4744KAQM _ _ factEWATEF2HCZK5 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factL5ASPYUE5NW2 : RegularSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ factOO27OHBZLT2N (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factGGSE5TACYWXR : ¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogicBTI3WTX5LYSO _ _ factKANM4FJRJSLD (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factBJJKD27O2K5H : SecondCountableTopology TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem factJD5JT2XTI5NX : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factBJJKD27O2K5H fact7XQUQPUZ5OHZ (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factDR4IJU3JCRNP : TopologicalSpace.SeparableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ factBJJKD27O2K5H (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factH734G6Z2BWRW : T2Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ factOO27OHBZLT2N (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact2JWGDBHIT6OK : ¬(TotallyDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogicHSOW4744KAQM _ _ factEWATEF2HCZK5 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact5YVVCS5Y5E6L : ¬(TotallySeparatedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact2JWGDBHIT6OK (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact6Y6EU3P4MVYT : ¬(ZeroDimensionalSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factO5X6XJ6GJDOF factILPLUIRM4NGL (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact7UXGMLMFPG3S : ¬(TopologyByExample.BiconnectedSpace Bool) :=
  propLogicHSOW4744KAQM _ _ factL2AEPAGEGLDJ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Bool)))
theorem fact7SIMYLZ75VH3 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogicBTI3WTX5LYSO _ _ factL2AEPAGEGLDJ (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem factQVOHYBF2FZE6 : ¬(ContractibleSpace Bool) :=
  propLogicHSOW4744KAQM _ _ fact7SIMYLZ75VH3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Bool)))
theorem factDSAVAFEVTSED : Countable Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem factXX2IP5AIBPUC : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factUALHLJXZ5F6V (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact5GHANZSUCI62 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factUALHLJXZ5F6V (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem factJWC7VIN4CLB2 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact5GHANZSUCI62 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact6UGMLAWJWQMX : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogicZZGHTQPGM6GV _ _ _ factMCX7EKVT3VTI fact6GFQAZL5XJ4F (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem factHIGK3ZGWBAPV : TopologyByExample.HasCountableDispersionSet Bool :=
  propLogic2ONNXVYZFURY _ _ factUALHLJXZ5F6V (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Bool)))
theorem factLEUEWRP47GMS : ¬(TopologyByExample.HasDispersionPoint Bool) :=
  propLogicBTI3WTX5LYSO _ _ fact7UXGMLMFPG3S (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Bool)))
theorem factDXS7A3AEBYTZ : TopologyByExample.ScatteredSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem factODWB56WWDZOA : TopologyByExample.HasIsolatedPoint Bool :=
  propLogicOVDERZ3OLIMO _ _ _ factDXS7A3AEBYTZ factMCX7EKVT3VTI (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact3XDCPFZ2Y5CU : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogicZZGHTQPGM6GV _ _ _ fact7MBE5QM3AHDX fact6GFQAZL5XJ4F (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem factJIKAH2LTSILV : LocallyConnectedSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem factIVDC6QRFCKCG : WeaklyLocallyCompactSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionQJK7PO5FHGKX : Nonempty Bool := by
  have h588 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h588
  have h587 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h588
    exact (inferInstance))
  exact h587
theorem factW2WRIPCSCDLL : ¬(TopologyByExample.NowhereLocallyCompactSpace Bool) :=
  have _h589 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic27A7SAUGIGCQ _ _ factIVDC6QRFCKCG (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (Bool)))
theorem fact6TTNJ44ZKYAK : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic6WHBTTNKKPNE _ _ _ fact3XDCPFZ2Y5CU factMCX7EKVT3VTI (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact7IHJAARVWI4J : SigmaCompactSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factDQORMFDCDOSA (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem factDWDE2TH7222K : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem factHLFWBCIC7ETO : TotallySeparatedSpace Bool :=
  propLogic5YCGARLOECJA _ _ _ factDWDE2TH7222K factL2AEPAGEGLDJ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem factRRPFSDBQI7WU : TopologyByExample.UltranormalSpace Bool :=
  propLogicB6XQEAJICZUX _ _ _ factDSAVAFEVTSED factI6M7N4X37LMJ (fun _ _ ↦ «conditional_rule.countable-zero-dimensional-implies-ultranormal» (X := (Bool)))
theorem factS7ZCFE72PA3K : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factRRPFSDBQI7WU (fun _ ↦ «conditional_rule.ultranormal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem factWNBW3A5WVTE6 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem factETMFB3GLU4DU : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem factUDBW52A4RULK : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact4GINKCS6A5VH : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact43LU25CFLHRD : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem factPYPP4KO26BZQ : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ fact43LU25CFLHRD (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem factREV4H6YGSS2R : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicNA4FZDH3CX7X _ _ _ fact4GINKCS6A5VH factPYPP4KO26BZQ (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem factZRAYCV5DZFYL : ∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder := TopologyByExample.PolishSpaces.halfOpenInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factENZ427GH4AS3 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := by
  first
  | infer_instance
  |
    have h608 : (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) := by
      clear * -
      let X : Type _ := Set.Ico (0 : ℝ) 1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
    have h607 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) factZRAYCV5DZFYL h608
    exact h607
theorem factM3M7SFLNNL4D : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ factETMFB3GLU4DU (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact3L6H6WHKYNVI : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ factM3M7SFLNNL4D (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem factIZ5V4J5222FS : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem factL3SHIYNEOITV : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ factIZ5V4J5222FS (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem factCZ72Q7INLM26 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem factZPWZFJVP54AL : TopologyByExample.LocalModels.Charts (Set.Ico (0 : ℝ) 1) (Set.Ici (0 : ℝ)) := TopologyByExample.LocalModels.half_open
theorem factB2OSXMXX27C5 : ¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic27A7SAUGIGCQ _ _ factZPWZFJVP54AL (fun h1 ↦ «conditional_rule.locally-half-line-implies-not-has-isolated-point» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem factW7YH2WZ4QIHJ : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
theorem factZOWNJIZNXCIA : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicOOVH3KWX4NDS _ _ _ _ _ factL3SHIYNEOITV factCZ72Q7INLM26 factB2OSXMXX27C5 factW7YH2WZ4QIHJ (fun _ _ _ h4 ↦ «conditional_rule.locally-connected-embeddable-in-real-line-cdh-no-iso-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)) (h4 := h4))
theorem factLWWZ5N7IBWEL : TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ factCZ72Q7INLM26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
theorem factKJRK375G3GW4 : TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ factCZ72Q7INLM26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)))
theorem factPRMXLJPRFKTB : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
theorem factEI6OMLV4HYPQ : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionQMMU5MYLGAEB : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h625 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h625
theorem factD6YRZ36PPKAI : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h626 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogicBTI3WTX5LYSO _ _ factEI6OMLV4HYPQ (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem factSWEKIUFRWEIB : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogicPO62FX7M2V75 _ _ _ factPRMXLJPRFKTB factD6YRZ36PPKAI (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem factBAW2HY7PURIN : TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ factKJRK375G3GW4 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
theorem factXJ2SWJVUYCIL : TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ factCZ72Q7INLM26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)))
theorem factPYHLCNXAWHYE : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ factCZ72Q7INLM26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem factCQ7AUYOT2NMF : LindelofSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ factPYHLCNXAWHYE (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Set.Ico (0 : ℝ) 1)))
theorem factURXMBEZIGLDO : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ fact4GINKCS6A5VH (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem factQAQGCL5UB5RH : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicNA4FZDH3CX7X _ _ _ factURXMBEZIGLDO factPYPP4KO26BZQ (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem factTUP2ARYO5GNJ : ¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1)) :=
  have _h642 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogic27A7SAUGIGCQ _ _ factPYPP4KO26BZQ (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem factO3UKLB4MKDM4 : TopologyByExample.LocalHomotopy.OpenPathComponents ((Set.Ico (0 : ℝ) 1)) :=
  propLogicOVQ5B3QYRHE2 _ _ factM3M7SFLNNL4D (fun _ ↦ «conditional_rule.path-connected-implies-open-path-components» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact5FE27C2HDAY3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicCEAWPNL42FWE _ _ _ factM3M7SFLNNL4D factD6YRZ36PPKAI (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem factI2UAASIIP3MN : ¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicHSOW4744KAQM _ _ fact5FE27C2HDAY3 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem factATWLAYESSI2X : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicBTI3WTX5LYSO _ _ factWNBW3A5WVTE6 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem factA6FEQK2X7C3L : ¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicZZGHTQPGM6GV _ _ _ factETMFB3GLU4DU factD6YRZ36PPKAI (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem factLQTRWRZX3WAM : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ factPYHLCNXAWHYE (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact2CRRK2V44S2R : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ fact43LU25CFLHRD (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem factC5YUUAMOYNAQ : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicHSOW4744KAQM _ _ fact5FE27C2HDAY3 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem factMDCVDWSWHDWX : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicHXGCY2TARWSJ _ _ _ factO3UKLB4MKDM4 factZOWNJIZNXCIA (fun h1 _ ↦ «conditional_rule.open-path-components-totally-separated-implies-countable-dense-homogeneous» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem factZXAOK7ZW2DLG : ¬(TopologyByExample.UltraparacompactSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic35ABAMOZBBM3 _ _ _ factIZ5V4J5222FS factW7YH2WZ4QIHJ (fun _ _ ↦ «conditional_rule.cw-complex-ultraparacompact-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact2N6RJ44S452P : TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factPYHLCNXAWHYE factENZ427GH4AS3 factLWWZ5N7IBWEL (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact2UPJVHSH2MDN : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicCEAWPNL42FWE _ _ _ factCQ7AUYOT2NMF factZXAOK7ZW2DLG (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := (Set.Ico (0 : ℝ) 1)))
theorem factTB7WGTIWXYXY : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.isCompletelyMetrizableSpace
theorem factTJ7Y25BDNX7O : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.secondCountableTopology
theorem fact22JIDME5OUEC : TopologicalSpace.SeparableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2ONNXVYZFURY _ _ factTJ7Y25BDNX7O (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factJX4DDLKSAYFF : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_hasCountableDispersionSet
theorem factTXH3YMRZHAEB : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogicYIQJGPURAYZR _ _ _ _ factTB7WGTIWXYXY fact22JIDME5OUEC factJX4DDLKSAYFF (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factREE4VVS2OLAY : CompactSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.compactSpace
theorem factRRWSQ23HKPYN : TopologicalSpace.MetrizableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2ONNXVYZFURY _ _ factTB7WGTIWXYXY (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factYALLJD6Q4HU7 : PerfectlyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2ONNXVYZFURY _ _ factRRWSQ23HKPYN (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factYKEXQTLSRIPS : CompletelyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogicOVQ5B3QYRHE2 _ _ factYALLJD6Q4HU7 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factO3TKJ2K74H3F : TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.fixedPointProperty
theorem factTTXXUZPMBHN6 : PreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogicOVQ5B3QYRHE2 _ _ factO3TKJ2K74H3F (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factSHBISO7ZBJ6Y : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_countableDenseHomogeneousSpace
theorem factD3JXZ4EAFDOM : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_weaklyInfiniteDimensionalSpace
theorem factLVL4PKSXRCE7 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogicAWLGMXG4S3EI _ _ _ _ factTJ7Y25BDNX7O factYKEXQTLSRIPS factD3JXZ4EAFDOM (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact3MY3FBPBYIFU : T2Space TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.t2Space
theorem factKMAZPZYL5UXE : NormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogicB6XQEAJICZUX _ _ _ factREE4VVS2OLAY fact3MY3FBPBYIFU (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factW2F4D4LXGYLF : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogicNXLAYIACK4BU _ _ _ factKMAZPZYL5UXE factD3JXZ4EAFDOM (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factMHKIZD7CZ46Q : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogicHSOW4744KAQM _ _ factW2F4D4LXGYLF (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact4KQSEDRHUJPS : ¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail) :=
  propLogicBTI3WTX5LYSO _ _ factSHBISO7ZBJ6Y (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factNOOXHLR2LZX7 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_embeddableInRealLine
theorem factADPL6I7WCINL : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogicBTI3WTX5LYSO _ _ factJX4DDLKSAYFF (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact36T5EK3E52FU : T1Space TopologyByExample.HilbertCubeWithTail :=
  propLogicOVQ5B3QYRHE2 _ _ fact3MY3FBPBYIFU (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factAQQAI6NMP4FY : ¬(TopologyByExample.RigidSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_rigidSpace
theorem fact53OEPNTPDE5X : ¬(Subsingleton TopologyByExample.HilbertCubeWithTail) :=
  propLogicBTI3WTX5LYSO _ _ factAQQAI6NMP4FY (fun _ ↦ «conditional_rule.subsingleton-implies-rigid» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact6DFV2JL3KYHP : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factTTXXUZPMBHN6 fact36T5EK3E52FU fact53OEPNTPDE5X (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factFPHMDZZXBO5N : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_homogeneousSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factTCHMJLVLKVF4 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := by
  have h699 : (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) → (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := by
    clear * -
    let X : Type _ := TopologyByExample.HilbertCubeWithTail
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
  have h698 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) factTJ7Y25BDNX7O factNOOXHLR2LZX7 h699
  exact h698
theorem factOTIHYVSL5MVW : RegularSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2ONNXVYZFURY _ _ factRRWSQ23HKPYN (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factUX736FE2QX2Q : WeaklyLocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2ONNXVYZFURY _ _ factREE4VVS2OLAY (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factXOAQ2XWCOESK : LocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogicNA4FZDH3CX7X _ _ _ factOTIHYVSL5MVW factUX736FE2QX2Q (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factDE6JA7AIX6AR : LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.locallyConnectedSpace
theorem factRHEV5AWZYNVP : LocallyPathConnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogicVXPYTCAQVOBL _ _ _ factTB7WGTIWXYXY factDE6JA7AIX6AR (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionMQBCPGBLNGCM : Nonempty TopologyByExample.HilbertCubeWithTail := by
  have h709 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  exact h709
theorem factR4ESMJQPRTFR : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail) :=
  have _h710 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic27A7SAUGIGCQ _ _ factUX736FE2QX2Q (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factP4A6HBVL6G6O : ¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogicBTI3WTX5LYSO _ _ factJX4DDLKSAYFF (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factDIWJRPFAAAR4 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogicZZGHTQPGM6GV _ _ _ factREE4VVS2OLAY factP4A6HBVL6G6O (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factEBNH2ASGIYBS : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogicPO62FX7M2V75 _ _ _ fact36T5EK3E52FU factP4A6HBVL6G6O (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factE4JK3BQNJG6J : SigmaCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2ONNXVYZFURY _ _ factREE4VVS2OLAY (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factICLIGC5LQPGX : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factRHEV5AWZYNVP fact4KQSEDRHUJPS (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factZDGYCCWD6BU3 : ¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogicBTI3WTX5LYSO _ _ factP4A6HBVL6G6O (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem factB4G73PUDX2LH : ¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogicUUQU4HMOJRAE _ _ _ _ factTJ7Y25BDNX7O fact36T5EK3E52FU factNOOXHLR2LZX7 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact77HVQH2P7HGV : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
theorem factGLINO7MFBYCC : BaireSpace TopologyByExample.InfiniteBroom :=
  propLogicOVQ5B3QYRHE2 _ _ fact77HVQH2P7HGV (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.InfiniteBroom)))
theorem fact5NDI3DR3GK7T : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
theorem factSONJCEYCTYS7 : ¬(CompactSpace TopologyByExample.InfiniteBroom) :=
  propLogicHSOW4744KAQM _ _ fact5NDI3DR3GK7T (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem factF4YMEKSYAMWQ : PreconnectedSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.preconnectedSpace
theorem factFETKBAD3354F : SigmaCompactSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.sigmaCompactSpace
theorem fact3XJ62Y6RKMUL : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteBroom :=
  propLogic2ONNXVYZFURY _ _ fact77HVQH2P7HGV (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteBroom)))
theorem factPISRYO2TSGAJ : RegularSpace TopologyByExample.InfiniteBroom :=
  propLogic2ONNXVYZFURY _ _ fact3XJ62Y6RKMUL (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.InfiniteBroom)))
theorem factAUVPJGEVPRBA : T2Space TopologyByExample.InfiniteBroom :=
  propLogic2ONNXVYZFURY _ _ fact3XJ62Y6RKMUL (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteBroom)))
theorem factSNPINHCHWZYT : T1Space TopologyByExample.InfiniteBroom :=
  propLogicOVQ5B3QYRHE2 _ _ factAUVPJGEVPRBA (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteBroom)))
theorem factHSTKY2DQUJTZ : TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom := TopologyByExample.PolishSpaces.infiniteBroom_hasCountableDispersionSet
theorem factSVMP3CPFYO6I : TopologyByExample.DimAtMostOneSpace TopologyByExample.InfiniteBroom :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factFETKBAD3354F factPISRYO2TSGAJ factSNPINHCHWZYT factHSTKY2DQUJTZ (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.InfiniteBroom)))
theorem factIRW7MICXJ34S : TopologyByExample.FiniteDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic2ONNXVYZFURY _ _ factSVMP3CPFYO6I (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.InfiniteBroom)))
theorem factXEDSWUQ724I2 : TopologyByExample.EuclideanEmbeddable TopologyByExample.InfiniteBroom := TopologyByExample.EuclideanEmbeddable.planar
theorem factBMXGYPAQDUZS : SecondCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic2ONNXVYZFURY _ _ factXEDSWUQ724I2 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.InfiniteBroom)))
theorem factVIBGQRQE7FC7 : TopologyByExample.CountableDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factIRW7MICXJ34S factBMXGYPAQDUZS factPISRYO2TSGAJ (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.InfiniteBroom)))
theorem factF5MBDYK5N6Z5 : ¬(DiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogicHSOW4744KAQM _ _ fact5NDI3DR3GK7T (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem factIBCYRCEP7Y4L : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_embeddableInRealLine
theorem fact54SHYOWJJOZE : ¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionBTS2PALSXWYF : Nonempty TopologyByExample.InfiniteBroom := by
  have h750 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  exact h750
theorem factMXF6XTHZIMUP : ¬(Subsingleton TopologyByExample.InfiniteBroom) :=
  have _h751 : Nonempty TopologyByExample.InfiniteBroom := conditionBTS2PALSXWYF
  propLogicBTI3WTX5LYSO _ _ fact54SHYOWJJOZE (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.InfiniteBroom)))
theorem factTUWJNP6NBKS3 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteBroom) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factF4YMEKSYAMWQ factSNPINHCHWZYT factMXF6XTHZIMUP (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteBroom)))
theorem factF72HWDNH7W2H : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
theorem factMW55ZJNCVSAJ : ¬(IndiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogicHSOW4744KAQM _ _ factF72HWDNH7W2H (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem factDK4HSJALCKVC : ¬(LocallyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogicHSOW4744KAQM _ _ fact5NDI3DR3GK7T (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem factWFTOG5D357EH : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
theorem factOKMWE72DRXDZ : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.InfiniteBroom) :=
  propLogicRPXJ56LLA5CL _ _ _ _ factPISRYO2TSGAJ factF4YMEKSYAMWQ factWFTOG5D357EH (fun _ _ _ ↦ «conditional_rule.locally-orderable-regular-connected-implies-locally-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem factYN3KTP5CUHFG : ParacompactSpace TopologyByExample.InfiniteBroom :=
  propLogic2ONNXVYZFURY _ _ fact3XJ62Y6RKMUL (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.InfiniteBroom)))
theorem factVJAVKY2PSW4B : NormalSpace TopologyByExample.InfiniteBroom :=
  propLogicNA4FZDH3CX7X _ _ _ factYN3KTP5CUHFG factAUVPJGEVPRBA (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem factDOMPDCAX5SAO : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogicJVTJJHGZ6RRZ _ _ _ _ _ factAUVPJGEVPRBA factGLINO7MFBYCC factFETKBAD3354F factMXF6XTHZIMUP (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.InfiniteBroom)))
theorem fact4XY733D32DX7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
theorem factSIIB7Z2GP5K7 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.InfiniteBroom) :=
  propLogicHSOW4744KAQM _ _ fact4XY733D32DX7 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem factFGUKISERWQOX : ¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_rigid
theorem factTE4NH2KK2RRP : ¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom) :=
  propLogic35ABAMOZBBM3 _ _ _ factF4YMEKSYAMWQ factMW55ZJNCVSAJ (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.InfiniteBroom)))
theorem factSJBSB3CXBIAE : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InfiniteBroom) :=
  propLogicYBXLQPAK6EFF _ _ _ fact3XJ62Y6RKMUL factTE4NH2KK2RRP (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.InfiniteBroom)))
theorem factHF3QPKAZA6Z5 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteBroom :=
  propLogic2ONNXVYZFURY _ _ factBMXGYPAQDUZS (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.InfiniteBroom)))
theorem factSCNYMSIE4XSE : ¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogicHSOW4744KAQM _ _ fact4XY733D32DX7 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem factJRZPCDVYLCUD : ¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom) :=
  propLogicBTI3WTX5LYSO _ _ factSCNYMSIE4XSE (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem factDIHK45WLBMH5 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogicIRMZMUXRMMDI _ _ _ factVJAVKY2PSW4B factIRW7MICXJ34S (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.InfiniteBroom)))
theorem factESFGMDM4O2DW : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.completelyMetrizable
theorem factNXADMLUFFUCY : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.embeddableInRealLine
theorem factAA3I4IZKWJ7Q : TopologyByExample.CountableDimensionalSpace TopologyByExample.PolishInterlace.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factNXADMLUFFUCY (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.PolishInterlace.Space)))
theorem fact7LPJLWRKQ7AZ : TopologyByExample.DimAtMostOneSpace TopologyByExample.PolishInterlace.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factNXADMLUFFUCY (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.PolishInterlace.Space)))
theorem factZVACAONCQ6KO : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic2ONNXVYZFURY _ _ fact7LPJLWRKQ7AZ (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)))
theorem factJFBSOVO3OGX2 : TopologyByExample.HasCountableDispersionSet TopologyByExample.PolishInterlace.Space :=
  propLogic2ONNXVYZFURY _ _ factNXADMLUFFUCY (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.PolishInterlace.Space)))
theorem factVA373CY4KRPL : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PolishInterlace.Space) := TopologyByExample.PolishInterlace.not_hasIsolatedPoint
theorem factP6M52INGKRY2 : SigmaCompactSpace TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.sigmaCompact
theorem fact6FAPEREAOUWQ : LindelofSpace TopologyByExample.PolishInterlace.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factP6M52INGKRY2 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.PolishInterlace.Space)))
theorem factIKZD46CJLRMC : TopologicalSpace.MetrizableSpace TopologyByExample.PolishInterlace.Space :=
  propLogic2ONNXVYZFURY _ _ factESFGMDM4O2DW (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PolishInterlace.Space)))
theorem factKGPANSNC7NPY : ParacompactSpace TopologyByExample.PolishInterlace.Space :=
  propLogic2ONNXVYZFURY _ _ factIKZD46CJLRMC (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PolishInterlace.Space)))
theorem factAHTOO4AQB3QC : T2Space TopologyByExample.PolishInterlace.Space :=
  propLogic2ONNXVYZFURY _ _ factIKZD46CJLRMC (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolishInterlace.Space)))
theorem factSDCFPHEEQIGE : NormalSpace TopologyByExample.PolishInterlace.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factKGPANSNC7NPY factAHTOO4AQB3QC (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.PolishInterlace.Space)))
theorem fact5CWPQLPM4TJT : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolishInterlace.Space) := TopologyByExample.PolishInterlace.not_nowhereLocallyCompact
theorem factEKCBP5OVQFS4 : ¬(TotallyDisconnectedSpace TopologyByExample.PolishInterlace.Space) := TopologyByExample.PolishInterlace.not_totallyDisconnected
theorem factSSTJFTEBY5IE : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factNXADMLUFFUCY factEKCBP5OVQFS4 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (TopologyByExample.PolishInterlace.Space)))
theorem factOTLV4MZSIBRB : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PolishInterlace.Space) :=
  propLogicHSOW4744KAQM _ _ factSSTJFTEBY5IE (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.PolishInterlace.Space)))
theorem fact76TDCGKDQVQZ : SecondCountableTopology TopologyByExample.PolishInterlace.Space :=
  propLogic2ONNXVYZFURY _ _ factNXADMLUFFUCY (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (TopologyByExample.PolishInterlace.Space)))
theorem factLBECPFOMYUZC : TopologicalSpace.SeparableSpace TopologyByExample.PolishInterlace.Space :=
  propLogic2ONNXVYZFURY _ _ fact76TDCGKDQVQZ (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PolishInterlace.Space)))
theorem fact3JCERZCSV5J6 : T1Space TopologyByExample.PolishInterlace.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factAHTOO4AQB3QC (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolishInterlace.Space)))
theorem fact6QF2WVHCEEEF : ¬(TotallySeparatedSpace TopologyByExample.PolishInterlace.Space) :=
  propLogicBTI3WTX5LYSO _ _ factEKCBP5OVQFS4 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PolishInterlace.Space)))
theorem factC5IWHZEIS663 : ¬(TopologyByExample.UltraparacompactSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factESFGMDM4O2DW factEKCBP5OVQFS4 (fun _ _ ↦ «conditional_rule.completely-metrizable-ultraparacompact-implies-totally-disconnected» (X := (TopologyByExample.PolishInterlace.Space)))
theorem fact7YAB4UIHA7PY : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolishInterlace.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factSDCFPHEEQIGE factZVACAONCQ6KO (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)))
theorem factFJIHHVTSA2YV : ¬(ZeroDimensionalSpace TopologyByExample.PolishInterlace.Space) :=
  propLogicCEAWPNL42FWE _ _ _ fact6FAPEREAOUWQ factC5IWHZEIS663 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := (TopologyByExample.PolishInterlace.Space)))
theorem fact7B7T2TW7IBI2 : ¬(CompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) :=
  propLogicOANGXDX5MQHV _ _ _ factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem fact4ZFWHAZGZ4AJ : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) :=
  propLogicDQ53D6FEWALC _ _ _ factESFGMDM4O2DW factBBYOC3E5WOK3 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factTASCH7RM6CQX : TopologyByExample.EmbeddableInRealLine (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) :=
  propLogicDQ53D6FEWALC _ _ _ factNXADMLUFFUCY factI6J5PHW6NQ4D («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factYOHC5NEGOTZE : ¬(LocallyCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) :=
  propLogicOANGXDX5MQHV _ _ _ factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factBU7RQL6FC3YB : ¬(∃ o : LinearOrder (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)), @OrderTopology (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) _ o.toPreorder) := TopologyByExample.PolishInterlace.not_orderable_baire
theorem factMKBSTIOS4VAT : ¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) :=
  propLogicC2LOA36D7C3U _ _ _ _ _ fact4ZFWHAZGZ4AJ factTASCH7RM6CQX factYOHC5NEGOTZE factBU7RQL6FC3YB (fun _ _ _ h4 ↦ «conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (h4 := h4))
theorem factHGYRIR5G5GA5 : TopologyByExample.CountableDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) :=
  propLogicDQ53D6FEWALC _ _ _ factAA3I4IZKWJ7Q factIVZVLOMIR6MT («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factSJBT243W7U5S : TopologyByExample.DimAtMostOneSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) :=
  propLogicDQ53D6FEWALC _ _ _ fact7LPJLWRKQ7AZ fact37ECF7CLB6QH («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem fact75PHURLT57VU : ¬(DiscreteTopology (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) :=
  propLogicOANGXDX5MQHV _ _ _ factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem fact2IW6XF76QA2K : TopologyByExample.FiniteDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) :=
  propLogicDQ53D6FEWALC _ _ _ factZVACAONCQ6KO factFQWOGDOBUFFM («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factCUCH2GSIAJCO : TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) :=
  propLogicDQ53D6FEWALC _ _ _ factJFBSOVO3OGX2 factRX3P67KREOVR («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factLGGORL2LBYP6 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) :=
  propLogicRHGOBAVQJMDQ _ _ _ factVA373CY4KRPL factA4WH2RFKMWJX («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factUV3TOEB6KLUL : ¬(LocallyConnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) :=
  propLogicOANGXDX5MQHV _ _ _ factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem fact27KK2WTTAGCQ : ¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) :=
  propLogic5AHXCUDKUIYD _ _ _ fact5CWPQLPM4TJT («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factBFQHTGTXRL6P : ¬(TopologyByExample.PunctiformSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) :=
  propLogic5AHXCUDKUIYD _ _ _ factOTLV4MZSIBRB («conditional_rule.sum-punctiform» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factCZ2D7T724YXS : ¬(TopologyByExample.RigidSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) :=
  propLogicJWH3GYU5KA63 _ _ _ fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factSO6JIPERWG2T : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) :=
  propLogicOANGXDX5MQHV _ _ _ fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem fact2YLYLZOSKWJW : TopologicalSpace.SeparableSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) :=
  propLogicDQ53D6FEWALC _ _ _ factLBECPFOMYUZC factS3AVZIU5ZFIB («conditional_rule.sum-separable» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factFSQNXF5PMDDY : ¬(SigmaCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) :=
  propLogicOANGXDX5MQHV _ _ _ factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factLF2CSBS4XK7V : T1Space (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) :=
  propLogicDQ53D6FEWALC _ _ _ fact3JCERZCSV5J6 fact2BL7I3WPHVZ6 («conditional_rule.sum-t1» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factHTG33LM6VMRO : ¬(TotallyDisconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) :=
  propLogic5AHXCUDKUIYD _ _ _ factEKCBP5OVQFS4 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factYTM7FQCS5A6K : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) :=
  propLogic5AHXCUDKUIYD _ _ _ factSSTJFTEBY5IE («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factK5V4R56LG2FC : ¬(TotallySeparatedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) :=
  propLogic5AHXCUDKUIYD _ _ _ fact6QF2WVHCEEEF («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factD6PHOVLEOKQ3 : TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) :=
  propLogicDQ53D6FEWALC _ _ _ fact7YAB4UIHA7PY factODQBWEYKKRH5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factSASMRXT6UKFH : ¬(ZeroDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) :=
  propLogic5AHXCUDKUIYD _ _ _ factFJIHHVTSA2YV («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
theorem factTLLITFECCQSB : CompactSpace (OnePoint (ℕ)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem factIGRGQUIEWV2Y : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic5NROYUJ75XQI _ _ _ _ _ _ _ _ factRSWT63ZE73VV factHOXYCXMPGV2K («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem factRQ3K6JIYG5H3 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ factIGRGQUIEWV2Y (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint (ℕ))))
theorem factBIHVIRCKHOXR : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ factTLLITFECCQSB (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem factLN4MM4DWQVO4 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ factRQ3K6JIYG5H3 factBIHVIRCKHOXR (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem factM3U2F7SZWQ7P : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic7WQE6H76QIW7 _ _ _ _ factYMJTYCTZIQN4 factIQ2O3MPG4YZI («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem factKJGLG433DHP4 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogicSEI325XUY5XD _ _ factVHFYU5U3RL45 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem factTQ6OAF7PQ67I : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogicC2OWQL45XLPU _ _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW factGVG62FCSBBWY («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem factPN2FTHQXD7NN : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogicAHLBXSEGHYIE _ _ factVFGF4EY7LHEF («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem factAGRDPTRTZ7RO : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factKKXKMMLHL6XY (fun _ ↦ «conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem factPEULGKFQDCFQ : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic5FNOLVT54PNP _ _ _ _ _ _ _ _ factMFQIINNMXBMT («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem factAAAXFOPGVBET : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogicNWOGHX4ZCO42 _ _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW factQCVMVQCGXYVL («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
theorem factH7343SK6NUTW : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogicVXPYTCAQVOBL _ _ _ factM3U2F7SZWQ7P factAAAXFOPGVBET (fun _ _ ↦ «conditional_rule.core-compact-hereditarily-paracompact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem factMKPW5XQMTYOX : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogicVSDGXN4GWEPC _ _ _ factBDRKDOJASCVW factCB4WWIUZAGXW («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem factTLHBEMTC7YVR : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factYH63BDNP45YY («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (ℕ)))
theorem factH3W3ASCRXCF4 : ¬(LocallyPathConnectedSpace (OnePoint (ℕ))) :=
  propLogic7P4VMALEVM6E _ _ _ factTLHBEMTC7YVR factPN2FTHQXD7NN (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (OnePoint (ℕ))))
theorem factIEUOMISJKKDM : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factMKPW5XQMTYOX factH3W3ASCRXCF4 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (OnePoint (ℕ))))
theorem factMFLQE2HNUPBX : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factJY2G4VY62ZXB («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem factP72PPWU4RBKB : T1Space (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factJLP57V5TYRIU («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem factARFJEBTB6GZC : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogicVXPYTCAQVOBL _ _ _ factMFLQE2HNUPBX factP72PPWU4RBKB (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem factNKLMP4BJLK7Z : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factARFJEBTB6GZC (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem factYVTRC3FWFYOI : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ factIGRGQUIEWV2Y (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact233J6M3KDARZ : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factDA5EWWZ2Q4L7 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem factA3X2JY4JT74H : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ factTLLITFECCQSB (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem factYXYGYFNYPN64 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogicV6SBFFCWOE6F _ _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW factZSJIJK5E2GUL («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem factYRVPQ3QFTO2H : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem factCQRCTFN4WQS2 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem factUWJ5QALIGAHT : CompactSpace Unit :=
  propLogicZ5QG5UVBVFQI _ _ _ factYRVPQ3QFTO2H factCQRCTFN4WQS2 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem factCQR7XACGEEDB : Subsingleton Unit := inferInstance
theorem fact56263QZYBQ4A : DiscreteTopology Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem factCO53UPNO2S7E : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ fact56263QZYBQ4A (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem factXBB3FB6T4XVQ : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQRCTFN4WQS2 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact7RZSVCYMOY77 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem factT4ZJQN437INL : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQRCTFN4WQS2 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem factUTGELA6WK3LE : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factT4ZJQN437INL (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem factW5C6AGMQFP6V : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic2ONNXVYZFURY _ _ factCQRCTFN4WQS2 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition5OMHYXXV3FMG : Nonempty Unit := by
  have h929 : Nonempty Unit := inferInstance
  exact h929
theorem fact5DGSR5KVH76M : TopologyByExample.HasIsolatedPoint Unit :=
  have _h930 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem factZQSFFM3NNBZF : LocallyConnectedSpace Unit :=
  propLogic2ONNXVYZFURY _ _ fact7RZSVCYMOY77 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact3FCIORDIKNBW : T2Space Unit :=
  propLogic2ONNXVYZFURY _ _ fact7RZSVCYMOY77 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem factFXSQG2MY7LFH : NormalSpace Unit :=
  propLogicB6XQEAJICZUX _ _ _ factUWJ5QALIGAHT fact3FCIORDIKNBW (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem factS5CIHGBI63UB : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic5WFBFOOQH3TN _ _ fact5DGSR5KVH76M (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem factOKPNDP4FG3A3 : SecondCountableTopology Unit :=
  propLogic2ONNXVYZFURY _ _ factCQRCTFN4WQS2 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem factOJZBE3JPJAET : TopologicalSpace.SeparableSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factOKPNDP4FG3A3 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem factOWEHMMPA37ID : SigmaCompactSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factUWJ5QALIGAHT (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem factGXCD5IOTW6PQ : T1Space Unit :=
  propLogicOVQ5B3QYRHE2 _ _ fact3FCIORDIKNBW (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem factP4XW25DR3NVD : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogicIRMZMUXRMMDI _ _ _ factFXSQG2MY7LFH factUTGELA6WK3LE (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem factORBRTPO755C3 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h951 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h951
theorem factWNG4EI44ISMV : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h952 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h953 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ factORBRTPO755C3 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem factEBUKQLY4W6LC : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem factY7G3ZQZYBC35 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factEBUKQLY4W6LC factEBUKQLY4W6LC (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem factJ25ZO2W7KIEC : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact3HSLZOPX4KLE : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem factEHKAO3LN3XCQ : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ fact3HSLZOPX4KLE (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem factAGW3VRVFLDV5 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factEHKAO3LN3XCQ factEHKAO3LN3XCQ (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem factXUMWXIA6HX3A : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem factNJHBFIV6BQT5 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem factGL3NJRTX2I7V : PreconnectedSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factNJHBFIV6BQT5 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem factPSYBIFCRYUXC : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem factYKIZMQEO6HX5 : ¬(Subsingleton ℝ) :=
  have _h966 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicBTI3WTX5LYSO _ _ factPSYBIFCRYUXC (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem factYQUULD2MIZOO : ¬(DiscreteTopology ℝ) :=
  propLogicYBXLQPAK6EFF _ _ _ factGL3NJRTX2I7V factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem factSBT5IVPZAXPT : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h969 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicAHLBXSEGHYIE _ _ factYQUULD2MIZOO («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem factINPUGR5WLIDN : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact2GSBKQP3J5KR : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem factA3K5OSW2RWBN : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem factSZK62QEXEFSH : TopologyByExample.LocalModels.Charts ℝ ℝ := TopologyByExample.LocalModels.line
theorem factFH3OWNN27C3T : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic27A7SAUGIGCQ _ _ factSZK62QEXEFSH (fun h1 ↦ «conditional_rule.locally-one-euclidean-implies-not-has-isolated-point» (X := (ℝ)) (h1 := h1))
theorem factOMSDP3LJ5EOJ : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ factFH3OWNN27C3T («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem factVHAUSWYPUWPE : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem factMJN5IHBHX6WV : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factBXMMXHS7ZHAG : FirstCountableTopology ℝ := by
  first
  | infer_instance
  |
    have h978 : (TopologyByExample.PathPreconnectedSpace ℝ) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (FirstCountableTopology ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1 h2
      let : TopologyByExample.PathPreconnectedSpace ℝ := h1
      first
      | exact («conditional_rule.path-connected-linearly-orderable-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology ℝ)
      | exact («conditional_rule.path-connected-linearly-orderable-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology ℝ)
    have h977 : FirstCountableTopology ℝ := propLogicZ5QG5UVBVFQI (FirstCountableTopology ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (TopologyByExample.PathPreconnectedSpace ℝ) factNJHBFIV6BQT5 factMJN5IHBHX6WV h978
    exact h977
theorem factR2WCL74NM3XT : LocallyCompactSpace ℝ :=
  propLogicVXPYTCAQVOBL _ _ _ factVHAUSWYPUWPE factBXMMXHS7ZHAG (fun _ _ ↦ «conditional_rule.cw-complex-first-countable-implies-locally-compact» (X := (ℝ)))
theorem factKNL3O56T6ZYZ : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factR2WCL74NM3XT factR2WCL74NM3XT (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem factHIY47BYKDU7T : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact7DCE5OJAYXNO : LocallyConnectedSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factHIY47BYKDU7T (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem factIAOXE2KYRFPE : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ fact7DCE5OJAYXNO fact7DCE5OJAYXNO (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem factMAYJYFKKJRNL : ¬(TopologyByExample.LocallyOrderableSpace (ℝ × ℝ)) := TopologyByExample.LocalOrder.plane
theorem factUYZNWAUJWACQ : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem factB4JGZY4LXYNG : CompletelyRegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factUYZNWAUJWACQ (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem factD4LMTRH63KUP : RegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factB4JGZY4LXYNG (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact2JX3W3UGST6O : RegularSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factD4LMTRH63KUP factD4LMTRH63KUP (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
theorem factLYEEXVTCGFNW : SecondCountableTopology ℝ :=
  propLogic2ONNXVYZFURY _ _ fact3HSLZOPX4KLE (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem factCISL6P62IORS : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic2ONNXVYZFURY _ _ factLYEEXVTCGFNW (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem factHHKZJTCKOVFN : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factCISL6P62IORS factCISL6P62IORS (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (ℝ)))
theorem factI5I3EWWJY6K4 : NormalSpace (ℝ × ℝ) :=
  propLogicNA4FZDH3CX7X _ _ _ fact2JX3W3UGST6O factHHKZJTCKOVFN (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × ℝ)))
theorem factMT4LNVY7BDJQ : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem factFVBTIVYZD7ZM : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogicUJMSL3HGKMLX _ _ factMT4LNVY7BDJQ factMT4LNVY7BDJQ («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact6YMX73T23BJ4 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem factNUO6Y3XDNYS6 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h1002 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1003 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogic2A4QOZ2YRGUV _ _ fact6YMX73T23BJ4 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact35ERTFUR3A7U : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogicSBP4YBKOUWC6 _ _ _ fact3HSLZOPX4KLE fact6YMX73T23BJ4 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem factHHROS524WRDR : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h1008 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1009 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogic2A4QOZ2YRGUV _ _ fact35ERTFUR3A7U («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem factTM3LCZSLVVYA : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact42CRUXESDCYZ : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogicZZGHTQPGM6GV _ _ _ factTM3LCZSLVVYA factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem factKLJK774SJHLQ : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h1014 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1015 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ fact42CRUXESDCYZ («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
theorem factKJFJWXQXGZPF : SecondCountableTopology (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factLYEEXVTCGFNW factLYEEXVTCGFNW (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem factYCIQSXHZHR55 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factLYEEXVTCGFNW (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem factJTETSN2MZ76T : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factYCIQSXHZHR55 factYCIQSXHZHR55 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem factCJYXYWCWLWRZ : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem factEFEUQ6U46UPG : SigmaCompactSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factCJYXYWCWLWRZ (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem factSKR3U6H5BBK7 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ factEFEUQ6U46UPG factEFEUQ6U46UPG (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem factNL6WZINCSBOQ : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogicBTI3WTX5LYSO _ _ fact6YMX73T23BJ4 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact4AYG33INMIC2 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h1030 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1031 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ factNL6WZINCSBOQ («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem factDQMQPY6ZDENH : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogicCEAWPNL42FWE _ _ _ factNJHBFIV6BQT5 factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem factS5H3A2KC76TZ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h1036 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1037 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ factDQMQPY6ZDENH («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact5NAPMU2TGSHO : ¬(TotallySeparatedSpace ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factNL6WZINCSBOQ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem factIVS2CLLDFUUU : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h1042 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1043 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ fact5NAPMU2TGSHO («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem factMEM5VEPIEKIF : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogicIRMZMUXRMMDI _ _ _ factI5I3EWWJY6K4 fact2GSBKQP3J5KR (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem factOBB7RUMJQ4XD : ¬(IndiscreteTopology ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factORBRTPO755C3 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem factPSEDOHEBRWAM : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic35ABAMOZBBM3 _ _ _ factGL3NJRTX2I7V factOBB7RUMJQ4XD (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact5R7S7KECZ3LL : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h1052 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1053 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ factPSEDOHEBRWAM («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem factIH2OYEQ7YH26 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem factUVFN3BCB5PKN : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem factEBJRBNUQN3BB : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic2ONNXVYZFURY _ _ factIH2OYEQ7YH26 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem factYBRF6IE54DFL : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogicNA4FZDH3CX7X _ _ _ factUVFN3BCB5PKN factEBJRBNUQN3BB (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem factSJG4UJBHQ2KT : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDenseHomogeneous
theorem factDUASD6BEM7PB : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem factRXMC6EX56D6H : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic4SX2UIMPHRR6 _ _ factSJG4UJBHQ2KT (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PolCompactum)) (h1 := h1))
theorem fact3L7VOJ6RVG6T : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogicB6XQEAJICZUX _ _ _ factUVFN3BCB5PKN factRXMC6EX56D6H (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact6GYNJW4YRIJG : RegularSpace TopologyByExample.PolCompactum :=
  propLogic2ONNXVYZFURY _ _ factUVFN3BCB5PKN (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem factF3KHRFMHUKSZ : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogicDRNRPNYXGKFJ _ _ _ _ fact3L7VOJ6RVG6T fact6GYNJW4YRIJG factDUASD6BEM7PB (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem factON2BFSPBVTW4 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogicHSOW4744KAQM _ _ factF3KHRFMHUKSZ (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact5FT6GXFQN4VJ : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum) :=
  propLogicBTI3WTX5LYSO _ _ factDUASD6BEM7PB (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact27D7NZUX6UPF : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic2ONNXVYZFURY _ _ factIH2OYEQ7YH26 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem factQLLD4DT4HZDF : T2Space TopologyByExample.PolCompactum :=
  propLogic2ONNXVYZFURY _ _ factUVFN3BCB5PKN (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem factP2LSZ2QSWLFN : T1Space TopologyByExample.PolCompactum :=
  propLogicOVQ5B3QYRHE2 _ _ factQLLD4DT4HZDF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem factRLQS6PYD5Z4V : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogicADI6QUMU4O5H _ _ _ _ _ fact27D7NZUX6UPF fact6GYNJW4YRIJG factP2LSZ2QSWLFN factON2BFSPBVTW4 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact4PN5RI3NJKO3 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem factR6X52LRHDNYG : LocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogicNA4FZDH3CX7X _ _ _ fact6GYNJW4YRIJG factEBJRBNUQN3BB (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem factQZRDTDLL4V54 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolCompactum) :=
  propLogic5WFBFOOQH3TN _ _ fact4PN5RI3NJKO3 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem factZJBUYAWTVIBK : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_totallyPathDisconnected
theorem factRPQ7FWOVLF42 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PolCompactum) :=
  propLogicHSOW4744KAQM _ _ factZJBUYAWTVIBK (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.PolCompactum)))
theorem factRESIXR65P2D2 : ¬(TotallyDisconnectedSpace TopologyByExample.PolCompactum) :=
  propLogicHSOW4744KAQM _ _ factZJBUYAWTVIBK (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.PolCompactum)))
theorem factVV5O7OU7YGPM : ¬(TotallySeparatedSpace TopologyByExample.PolCompactum) :=
  propLogicBTI3WTX5LYSO _ _ factRESIXR65P2D2 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PolCompactum)))
theorem factGLC65P4EQPDW : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
theorem factJDPTCZM55HJP : ¬(ZeroDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogicBTI3WTX5LYSO _ _ factDUASD6BEM7PB (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem factIMR7GZXSBMUH : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem factMFKVFIH7UFNO : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factBBYOC3E5WOK3 factIMR7GZXSBMUH (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition2V3MAKSIJR6X : Nonempty (ℕ → ℕ) := by
  have h1094 : Nonempty (ℕ → ℕ) := inferInstance
  exact h1094
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionQCNIAT7XBREJ : Nonempty TopologyByExample.RSWSpace := by
  have h1096 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h1096
theorem factW7C3RM2TDCW3 : ¬(Countable ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h1095 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1097 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogic6LDRQV7FJAA5 _ _ _ factVCVFE2XGV4WY («conditional_rule.product-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem factQJRYOIWHB32W : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic2ONNXVYZFURY _ _ factIMR7GZXSBMUH (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem factKKQ7LAOY4JZI : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem factFJEZG4KTESZG : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogicB6XQEAJICZUX _ _ _ factQJRYOIWHB32W factKKQ7LAOY4JZI (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem factOMWJEO65ULLF : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic2ONNXVYZFURY _ _ factQJRYOIWHB32W (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem factWLPVZUAUU4KX : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factOMWJEO65ULLF (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem factXXBER7L7FV5J : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem factM6J66YFFA5PK : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogicAWLGMXG4S3EI _ _ _ _ factFJEZG4KTESZG factWLPVZUAUU4KX factXXBER7L7FV5J (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem factT35YDVT6DAYQ : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h1110 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1111 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicYVBQRYXDBRBZ _ _ _ factM6J66YFFA5PK («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact26ZID53O5M3Y : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic2ONNXVYZFURY _ _ factQJRYOIWHB32W (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
theorem factDVT4JGD4JG4I : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem factIOC6VIXPFNCV : T2Space TopologyByExample.RSWSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factDVT4JGD4JG4I (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem factOBII7EU4Y24F : NormalSpace TopologyByExample.RSWSpace :=
  propLogicNA4FZDH3CX7X _ _ _ fact26ZID53O5M3Y factIOC6VIXPFNCV (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
theorem factNZKI5HY4CGPF : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogicNXLAYIACK4BU _ _ _ factOBII7EU4Y24F factXXBER7L7FV5J (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact2FIUR2SU7JSB : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogicHSOW4744KAQM _ _ factNZKI5HY4CGPF (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem factXROLPU7H4HDF : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h1124 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1125 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicYVBQRYXDBRBZ _ _ _ fact2FIUR2SU7JSB («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem factGNC7LJQMW4C4 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h1128 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1129 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicYVBQRYXDBRBZ _ _ _ factNZKI5HY4CGPF («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem factC4AZTVB7FEHL : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factDVT4JGD4JG4I (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem factOYROVNSW64S3 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factC4AZTVB7FEHL (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem factFPSBCYDY7RZ6 : TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factEMKLXKW74JXR factOYROVNSW64S3 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem factI7U4NZPEQEN5 : SecondCountableTopology ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factKH3PD26I725J factFJEZG4KTESZG (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact5NZH7HUP3I42 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factS3AVZIU5ZFIB factKKQ7LAOY4JZI (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem factMQECID3XIVV4 : TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factV7XBV4C2KWCK factC4AZTVB7FEHL (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem factHXPMKIAFROSB : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic2ONNXVYZFURY _ _ factC4AZTVB7FEHL (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem factEST6EHRLGUBC : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factNP27VFGVYMOH factHXPMKIAFROSB (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem factRUU4LHL5HNEW : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h1148 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1149 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicYVBQRYXDBRBZ _ _ _ factXXBER7L7FV5J («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact3G5X7SHKJ2SD : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1152 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1153 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicEORSNBC7IGRK _ _ _ factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factDHIEE6Z24UTN : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factF3TXXHE7LFMZ factAYT723KE6FN7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factI2OKNEOPM4JS : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have _h1158 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicO42LYDPA36XR _ _ _ factRSWT63ZE73VV factKSLWHEGVZ7VW («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factKWLNQWTXZMUU : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factZDS34OKY6BV2 factVHFYU5U3RL45 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factTRZOVMLUAPIR : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicSPIDRE3GIRWV _ _ _ _ _ factD66FVHDWD7OV factAXLUVNBQBBT5 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factDWESPWWKZHSU : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factGEQMZFXENIYF factBDRKDOJASCVW (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact2DBZUBWZTTWJ : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ factTRZOVMLUAPIR factDWESPWWKZHSU (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
theorem fact62JSLGRCZCB7 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factBT7MKTLRPNFQ factQKYQHGSQS6WJ (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factK6G255DY5OYT : T1Space ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact5GLI347YJ3VN factJLP57V5TYRIU (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factXMNFJXYFVZZM : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ)) :=
  propLogic2LR5MIIPGYPF _ _ _ _ factDWESPWWKZHSU fact62JSLGRCZCB7 factK6G255DY5OYT (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))))
theorem factOLUPXXK5LMIY : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ fact2DBZUBWZTTWJ (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem factEQOJJX7AEJCB : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ)) :=
  have _h1177 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1178 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicJOZRWJ2RXML3 _ _ _ _ _ _ _ _ _ _ _ _ _ factOILS73XWGSG5 factHOXYCXMPGV2K factUVHLNSEAZAAW («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factX7RQICGJANWX : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact3U4CR55TYHCD («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factOJFNUMPB23DV : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1183 : (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) → (SecondCountableTopology ((ℕ → Bool) × (ℕ))) → (T1Space ((ℕ → Bool) × (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) × (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) × (ℕ)) := h2
      let : T1Space ((ℕ → Bool) × (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder)
    have h1182 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) × (ℕ))) (T1Space ((ℕ → Bool) × (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) factDWESPWWKZHSU fact62JSLGRCZCB7 factK6G255DY5OYT h1183
    exact h1182
theorem factE3LP2B6PM57H : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factTTOL2UZI6OBG factD6VHW4RVWGLK (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factNBY4KUKO3JP4 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1187 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1188 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6LDRQV7FJAA5 _ _ _ factZ66TQWN3CUB6 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factCXCBKLNCSJU5 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factK6ZP6FDQYJS2 factDA5EWWZ2Q4L7 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factRLTR7JEXYFPC : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factH2QKYGLQH4PR factSEID3ZHK6EUD (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factDOMPOONA24JR : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic7TZYYRTXJ2KD _ _ _ _ fact62JSLGRCZCB7 factI2OKNEOPM4JS factKWLNQWTXZMUU (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionOGHLBUZQ2OKC : Nonempty TopologyByExample.CompleteErdosInfinity := by
  have h1197 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  exact h1197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionWP6E54LQFLPO : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := by
  have h1200 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  let : Nonempty (ℕ → ℕ) := h1200
  have h1201 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  let : Nonempty TopologyByExample.RSWSpace := h1201
  have h1199 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  exact h1199
theorem factAAXOKE3GGIHM : ¬(CompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1198 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h1202 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogic6LDRQV7FJAA5 _ _ _ factYHD3EEAJGTAH («conditional_rule.product-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factHAUJ7GCNMU5Q : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogicZ5QG5UVBVFQI _ _ _ factYGLOMGWWZNAP factMFKVFIH7UFNO (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factLRLFGTJ7NSVU : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1207 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h1208 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogicY3T5RINM6D7D _ _ _ _ _ _ _ _ _ _ _ _ factCBK2L5ZTFLMD factNRP4OC3XQU7A factN7K4TBHCYFCB factMQECID3XIVV4 fact5NZH7HUP3I42 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factI4C2XO7I2YG3 : ¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1211 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h1212 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogicYVBQRYXDBRBZ _ _ _ factT35YDVT6DAYQ («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact2WVLIMP3LBLO : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1215 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h1216 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogicYVBQRYXDBRBZ _ _ _ factXROLPU7H4HDF («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factV4WLIT4Y7SST : ¬(DiscreteTopology ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1219 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogicFMFBO3QBI4TO _ _ fact3ZNBW4AQ7GRZ («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factIYVGGTTHT34O : ¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1222 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h1223 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogicAQEP42RROULG _ _ _ factJSFD5OK2IPQO («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factC2RMEA63NLCB : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1226 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h1227 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogicYVBQRYXDBRBZ _ _ _ factGNC7LJQMW4C4 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factEDDTSW3ZLKEU : ¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  propLogicX347ZR7NHDXU _ _ _ factOHDXB27XANVC factW7C3RM2TDCW3 («conditional_rule.product-not-has-countable-dispersion-set-right» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factOJQPSDCIGBVK : ¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factDK7PQ3JE7TAX («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factE7QHGLQ6EYLI : ¬(LocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1234 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h1235 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogicAQEP42RROULG _ _ _ factZXZ4M6MKOT5B («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factI6OTUWEBZ3RD : ¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1238 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h1239 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogic6LDRQV7FJAA5 _ _ _ factH56YNGBZW4SX («conditional_rule.product-locally-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factZNGKZPI3BCHQ : TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic6MSAPPXFRMD7 _ _ _ factWLLP7L6CZMAL («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factALSBLRHXJBDS : TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogicZ5QG5UVBVFQI _ _ _ factOGXKZLBEGCID factFPSBCYDY7RZ6 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factTME6XXAKF3WC : ¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1246 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h1247 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogicAQEP42RROULG _ _ _ factRWUKDKPIDJHH («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factRAFOLB6VH4WH : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1250 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h1251 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogic6LDRQV7FJAA5 _ _ _ factTZBHT6SAUFWG («conditional_rule.product-scattered» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factK4TWEV5PQQ5Q : SecondCountableTopology ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogicZ5QG5UVBVFQI _ _ _ factNRP4OC3XQU7A factI7U4NZPEQEN5 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact2D4FSQLXO667 : TopologicalSpace.SeparableSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogicZ5QG5UVBVFQI _ _ _ factMFEDOZNEP6IZ fact5NZH7HUP3I42 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factGPTJ53GEFDM7 : ¬(SigmaCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1258 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h1259 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogic6LDRQV7FJAA5 _ _ _ factIDNRMFDNLWA6 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factOOSHSOGAQGEG : ¬(TotallyDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1262 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h1263 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogic6LDRQV7FJAA5 _ _ _ factOHDXB27XANVC («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factFSY2CLDEER5N : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogicZ5QG5UVBVFQI _ _ _ factJCZ35ZFMFRNB factEST6EHRLGUBC (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact3A4H3KY5W7ZM : ¬(TotallySeparatedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1268 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h1269 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogic6LDRQV7FJAA5 _ _ _ factT6QO53D2KP47 («conditional_rule.product-totally-separated» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact27OHZLBMM5D6 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1272 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h1273 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogicYVBQRYXDBRBZ _ _ _ factRUU4LHL5HNEW («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factKCWPL3PBPG5M : ¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) :=
  have _h1276 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h1277 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogic6LDRQV7FJAA5 _ _ _ factU27K4OQZXCLS («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem factQ2NCC6EMBIZI : TopologyByExample.LocalModels.Manifold true ℝ := TopologyByExample.ForbiddenTriples.real_manifold
theorem factSJEYPGKNOHFR : ¬(TopologyByExample.BiconnectedSpace ℝ) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factQ2NCC6EMBIZI factORBRTPO755C3 (fun _ h2 ↦ «conditional_rule.biconnected-topological-manifold-with-boundary-implies-compact» (X := (ℝ)) (h2 := h2))
theorem factMZ2LXXFHRAEG : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factUYZNWAUJWACQ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factTB5I4RNN73P3 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h1284 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h1283 : CompletelyNormalSpace ℝ := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) factMJN5IHBHX6WV h1284
    exact h1283
theorem factQAHQQ64WXGSH : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
theorem factOL5GHQGFV5EW : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ fact3HSLZOPX4KLE (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem factSER6WPROXDCR : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factOL5GHQGFV5EW (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem factELSCXGGM4ND5 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic2ONNXVYZFURY _ _ fact3HSLZOPX4KLE (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem factRIEBPXCT4ANL : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factSJEYPGKNOHFR (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℝ)))
theorem fact2DAQQPSB2EQA : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factMZ2LXXFHRAEG (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem factL2R2SRW6CPR6 : T2Space ℝ :=
  propLogic2ONNXVYZFURY _ _ factVHAUSWYPUWPE (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem factX7E4JT5B7UY7 : T1Space ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factL2R2SRW6CPR6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem factJ25XQY3ORFHA : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factLYEEXVTCGFNW factTB5I4RNN73P3 factEHKAO3LN3XCQ (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem factI32JD5S6NSWH : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_admitsTopologicalGroupStructure
theorem factHHKDU5WUMUAB : TopologyByExample.BihomogeneousSpace (ℕ → ℝ) :=
  propLogic2ONNXVYZFURY _ _ factI32JD5S6NSWH (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℝ)))
theorem factQYY5MQUMXHDH : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic65OWCPMFE6TS _ _ factORBRTPO755C3 («conditional_rule.countable-power-compact» (X := (ℝ)))
theorem factDGWNV475I6W2 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
theorem fact3J3KNAJMNSYU : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ factEBUKQLY4W6LC («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
theorem factEDKHJA43SFQQ : PreconnectedSpace (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ factGL3NJRTX2I7V («conditional_rule.countable-power-connected» (X := (ℝ)))
theorem factN37GVEURTHEC : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
theorem factHJOR7KBBGYRF : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogicWCWUF5FBZ7WC _ _ _ _ _ factL2R2SRW6CPR6 factDQMQPY6ZDENH («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem fact2KWUSGUXN3ZB : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogicWSOL3WWAK5UO _ _ _ _ _ factL2R2SRW6CPR6 factDQMQPY6ZDENH («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem factD5XVU5EQR2K5 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogicHSOW4744KAQM _ _ fact2KWUSGUXN3ZB (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
theorem factGETCK3A3F3AO : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogicQVVFWS6YJUX6 _ _ factYKIZMQEO6HX5 («conditional_rule.countable-power-discrete» (X := (ℝ)))
theorem fact4QP3ZRXUPCXD : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
theorem fact6MOU4W3U26MM : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
theorem factSOL37IGTIBFZ : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
theorem factZX7D25WDHOXT : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic2LID34P6SCUI _ _ factSOL37IGTIBFZ (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
theorem factZV3LPOKLV3CB : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact2DAQQPSB2EQA (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
theorem factE2P7EWTN2AXP : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogicKMP7PUMGC7WI _ _ _ factORBRTPO755C3 («conditional_rule.countable-power-locally-compact» (X := (ℝ)))
theorem factYSDKNFYBCRD7 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic6RLDBZNO3LSF _ _ _ fact7DCE5OJAYXNO factGL3NJRTX2I7V («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
theorem factRGZTB2F5SQNZ : ¬(TopologyByExample.LocallyOrderableSpace (ℕ → ℝ)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factYSDKNFYBCRD7 factE2P7EWTN2AXP (fun _ _ ↦ «conditional_rule.locally-orderable-locally-connected-implies-locally-compact» (X := (ℕ → ℝ)))
theorem factUQT4WQHMHBF4 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogicFMFBO3QBI4TO _ _ fact6YMX73T23BJ4 («conditional_rule.countable-power-punctiform-reflection» (X := (ℝ)))
theorem factTQM6XSQ22FTV : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factDGWNV475I6W2 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
theorem fact4IGG6PHLSY5T : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogicQVVFWS6YJUX6 _ _ factYKIZMQEO6HX5 («conditional_rule.countable-power-scattered» (X := (ℝ)))
theorem factGUYY32KZSILW : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ factYCIQSXHZHR55 («conditional_rule.countable-power-separable» (X := (ℝ)))
theorem factJRHNZX4R3UDF : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic5ZRIUPBRTMDM _ _ factORBRTPO755C3 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
theorem factRDKRZTJ2HY2Q : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic65OWCPMFE6TS _ _ factNL6WZINCSBOQ («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
theorem fact657U7IQ2QLBM : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic65OWCPMFE6TS _ _ factDQMQPY6ZDENH («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
theorem factDEIWCVNVSXVX : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic65OWCPMFE6TS _ _ fact5NAPMU2TGSHO («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
theorem factFZD5FG33RSJP : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
theorem factEE4CLGCIJQKI : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic65OWCPMFE6TS _ _ factPSEDOHEBRWAM («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
theorem factTXJJR5DHJM6Q : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.completelyMetrizable
theorem factROQSCJVUTA3I : TopologicalSpace.MetrizableSpace TopologyByExample.PolishLineGap.Space :=
  propLogic2ONNXVYZFURY _ _ factTXJJR5DHJM6Q (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factA3EROQPUBSA2 : RegularSpace TopologyByExample.PolishLineGap.Space :=
  propLogic2ONNXVYZFURY _ _ factROQSCJVUTA3I (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factVNCAHRHHM5SJ : ¬(LocallyCompactSpace TopologyByExample.PolishLineGap.Space) := TopologyByExample.PolishLineGap.not_locallyCompact
theorem factH6PBRBSTH6HS : ¬(WeaklyLocallyCompactSpace TopologyByExample.PolishLineGap.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ factA3EROQPUBSA2 factVNCAHRHHM5SJ (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factHNQ6NA5JVVIV : ¬(CompactSpace TopologyByExample.PolishLineGap.Space) :=
  propLogicHSOW4744KAQM _ _ factH6PBRBSTH6HS (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factJUFWAKSWUEUX : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.embeddableInRealLine
theorem factS4YLZPQBBQMN : TopologyByExample.CountableDimensionalSpace TopologyByExample.PolishLineGap.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factJUFWAKSWUEUX (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factVOUADKOVWGHI : TopologyByExample.DimAtMostOneSpace TopologyByExample.PolishLineGap.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factJUFWAKSWUEUX (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factI4VU4PAKGLRQ : ¬(LocallyConnectedSpace TopologyByExample.PolishLineGap.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factJUFWAKSWUEUX factVNCAHRHHM5SJ (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factAL3MN2U5COSN : ¬(DiscreteTopology TopologyByExample.PolishLineGap.Space) :=
  propLogicHSOW4744KAQM _ _ factI4VU4PAKGLRQ (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factKQFMCQGZHR7K : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolishLineGap.Space :=
  propLogic2ONNXVYZFURY _ _ factVOUADKOVWGHI (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factJW5NDMFPZHIK : TopologyByExample.HasCountableDispersionSet TopologyByExample.PolishLineGap.Space :=
  propLogic2ONNXVYZFURY _ _ factJUFWAKSWUEUX (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factP5FTKM7LQ4SR : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PolishLineGap.Space) := TopologyByExample.PolishLineGap.not_hasIsolatedPoint
theorem factZ3QJPBEYCP2J : SigmaCompactSpace TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.sigmaCompact
theorem factOGQ67YEKWHLU : LindelofSpace TopologyByExample.PolishLineGap.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factZ3QJPBEYCP2J (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factGQXSFB2FBDI3 : ParacompactSpace TopologyByExample.PolishLineGap.Space :=
  propLogic2ONNXVYZFURY _ _ factROQSCJVUTA3I (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factACS4Y4VZI2NR : T2Space TopologyByExample.PolishLineGap.Space :=
  propLogic2ONNXVYZFURY _ _ factROQSCJVUTA3I (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factLQPQFB6T5DM5 : NormalSpace TopologyByExample.PolishLineGap.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factGQXSFB2FBDI3 factACS4Y4VZI2NR (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factMEXDZTHWFH25 : ¬(TotallyDisconnectedSpace TopologyByExample.PolishLineGap.Space) := TopologyByExample.PolishLineGap.not_totallyDisconnected
theorem factGPDM7EXH4IYO : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factJUFWAKSWUEUX factMEXDZTHWFH25 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factG4I3D4TPIC4F : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PolishLineGap.Space) :=
  propLogicHSOW4744KAQM _ _ factGPDM7EXH4IYO (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factSFT2JNXVBAWQ : ¬(TopologyByExample.RigidSpace TopologyByExample.PolishLineGap.Space) :=
  propLogicSBP4YBKOUWC6 _ _ _ factJUFWAKSWUEUX factG4I3D4TPIC4F (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (TopologyByExample.PolishLineGap.Space)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTCMDR3GVDOCP : Nonempty TopologyByExample.PolishLineGap.Space := by
  have h1381 : Nonempty TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.nonempty
  exact h1381
theorem factPIRZJTRZXRB6 : ¬(Subsingleton TopologyByExample.PolishLineGap.Space) :=
  have _h1382 : Nonempty TopologyByExample.PolishLineGap.Space := conditionTCMDR3GVDOCP
  propLogicBTI3WTX5LYSO _ _ factP5FTKM7LQ4SR (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factMEJPFJPMJ2OG : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PolishLineGap.Space) :=
  propLogicYFONIEFLNX4A _ _ _ factP5FTKM7LQ4SR factPIRZJTRZXRB6 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.PolishLineGap.Space)) (h2 := h2))
theorem fact3F4H5ZNWUJQL : SecondCountableTopology TopologyByExample.PolishLineGap.Space :=
  propLogic2ONNXVYZFURY _ _ factJUFWAKSWUEUX (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factMTAIDHU6JRFV : TopologicalSpace.SeparableSpace TopologyByExample.PolishLineGap.Space :=
  propLogic2ONNXVYZFURY _ _ fact3F4H5ZNWUJQL (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PolishLineGap.Space)))
theorem fact2LEAAROZZY5H : T1Space TopologyByExample.PolishLineGap.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factACS4Y4VZI2NR (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factGKNMWR6AHPAD : ¬(TotallySeparatedSpace TopologyByExample.PolishLineGap.Space) :=
  propLogicBTI3WTX5LYSO _ _ factMEXDZTHWFH25 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factMELIHF7F6WWK : ¬(TopologyByExample.UltraparacompactSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factTXJJR5DHJM6Q factMEXDZTHWFH25 (fun _ _ ↦ «conditional_rule.completely-metrizable-ultraparacompact-implies-totally-disconnected» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factSSECWSBONLEA : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolishLineGap.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factLQPQFB6T5DM5 factKQFMCQGZHR7K (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factAW7QQOHTJIQG : ¬(ZeroDimensionalSpace TopologyByExample.PolishLineGap.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factOGQ67YEKWHLU factMELIHF7F6WWK (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := (TopologyByExample.PolishLineGap.Space)))
theorem factJM52IIQFXWEG : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem factDV54MVCRK2QE : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogicHSOW4744KAQM _ _ factJM52IIQFXWEG (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem factPGLCGSRQYCOH : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem factYXALFMNCNAGS : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic2ONNXVYZFURY _ _ factPGLCGSRQYCOH (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem factXX7CEXXCBPNK : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic2ONNXVYZFURY _ _ factYXALFMNCNAGS (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem factBJAITKO6TWYC : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogicOVQ5B3QYRHE2 _ _ factXX7CEXXCBPNK (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem factM5VMMXL7MMAE : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem factYYUS5R4W7LF3 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic2ONNXVYZFURY _ _ factM5VMMXL7MMAE (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem factZCGSKWEGSZHV : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogicOVQ5B3QYRHE2 _ _ factYYUS5R4W7LF3 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem factE4OOPVUDXAUW : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact6QZCIW6IW26G : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogicB6XQEAJICZUX _ _ _ factYXALFMNCNAGS factE4OOPVUDXAUW (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem factJBC4LEDDAR6J : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem factXWM4BUK3ZI7A : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogicAWLGMXG4S3EI _ _ _ _ fact6QZCIW6IW26G factBJAITKO6TWYC factJBC4LEDDAR6J (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem factVD4FUWJ6YT6U : ParacompactSpace TopologyByExample.RigidRealPower :=
  propLogic2ONNXVYZFURY _ _ factYXALFMNCNAGS (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RigidRealPower)))
theorem fact6B5O2OM5OXR7 : T2Space TopologyByExample.RigidRealPower :=
  propLogic2ONNXVYZFURY _ _ factYXALFMNCNAGS (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidRealPower)))
theorem fact64ERBXJAJF6O : NormalSpace TopologyByExample.RigidRealPower :=
  propLogicNA4FZDH3CX7X _ _ _ factVD4FUWJ6YT6U fact6B5O2OM5OXR7 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact5X32ZFH5WYPG : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogicNXLAYIACK4BU _ _ _ fact64ERBXJAJF6O factJBC4LEDDAR6J (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem factRKSCUJ3OCL6O : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogicHSOW4744KAQM _ _ fact5X32ZFH5WYPG (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem factYEV5Q5F4WQII : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
theorem factMZSPRTTZQJQL : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem factOVEFNQJPGESP : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogicQ2XM2R4GORBT _ _ _ _ factZCGSKWEGSZHV factYXALFMNCNAGS factJM52IIQFXWEG (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact2JC6ZII3BEOU : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem factOFFJMPK4Z3FG : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
theorem factBVXZQT7KSNAV : RegularSpace TopologyByExample.RigidRealPower :=
  propLogic2ONNXVYZFURY _ _ factYXALFMNCNAGS (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionN6JMIH2HO5XB : Nonempty TopologyByExample.RigidRealPower := by
  have h1430 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h1430
theorem factILX7OCY2X2AC : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h1431 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicBTI3WTX5LYSO _ _ factYEV5Q5F4WQII (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem factANPGXAWWUOK6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogicCEAWPNL42FWE _ _ _ factYYUS5R4W7LF3 factILX7OCY2X2AC (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem factEMFMCKBJEJV4 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogicHXGCY2TARWSJ _ _ _ factBVXZQT7KSNAV factOVEFNQJPGESP (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidRealPower)))
theorem factFXME6ISY7GRK : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_compactOpenHomeoGroup
theorem factBLQNIO7V25WD : ¬(CompactSpace TopologyByExample.RSWSpace) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factIOC6VIXPFNCV factFXME6ISY7GRK (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RSWSpace)))
theorem factFOTLYE3KENGR : TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factC4AZTVB7FEHL (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RSWSpace)))
theorem fact47UK34ZFU3HM : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace := TopologyByExample.rswSpace_hasIsolatedPoint
theorem factXGMUW422G3GD : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace ∧ TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace :=
  propLogicILAKSUV5ZV37 _ _ _ factKKQ7LAOY4JZI factIMR7GZXSBMUH (fun _ _ ↦ «conditional_rule.conditions-imply-polish» (X := (TopologyByExample.RSWSpace)))
theorem factEYIZXKY67LQS : ¬(TopologyByExample.UltranormalSpace TopologyByExample.RSWSpace) :=
  propLogicHSOW4744KAQM _ _ factXXBER7L7FV5J (fun _ ↦ «conditional_rule.ultranormal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem factURSOLJ46GCGQ : ¬(ZeroDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic35ABAMOZBBM3 _ _ _ factXGMUW422G3GD factEYIZXKY67LQS (fun h1 _ ↦ «conditional_rule.polish-zero-dimensional-implies-ultranormal» (X := (TopologyByExample.RSWSpace)) (h1 := h1))
theorem factH6ZTEKIB3IAF : ¬(WeaklyLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogicW6TVNTFGHH6I _ _ _ _ factIOC6VIXPFNCV factC4AZTVB7FEHL factURSOLJ46GCGQ (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem factP7SN3OIRVANH : ¬(LocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogicHSOW4744KAQM _ _ factH6ZTEKIB3IAF (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.RSWSpace)))
theorem factHBDBRXWWHHCG : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic5WFBFOOQH3TN _ _ fact47UK34ZFU3HM (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RSWSpace)))
theorem factMUPBXKDN7H6R : RegularSpace TopologyByExample.RSWSpace :=
  propLogic2ONNXVYZFURY _ _ factQJRYOIWHB32W (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RSWSpace)))
theorem factVVKQ4V77LHBC : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_rigid
theorem factCDKTORFZXB7I : T1Space TopologyByExample.RSWSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factIOC6VIXPFNCV (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem factJ3RD2MZJFX3K : ¬(SigmaCompactSpace TopologyByExample.RSWSpace) :=
  propLogicW22LHGFPTENF _ _ _ _ _ factMUPBXKDN7H6R factCDKTORFZXB7I factOYROVNSW64S3 factURSOLJ46GCGQ (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem factRUW3MRCTQLKU : ¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factG3U4FCAKHE2L : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogicWZFWVUAVDWQS _ _ _ factBBYOC3E5WOK3 factNBQMXDLUH76T («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factRCXZ3RCJDTWE : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogicRRXW56JFACCL _ _ _ _ _ _ _ _ _ _ factS3AVZIU5ZFIB fact4ZYBHEO5WNRB factGDJQ7ZHE2WSR factC5ZXWJW27FAS factDZFZIHQ4LPVN («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factTZ2JDVYCX477 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogicWZFWVUAVDWQS _ _ _ factIVZVLOMIR6MT factGPTAKFMAMJB3 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factQN26J42OO25E : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogicEORSNBC7IGRK _ _ _ factT5PGSBOO25PM («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factMNO4JVMNHDU3 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact6IDK4KZY3736 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogicEORSNBC7IGRK _ _ _ factLIIWFY3TOXAQ («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factFFF7VDRSPJ7H : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogicEORSNBC7IGRK _ _ _ factLSXSSQPDTHM3 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factZJKTM2TPBNLG : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogicEORSNBC7IGRK _ _ _ factEUD64BZTMS5R («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factBNRPG7PORH4Q : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogicSDYYPOFVIXUN _ _ _ factA4WH2RFKMWJX factRZ7IEOGQSINB («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factEPABC6SDYNYJ : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factRD2LWKZPXNMN : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factRTAIH6RGSK36 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogicEORSNBC7IGRK _ _ _ fact4LHF5CT2445M («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factXNI4BDASHQYA : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factW3QUMYYYDNL7 : SecondCountableTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogicWZFWVUAVDWQS _ _ _ factKH3PD26I725J factC4HFFYA3SET3 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factOBYQZQWQLL7Y : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogicWZFWVUAVDWQS _ _ _ factS3AVZIU5ZFIB fact4ZYBHEO5WNRB («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factMHOGF6QBT5UG : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factUJISQDBDASEY : ¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogicEORSNBC7IGRK _ _ _ factUVBDUXRH3ZXR («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact6TMFZRS4MP5M : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogicEORSNBC7IGRK _ _ _ factN346WXLYRYZG («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factFEZJD6TC3BH3 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogicEORSNBC7IGRK _ _ _ factBJVEXTMOLXU3 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factG5ULLGVUWPSR : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogicWZFWVUAVDWQS _ _ _ factODQBWEYKKRH5 factSUOTT6NUVB2T («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factC3UVFWPJX622 : ¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogicEORSNBC7IGRK _ _ _ factEIUP33AT2JFL («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem factSUKWDB4SKV4D : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact5GSDMTWT664V : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factF3TXXHE7LFMZ factAYT723KE6FN7 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factRWN65DZ5Z2L4 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic6HVVHUFGWDES _ _ _ fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factY4BPNAGF6XZL : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factTTOL2UZI6OBG factD6VHW4RVWGLK («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact465TE6HFX35A : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factE2AKYU7XNLNP : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factBT7MKTLRPNFQ factQKYQHGSQS6WJ («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factO6GCY7QBHPJC : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factK6ZP6FDQYJS2 factDA5EWWZ2Q4L7 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factG66A6Z3PRNCO : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factH2QKYGLQH4PR factSEID3ZHK6EUD («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factQBQ34FCQLSQ7 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factY4JKAKQJQ4AV factUVHLNSEAZAAW («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factNGHYOOBAE6GX : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ factQYY5MQUMXHDH («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factR7UMMJLK6WVJ : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factF3TXXHE7LFMZ fact3J3KNAJMNSYU («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factUSYM5KFUCCOZ : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ factVDT2UMRDJT5N factN37GVEURTHEC (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factZ4HK45D3KLD4 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ factHJOR7KBBGYRF («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factLFV6IMNELPE5 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ factD5XVU5EQR2K5 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factJI5UN3DFUC5F : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factDC5WOJUCT7EB : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ fact4QP3ZRXUPCXD («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factAS2GPJI5INPC : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ fact2KWUSGUXN3ZB («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact6VIANCCGUSEK : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ fact6MOU4W3U26MM («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factFP2CON7YBXSU : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ factE2P7EWTN2AXP («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factOSZW6TFN5KQZ : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact2Y2IIN3FE3V5 : ¬(TopologyByExample.LocallyOrderableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicJTINVRQPEKBV _ _ _ factRGZTB2F5SQNZ («conditional_rule.sum-locally-orderable-reflects» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factABDBJUIRQVO2 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ factUQT4WQHMHBF4 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factXCBXXDJGSWB4 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact5IX6QSUR74IT : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factK6ZP6FDQYJS2 factGUYY32KZSILW («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact2CFJD2WDSXDD : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ factJRHNZX4R3UDF («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factIWBE2D7T2XM3 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ factRDKRZTJ2HY2Q («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factBCC3UPOLE7PW : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ fact657U7IQ2QLBM («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factGMQG2OUUKXY5 : ¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ factDEIWCVNVSXVX («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factW4JNLPZ7UUO2 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ factFZD5FG33RSJP («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factU677LY3S3MPB : ¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ factEE4CLGCIJQKI («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem factLZ5UCB5GGX7U : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factZDGZINGKFVX6 factD66FVHDWD7OV («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factOYI6V5VQQND7 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factKXM4P5V2OUKI factF3TXXHE7LFMZ («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factJOS2YPWQDQNK : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogicNA4FZDH3CX7X _ _ _ factWA4Q7P5DOF7M factVDT2UMRDJT5N (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factGTQSZAQKKRBM : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factFSQKY2ONKWHO factZDS34OKY6BV2 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact4KCRV7KAWBAH : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact4GQDWPDDYQYM fact5VIXBCMLH6JQ («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact3WQFXRKTFK6X : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogicFV2LFWBCLOWO _ _ _ factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factDYG7ZVWLMZEB : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact34FNPVYI4EDS («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact3FDGMGSB2TZI : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact7LX3FDBDA6J2 fact5SAU2OFNOG4O («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factNMJ6GXLYSSPB : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factYNCBYVREKFPJ factOILS73XWGSG5 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factVJZAVCMEOAEP : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factZDGZINGKFVX6 factD66FVHDWD7OV factHX7DJF3KQS3K («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factKQU4LYRRJAWE : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factK6TBV6VPJPSI factTTOL2UZI6OBG («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factGFGXRC4MRNXK : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogicFV2LFWBCLOWO _ _ _ factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factBMZKZEBDYW3I : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factYXUGHMYWRI77 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factMCZ3DICGKBLH : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogicFV2LFWBCLOWO _ _ _ factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factD2SVPZYXOWFE : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factZMIH2WLE7WN7 factBT7MKTLRPNFQ («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factKZ7SWXWPODSH : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factTGINRJEPPBZW factK6ZP6FDQYJS2 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factABVI3O6SIS34 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factTEVRI4M5X6D6 factH2QKYGLQH4PR («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factMC3JQAH7YP73 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factOVXCWNN4WN4W fact5GLI347YJ3VN («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factS4OBOQEM2OVT : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSBM5QDAJRNIY («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factISVC4XO4VBWO : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factE5O74DQ6ZXEW («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factTCLXWEIQA5DP : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact53BZCRRL74LC («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factQMSLZ4RO6LPQ : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factWDQNWTA3PCSZ factHCNIYY7Z4PX2 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact7VW5BB4CLONU : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQXCBVKXH47MD («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem factDLIWOIMEYZOJ : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factXPFJ3HT7GN76 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factLN4MM4DWQVO4 factAYT723KE6FN7 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact7LYMPPBU43T3 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPN2FTHQXD7NN («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact3GBY52X4JPVK : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicJLNDTZPK3LVZ _ _ _ fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factTWZUSZ2CBNCQ : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factH7343SK6NUTW factD6VHW4RVWGLK («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factKAOLUCBXMVRF : ¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ factDT647Q4HHE2V («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact6EMHM6R5ADSH : TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factNKLMP4BJLK7Z factNHG6CL5TYFXT («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factAWDVYZ2Y7CAJ : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factMFLQE2HNUPBX factJY2G4VY62ZXB («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factKBEQPFTFIFYF : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factYVTRC3FWFYOI factQKYQHGSQS6WJ («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact2D6PAETS5VQN : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact233J6M3KDARZ factDA5EWWZ2Q4L7 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factAQ6LS4BNMSKJ : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factA3X2JY4JT74H factSEID3ZHK6EUD («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factOSRRHYEQXR2J : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factARFJEBTB6GZC factUVHLNSEAZAAW («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factVWOYLOAGXUM6 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factTLHBEMTC7YVR factYH63BDNP45YY («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factVRYZNRSDMI34 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factYXYGYFNYPN64 factZSJIJK5E2GUL («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factI66T5RWPJWRR : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factEODVB5EGJHER : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factY7G3ZQZYBC35 factBBYOC3E5WOK3 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factTG23NFSBMEKS : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factJ25ZO2W7KIEC factRHPS45AXKOVD (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factIFKJQF3PMBD3 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factAGW3VRVFLDV5 factIVZVLOMIR6MT («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factQPWQKW6BUF3E : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factXUMWXIA6HX3A («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact7LKEJ6ZS5KO7 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factQOVX2UQPG4E7 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factINPUGR5WLIDN («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factLRHDCPJS6NAU : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ fact2GSBKQP3J5KR factFQWOGDOBUFFM («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factGZ2TTQA2KYEZ : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factA3K5OSW2RWBN («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factKPW5AP4NSU47 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factMGJTY4F2PX2X : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factOV5WSHS4CLHJ : ¬(TopologyByExample.LocallyOrderableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicAQEP42RROULG _ _ _ factMAYJYFKKJRNL («conditional_rule.sum-locally-orderable-reflects» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factEUESS2AASQJX : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factNUO6Y3XDNYS6 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factH2PWUBXVKHZV : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factQSLQPGL32M4O : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factJTETSN2MZ76T factS3AVZIU5ZFIB («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factSWUW4DQ2GJXE : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factUNLCIYSJ6Y4Z : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact4AYG33INMIC2 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factQQ276JJBS532 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factS5H3A2KC76TZ («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factIUHVEDLEUPW3 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factIVS2CLLDFUUU («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factQOZM6K2NOLJ3 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factMEM5VEPIEKIF factODQBWEYKKRH5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact355GSKBK4PH4 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact5R7S7KECZ3LL («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem factLVJBCTU7ZSYT : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem factNUJAZKMKE3X3 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem factDNN4XBDOGLKJ : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem factUN2MJVDYFL6M : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact2ITWKRYHGREN : ¬(DiscreteTopology unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factUN2MJVDYFL6M (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem factW66JCCXZ4NXA : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factDNN4XBDOGLKJ fact2ITWKRYHGREN (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
theorem fact4WUNBJAIIFDP : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem factKUOPZWI4E7GA : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
theorem fact3J46DJHMDNEY : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factDRIPGJVWVZKG : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval := by
  first
  | infer_instance
  |
    have h1684 : (ContractibleSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologicalSpace.IsCompletelyMetrizableSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1 h2
      let : ContractibleSpace unitInterval := h1
      first
      | exact («conditional_rule.contractible-linearly-orderable-implies-completely-metrizable» (X := X) (h2 := h2) : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval)
      | exact («conditional_rule.contractible-linearly-orderable-implies-completely-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval)
    have h1683 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval := propLogicNA4FZDH3CX7X (TopologicalSpace.IsCompletelyMetrizableSpace unitInterval) (ContractibleSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) factKUOPZWI4E7GA fact3J46DJHMDNEY h1684
    exact h1683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factEIH4TVAHEGEJ : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h1686 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h1685 : CompletelyNormalSpace unitInterval := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact3J46DJHMDNEY h1686
    exact h1685
theorem factIVXFGWZB3ELY : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem factS4LGU2DRFLIA : PreconnectedSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factIVXFGWZB3ELY (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem factCXLT2KSOIZ5H : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem factNRKZDHSKALHY : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factCXLT2KSOIZ5H (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factWWJJQTT2PXRZ : TopologyByExample.CountablyParacompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h1692 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.CountablyParacompactSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-countably-paracompact» (X := X) (h1 := h1) : TopologyByExample.CountablyParacompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-countably-paracompact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.CountablyParacompactSpace unitInterval)
    have h1691 : TopologyByExample.CountablyParacompactSpace unitInterval := propLogicOVQ5B3QYRHE2 (TopologyByExample.CountablyParacompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact3J46DJHMDNEY h1692
    exact h1691
theorem fact6JIIX4VPO64F : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem factDQ6VXZR7LGYD : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem factA3VAMV4VKWC2 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factDQ6VXZR7LGYD (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact3KRTAGDIALHW : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic2ONNXVYZFURY _ _ factCXLT2KSOIZ5H (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem factD4TXN4YTBWLV : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factW66JCCXZ4NXA (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
theorem factTIC57WQPOWNC : TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ)) := TopologyByExample.LocalModels.interval
theorem factJWK5HB6SLX2M : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic27A7SAUGIGCQ _ _ factTIC57WQPOWNC (fun h1 ↦ «conditional_rule.locally-half-line-implies-not-has-isolated-point» (X := (unitInterval)) (h1 := h1))
theorem factEMRU5SGVZJPA : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact2EQETW5VIBJO : LocallyCompactSpace unitInterval :=
  propLogicIRMZMUXRMMDI _ _ _ fact6JIIX4VPO64F fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem factMXZWGAOPM7Z6 : LocallyConnectedSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ fact6JIIX4VPO64F (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem factJ5UVTUZT4RFM : LocallyPathConnectedSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factDNN4XBDOGLKJ (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem factPWAVRZOKONXE : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem factN3AZUNRILF2F : NormalSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factEIH4TVAHEGEJ (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
theorem factZIWMFJ6BCU2E : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ fact4WUNBJAIIFDP (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h1712 : Nonempty unitInterval := inferInstance
  exact h1712
theorem factN7EF5XARPYFI : ¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval) :=
  have _h1713 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic27A7SAUGIGCQ _ _ factZIWMFJ6BCU2E (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (unitInterval)))
theorem factA5JIJKCBSY3V : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogicCEAWPNL42FWE _ _ _ factS4LGU2DRFLIA factEMRU5SGVZJPA (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem factAFQNB75WNNXD : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factNUJAZKMKE3X3 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact525DNL55A5AQ : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem factGFZSDJJIK2FV : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factLVJBCTU7ZSYT (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem factLZJEORGIEESC : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogicHXGCY2TARWSJ _ _ _ factDNN4XBDOGLKJ fact2ITWKRYHGREN (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem factMKMWRJW6O4OG : SecondCountableTopology unitInterval :=
  propLogic2ONNXVYZFURY _ _ factCXLT2KSOIZ5H (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem factT7JRU7IEPCOS : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic4SX2UIMPHRR6 _ _ factUN2MJVDYFL6M (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem factC36UFTQHDI3D : SigmaCompactSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ fact4WUNBJAIIFDP (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem factSS6P6ERTSIAR : T2Space unitInterval :=
  propLogic2ONNXVYZFURY _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem factG5PJV4MCKXPT : T1Space unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factSS6P6ERTSIAR (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem factV37E7SMVNWYK : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ fact525DNL55A5AQ (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact7IVDMND56V3Z : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factJ5UVTUZT4RFM fact2ITWKRYHGREN (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem factE2CNKZ7YCZ4Q : ¬(TotallySeparatedSpace unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factV37E7SMVNWYK (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem factKQXR42J3PX3L : TopologyByExample.LocalHomotopy.WeakContractible (unitInterval) :=
  propLogic2ONNXVYZFURY _ _ factKUOPZWI4E7GA (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (unitInterval)))
theorem factQERQMLTT6EXC : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factMKMWRJW6O4OG factEIH4TVAHEGEJ factNRKZDHSKALHY (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
theorem fact62JPNCBVRHQM : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogicHXGCY2TARWSJ _ _ _ factKQXR42J3PX3L factEMRU5SGVZJPA (fun h1 _ ↦ «conditional_rule.weakly-contractible-zero-dimensional-implies-homogeneous» (X := (unitInterval)) (h1 := h1))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
