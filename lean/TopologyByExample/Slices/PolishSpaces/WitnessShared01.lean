/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Axioms.TowerNumber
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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.Torus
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
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
public import TopologyByExample.Theorems.CoverGames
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
public import TopologyByExample.Theorems.HasClosedPoint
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
public import TopologyByExample.Theorems.MiscMoreEmbedding
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TangentDiscArcs
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem factU7327HKGUHSV : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem factB4MCLA7ETKUI : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factU7327HKGUHSV (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factYCSOWUEIGPXK : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem factHE6LE45Y37F6 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factYCSOWUEIGPXK (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factPRBJ5X2NXRVM : BaireSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factB4MCLA7ETKUI factHE6LE45Y37F6 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factFVQ2UWFRQART : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
theorem factQ5NARYJ4MMAP : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factU7327HKGUHSV (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factDWUIPDWQWU43 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factYCSOWUEIGPXK factQ5NARYJ4MMAP (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factUV4KA7RV6MZG : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem factCW2LSKM4JQHR : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem factUS5MTRQIAMJP : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factFVQ2UWFRQART (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factEXRXTXKZK7VR : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicNDFIW4KYMVYV _ _ _ factCW2LSKM4JQHR factUS5MTRQIAMJP (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact2Q674VVHC6XT : ¬(ContractibleSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ factEXRXTXKZK7VR (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factAUU37Q44PXNP : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem factZUY77FSDSHP3 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factAUU37Q44PXNP (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factXMTYVT6CG4BP : LocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factHE6LE45Y37F6 factQ5NARYJ4MMAP (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factKKRTZSTH62TP : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem factBXU7VZ65J2CQ : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicF5OFIOSP2OK7 _ _ _ _ _ _ factDWUIPDWQWU43 factZUY77FSDSHP3 factUV4KA7RV6MZG factXMTYVT6CG4BP factKKRTZSTH62TP (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factQNTH2ULRXWBF : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factU7327HKGUHSV (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factEQH5WUTUZNOH : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factCW2LSKM4JQHR (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factXBL5ONLQSMEH : TopologyByExample.HasCountableDispersionSet TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
theorem factHOOOQU6SHXDD : TopologyByExample.DimAtMostOneSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factQNTH2ULRXWBF factHE6LE45Y37F6 factEQH5WUTUZNOH factXBL5ONLQSMEH (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factYFHLBKVWAXRK : TopologyByExample.FiniteDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factHOOOQU6SHXDD (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factJZN4CXPUAN5L : TopologyByExample.CountableDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factYFHLBKVWAXRK factAUU37Q44PXNP factHE6LE45Y37F6 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact622PVBA4SBBF : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ factKKRTZSTH62TP (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factTPWDQDKYGIOL : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem factBGL2FRWGATYC : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factFVQ2UWFRQART (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factIPLULKJNM5WK : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factUV4KA7RV6MZG factEQH5WUTUZNOH factUS5MTRQIAMJP (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factQM3XS4CFQSZK : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factYCSOWUEIGPXK (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factJIUE7I6OIGDZ : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factUV4KA7RV6MZG fact622PVBA4SBBF (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factSEMMC6QQEHLR : ¬(TopologyByExample.PunctiformSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factU7327HKGUHSV factJIUE7I6OIGDZ (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factLQ7CJ7KOA3HM : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicYAPAK6X6Y7RM _ _ _ _ _ _ _ _ factQM3XS4CFQSZK factHE6LE45Y37F6 factAUU37Q44PXNP factPRBJ5X2NXRVM factXBL5ONLQSMEH factSEMMC6QQEHLR factKKRTZSTH62TP (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-baire-cds-not-punctiform-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h7 := h7))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factMVCELT3VKN66 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h48 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h47 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) factUV4KA7RV6MZG factKKRTZSTH62TP h48
  exact h47
theorem factM6I4TZSKLUEU : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicRPXJ56LLA5CL _ _ _ _ factHE6LE45Y37F6 factUV4KA7RV6MZG factKKRTZSTH62TP (fun _ _ _ ↦ «conditional_rule.locally-orderable-regular-connected-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact5MH6ASM3EV33 : NormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicB6XQEAJICZUX _ _ _ factU7327HKGUHSV factQM3XS4CFQSZK (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionMCTCSG7SBOVM : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h54 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h54
theorem factJL2QIJHVGCFW : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) :=
  have _h55 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  propLogic27A7SAUGIGCQ _ _ factQ5NARYJ4MMAP (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factXTLI3Y5VMMOC : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factUV4KA7RV6MZG factLQ7CJ7KOA3HM (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factEUAVOGUMJNTK : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factEQH5WUTUZNOH factJIUE7I6OIGDZ (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factAWRYIDTPCTX7 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factJIUE7I6OIGDZ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact7B72PTGQDJF6 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicIRMZMUXRMMDI _ _ _ fact5MH6ASM3EV33 factYFHLBKVWAXRK (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factSFOY7CFT7Z7L : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicUUQU4HMOJRAE _ _ _ _ factAUU37Q44PXNP factEQH5WUTUZNOH factTPWDQDKYGIOL (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact4Z7JRZS7IMMT : ¬(Finite ℕ) :=
  have h70 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h70
  (by
    let X := ℕ
    let h_infinite := h70
    exact (Infinite.not_finite))
theorem fact5LENA632WBRE : ¬(Subsingleton ℕ) :=
  propLogicBTI3WTX5LYSO _ _ fact4Z7JRZS7IMMT (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem factZ3XXR5DHP7OX : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ)) :=
  propLogicQVVFWS6YJUX6 _ _ fact5LENA632WBRE («conditional_rule.countable-power-biconnected» (X := (ℕ)))
theorem factRSWT63ZE73VV : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem factVFGF4EY7LHEF : ¬(CompactSpace ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem factBA33FGCTH5EN : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogicNKU4AAMQSKQG _ _ factVFGF4EY7LHEF («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem factP674HZ4WDDYT : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
theorem factAYT723KE6FN7 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem factBBYOC3E5WOK3 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factAYT723KE6FN7 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem factXTPYIX4NOJ7A : ¬(PreconnectedSpace ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact5LENA632WBRE (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem factCSCEZPFMP6G3 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogicNKU4AAMQSKQG _ _ factXTPYIX4NOJ7A («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact6HBVRYYHNB2Q : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogicBTI3WTX5LYSO _ _ factXTPYIX4NOJ7A (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact4LFCQEDUHDVY : ¬(ContractibleSpace ℕ) :=
  propLogicHSOW4744KAQM _ _ fact6HBVRYYHNB2Q (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem factDUINIUEK3D2S : ¬(ContractibleSpace (ℕ → ℕ)) :=
  propLogicNKU4AAMQSKQG _ _ fact4LFCQEDUHDVY («conditional_rule.countable-power-contractible» (X := (ℕ)))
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
theorem factGSPCVKOYXBRA : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogicQVVFWS6YJUX6 _ _ fact5LENA632WBRE («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem factFQWOGDOBUFFM : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic2ONNXVYZFURY _ _ fact37ECF7CLB6QH (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
theorem fact5MDG3442QGXJ : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factBT6N3LDMDCVD factVFGF4EY7LHEF (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem factOSOOI27CLHLC : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogicOBGIRBWUFJA7 _ _ _ _ fact5MDG3442QGXJ («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem factJY2G4VY62ZXB : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem factBDIO5CAMVCXU : TopologyByExample.StronglyTwoHomogeneousSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
theorem factJQXWITHINZAS : TopologyByExample.VanDouwenDSpace (ℕ) :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-van-douwen-d-space» (X := (ℕ)))
theorem factJLP57V5TYRIU : T1Space ℕ :=
  propLogicB6XQEAJICZUX _ _ _ factBDIO5CAMVCXU factJQXWITHINZAS (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-van-douwen-d-space-implies-t1» (X := (ℕ)) (h2 := h2))
theorem factUVHLNSEAZAAW : TotallyDisconnectedSpace ℕ :=
  propLogicVXPYTCAQVOBL _ _ _ factJY2G4VY62ZXB factJLP57V5TYRIU (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (ℕ)))
theorem factV7XBV4C2KWCK : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factUVHLNSEAZAAW («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem factRX3P67KREOVR : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factV7XBV4C2KWCK (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
theorem factCYLY27RV5ZLM : TopologyByExample.LocalModels.Fixed false ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-locally-n-euclidean» (X := (ℕ)))
theorem fact46ZZDQRL7VW3 : ¬(TopologyByExample.BiconnectedSpace ℕ) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factCYLY27RV5ZLM factVFGF4EY7LHEF (fun _ h2 ↦ «conditional_rule.biconnected-locally-n-euclidean-implies-compact» (X := (ℕ)) (h2 := h2))
theorem factVPPZLQ4ICURE : ¬(TopologyByExample.HasDispersionPoint ℕ) :=
  propLogicBTI3WTX5LYSO _ _ fact46ZZDQRL7VW3 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℕ)))
theorem factGLFXXHNCGOFN : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ)) :=
  propLogicIBBLHP4BUOTA _ _ _ factVPPZLQ4ICURE («conditional_rule.countable-power-has-dispersion-point» (X := (ℕ)))
theorem factGDJQ7ZHE2WSR : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogicKCAFC6BMS3ZN _ _ _ _ factVFGF4EY7LHEF («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem factA4WH2RFKMWJX : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic2LID34P6SCUI _ _ factGDJQ7ZHE2WSR (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
theorem factHT7FBYJWUBAC : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogicT2NUDEUJ2DD7 _ _ _ factVFGF4EY7LHEF («conditional_rule.countable-power-locally-compact» (X := (ℕ)))
theorem factVKESGRVJNIVL : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogicT2NUDEUJ2DD7 _ _ _ factXTPYIX4NOJ7A («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem factOTZK2M43WBOQ : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogicNKU4AAMQSKQG _ _ fact6HBVRYYHNB2Q («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem factNHG6CL5TYFXT : TopologyByExample.PunctiformSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factUVHLNSEAZAAW (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem factEMKLXKW74JXR : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic2ONNXVYZFURY _ _ factNHG6CL5TYFXT (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
theorem fact7AMDM4YOZFDW : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factP674HZ4WDDYT (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact2ONFMS7XFVY7 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogicQVVFWS6YJUX6 _ _ fact5LENA632WBRE («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem factHOXYCXMPGV2K : Countable ℕ :=
  have h157 : Countable ℕ := inferInstance
  let : Countable ℕ := h157
  (by
    let X := ℕ
    let h_countable := h157
    exact (inferInstance))
theorem factDA5EWWZ2Q4L7 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem factS3AVZIU5ZFIB : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factDA5EWWZ2Q4L7 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem factBM7UF4J5AFFP : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic5ZRIUPBRTMDM _ _ factVFGF4EY7LHEF («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact2BL7I3WPHVZ6 : T1Space (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factJLP57V5TYRIU («conditional_rule.countable-power-t1» (X := (ℕ)))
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
theorem factJJDDGIYBJJG7 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact6GFQAZL5XJ4F : ¬(Subsingleton Bool) :=
  have h182 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h182
  (by
    let X := Bool
    let h_nontrivial := h182
    exact (not_subsingleton X))
theorem factEEBQX33CKPRJ : ¬(TopologyByExample.BiconnectedSpace (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ fact6GFQAZL5XJ4F («conditional_rule.countable-power-biconnected» (X := (Bool)))
theorem factMSWEGO4TOT2V : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factJJDDGIYBJJG7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
theorem fact5IWEQYX7BZJ7 : Finite Bool :=
  have h189 : Finite Bool := inferInstance
  let : Finite Bool := h189
  (by
    let X := Bool
    let h_finite := h189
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
    have h198 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h197 : CompletelyNormalSpace (ℕ → Bool) := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact5RWTF7NYENFW h198
    exact h197
theorem factL2AEPAGEGLDJ : ¬(PreconnectedSpace Bool) :=
  propLogicNXLAYIACK4BU _ _ _ fact7MBE5QM3AHDX fact6GFQAZL5XJ4F (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem factR65YE3TFKFCS : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ factL2AEPAGEGLDJ («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact7SIMYLZ75VH3 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogicBTI3WTX5LYSO _ _ factL2AEPAGEGLDJ (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem factQVOHYBF2FZE6 : ¬(ContractibleSpace Bool) :=
  propLogicHSOW4744KAQM _ _ fact7SIMYLZ75VH3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Bool)))
theorem factF6K452PFFS6X : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ factQVOHYBF2FZE6 («conditional_rule.countable-power-contractible» (X := (Bool)))
theorem factI4CIH7HY653J : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem factKALV3EJUHS6L : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem factVDT2UMRDJT5N : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogicB6XQEAJICZUX _ _ _ factF3TXXHE7LFMZ factKALV3EJUHS6L (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
theorem factO6WFHAJMKSQZ : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem factZDS34OKY6BV2 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factO6WFHAJMKSQZ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact5VIXBCMLH6JQ : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factO6WFHAJMKSQZ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem factM6MNJHGZ2VKI : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ fact6GFQAZL5XJ4F («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact5SAU2OFNOG4O : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ fact5VIXBCMLH6JQ (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem factMCX7EKVT3VTI : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact6UGMLAWJWQMX : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogicZZGHTQPGM6GV _ _ _ factMCX7EKVT3VTI fact6GFQAZL5XJ4F (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact5ITE72PPFH2G : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogicOBGIRBWUFJA7 _ _ _ _ fact6UGMLAWJWQMX («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
theorem factMX62HSGNC5J5 : TopologyByExample.DoorSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionQJK7PO5FHGKX : Nonempty Bool := by
  have h228 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h228
  have h227 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h228
    exact (inferInstance))
  exact h227
theorem factZQOP36VYUMGQ : TopologyByExample.HasClosedPoint Bool :=
  have _h229 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic2ONNXVYZFURY _ _ factMX62HSGNC5J5 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (Bool)))
theorem factZK7LVUQ5S7B4 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factZQOP36VYUMGQ («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem factOILS73XWGSG5 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factO6WFHAJMKSQZ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact7UXGMLMFPG3S : ¬(TopologyByExample.BiconnectedSpace Bool) :=
  propLogicHSOW4744KAQM _ _ factL2AEPAGEGLDJ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Bool)))
theorem factLEUEWRP47GMS : ¬(TopologyByExample.HasDispersionPoint Bool) :=
  propLogicBTI3WTX5LYSO _ _ fact7UXGMLMFPG3S (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Bool)))
theorem factFLRVMLW33VNH : ¬(TopologyByExample.HasDispersionPoint (ℕ → Bool)) :=
  propLogicIBBLHP4BUOTA _ _ _ factLEUEWRP47GMS («conditional_rule.countable-power-has-dispersion-point» (X := (Bool)))
theorem factQ4F3KMPHVJKR : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factMCX7EKVT3VTI (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem factZ7X4W6W3XNOM : TopologyByExample.HomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factQ4F3KMPHVJKR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem factZ4LIDUUYOPXW : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factZ7X4W6W3XNOM (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact3U4CR55TYHCD : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic7P4VMALEVM6E _ _ _ factZ4LIDUUYOPXW factM6MNJHGZ2VKI (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact3XDCPFZ2Y5CU : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogicZZGHTQPGM6GV _ _ _ fact7MBE5QM3AHDX fact6GFQAZL5XJ4F (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem factXMEK3QJDUOQB : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogicAHLBXSEGHYIE _ _ fact3XDCPFZ2Y5CU («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem factGPNRJDCK5KFE : AlexandrovDiscrete Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem factVMBVCLNHS643 : LocallyCompactSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factGPNRJDCK5KFE (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem factTTOL2UZI6OBG : LocallyCompactSpace (ℕ → Bool) :=
  propLogicSKMTQBF5QEOJ _ _ _ factVMBVCLNHS643 factDQORMFDCDOSA («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem factZ66TQWN3CUB6 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogicT2NUDEUJ2DD7 _ _ _ factL2AEPAGEGLDJ («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem factTEEPTHUZSUJT : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogicLDO37SWA2XSL _ _ factDQORMFDCDOSA («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h263 : Nonempty (ℕ → Bool) := inferInstance
  exact h263
theorem fact3AJ6HM64QSIP : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  have _h264 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic27A7SAUGIGCQ _ _ factTEEPTHUZSUJT (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → Bool)))
theorem factU43GAX5HT2PZ : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ fact7SIMYLZ75VH3 («conditional_rule.countable-power-path-connected» (X := (Bool)))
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
theorem factDWDE2TH7222K : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem factHLFWBCIC7ETO : TotallySeparatedSpace Bool :=
  propLogic5YCGARLOECJA _ _ _ factDWDE2TH7222K factL2AEPAGEGLDJ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem factXVIM4DI57N57 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factHLFWBCIC7ETO («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem factHCNIYY7Z4PX2 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factBT7MKTLRPNFQ factKSLWHEGVZ7VW factZDS34OKY6BV2 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem factUGFSLWTW37TR : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem factTSC4N3S2LMXY : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem factO3ML7JGPAGWD : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factUGFSLWTW37TR (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem factZDGZINGKFVX6 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem factIY3QLZ5QH3WA : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem factMIQEADWWAXHN : WeaklyLocallyCompactSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factZDGZINGKFVX6 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem factKXM4P5V2OUKI : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogicNA4FZDH3CX7X _ _ _ factIY3QLZ5QH3WA factMIQEADWWAXHN (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact4KY3B2TUSJY7 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factTSC4N3S2LMXY (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact7IOEVKABKI3D : PreconnectedSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ fact4KY3B2TUSJY7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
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
theorem fact3PQXF2TLSPZ4 : PerfectlyNormalSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem factNJ2ZXZQ5QD6G : TopologyByExample.CountablyParacompactSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ fact3PQXF2TLSPZ4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Circle)))
theorem factHX7DJF3KQS3K : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem factUJDPTQDS4S74 : ¬(DiscreteTopology Circle) :=
  propLogicHSOW4744KAQM _ _ factHX7DJF3KQS3K (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact34FNPVYI4EDS : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem factZBOTCV46LJ37 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
theorem factX3D5YINU6XVZ : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem factGLFI637JXYDA : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogicHSOW4744KAQM _ _ factX3D5YINU6XVZ (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
theorem factYNCBYVREKFPJ : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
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
theorem factWAWTMTDH57HF : T2Space Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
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
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h377 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h377
theorem factE5O74DQ6ZXEW : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h378 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicMWKKQGY7A2YT _ _ factZBOTCV46LJ37 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact53BZCRRL74LC : ¬(TotallySeparatedSpace Circle) :=
  propLogicBTI3WTX5LYSO _ _ factSBM5QDAJRNIY (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem factWDQNWTA3PCSZ : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factQ6GHHWLBBBGU fact7LX3FDBDA6J2 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem factQXCBVKXH47MD : ¬(ZeroDimensionalSpace Circle) :=
  propLogicKOVK2WMUSBS6 _ _ _ _ _ factZDGZINGKFVX6 factWAWTMTDH57HF factIY3QLZ5QH3WA factHX7DJF3KQS3K (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem factUDBW52A4RULK : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h387 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionQMMU5MYLGAEB : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h389 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h389
theorem fact7ANHAKZLXEJW : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h388 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h390 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogic7WTFSRG6QWBW _ _ _ factUDBW52A4RULK («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factEBUKQLY4W6LC : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact4GINKCS6A5VH : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact43LU25CFLHRD : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem factPYPP4KO26BZQ : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ fact43LU25CFLHRD (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem factREV4H6YGSS2R : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicNA4FZDH3CX7X _ _ _ fact4GINKCS6A5VH factPYPP4KO26BZQ (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem factAPXYBEMWEO22 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factEBUKQLY4W6LC factREV4H6YGSS2R (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factKUSPXSQTAEJK : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
theorem fact3HSLZOPX4KLE : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem factEHKAO3LN3XCQ : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ fact3HSLZOPX4KLE (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem factCZ72Q7INLM26 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem factLWWZ5N7IBWEL : TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ factCZ72Q7INLM26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
theorem factM5XKUJ2DG2XM : TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factEHKAO3LN3XCQ factLWWZ5N7IBWEL (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factPJGEVU5VN2KM : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_closedHalfPlane
theorem factNJHBFIV6BQT5 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem factGL3NJRTX2I7V : PreconnectedSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factNJHBFIV6BQT5 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem factPSYBIFCRYUXC : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem factYKIZMQEO6HX5 : ¬(Subsingleton ℝ) :=
  have _h409 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicBTI3WTX5LYSO _ _ factPSYBIFCRYUXC (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem factYQUULD2MIZOO : ¬(DiscreteTopology ℝ) :=
  propLogicYBXLQPAK6EFF _ _ _ factGL3NJRTX2I7V factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact2UYMN22H6UAM : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h412 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogicAHLBXSEGHYIE _ _ factYQUULD2MIZOO («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factSRR2KQOLVLCB : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_embeddableInRealLine
theorem factY7CCF2MTD7L3 : TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_finiteDimensional
theorem factFRJUPCPJ5W6H : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_hasCountableDispersionSet
theorem factZPWZFJVP54AL : TopologyByExample.LocalModels.Charts (Set.Ico (0 : ℝ) 1) (Set.Ici (0 : ℝ)) := TopologyByExample.LocalModels.half_open
theorem factB2OSXMXX27C5 : ¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic27A7SAUGIGCQ _ _ factZPWZFJVP54AL (fun h1 ↦ «conditional_rule.locally-half-line-implies-not-has-isolated-point» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact5P44BXJPEVQJ : ¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic7WTFSRG6QWBW _ _ _ factB2OSXMXX27C5 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factVHAUSWYPUWPE : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem factMJN5IHBHX6WV : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factBXMMXHS7ZHAG : FirstCountableTopology ℝ := by
  first
  | infer_instance
  |
    have h421 : (TopologyByExample.PathPreconnectedSpace ℝ) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (FirstCountableTopology ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1 h2
      let : TopologyByExample.PathPreconnectedSpace ℝ := h1
      first
      | exact («conditional_rule.path-connected-linearly-orderable-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology ℝ)
      | exact («conditional_rule.path-connected-linearly-orderable-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology ℝ)
    have h420 : FirstCountableTopology ℝ := propLogicZ5QG5UVBVFQI (FirstCountableTopology ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (TopologyByExample.PathPreconnectedSpace ℝ) factNJHBFIV6BQT5 factMJN5IHBHX6WV h421
    exact h420
theorem factR2WCL74NM3XT : LocallyCompactSpace ℝ :=
  propLogicVXPYTCAQVOBL _ _ _ factVHAUSWYPUWPE factBXMMXHS7ZHAG (fun _ _ ↦ «conditional_rule.cw-complex-first-countable-implies-locally-compact» (X := (ℝ)))
theorem factURXMBEZIGLDO : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ fact4GINKCS6A5VH (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem factQAQGCL5UB5RH : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicNA4FZDH3CX7X _ _ _ factURXMBEZIGLDO factPYPP4KO26BZQ (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem factUZHZXO3WGRBC : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factR2WCL74NM3XT factQAQGCL5UB5RH (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factHIY47BYKDU7T : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact7DCE5OJAYXNO : LocallyConnectedSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factHIY47BYKDU7T (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem factIZ5V4J5222FS : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem factL3SHIYNEOITV : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ factIZ5V4J5222FS (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem factFHN3CDRPTJZK : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ fact7DCE5OJAYXNO factL3SHIYNEOITV (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factLZGJSHCXX6OO : ¬(TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.LocalOrder.halfPlane
theorem factUYZNWAUJWACQ : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem factB4JGZY4LXYNG : CompletelyRegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factUYZNWAUJWACQ (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem factD4LMTRH63KUP : RegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factB4JGZY4LXYNG (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem factLXNP36SV4BEG : RegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factD4LMTRH63KUP factURXMBEZIGLDO (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factLYEEXVTCGFNW : SecondCountableTopology ℝ :=
  propLogic2ONNXVYZFURY _ _ fact3HSLZOPX4KLE (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem factCISL6P62IORS : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic2ONNXVYZFURY _ _ factLYEEXVTCGFNW (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem factUIVSXVOKYP6Q : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ fact4GINKCS6A5VH (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem factOBK5TGFI3NE7 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factCISL6P62IORS factUIVSXVOKYP6Q (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factB5NLGMATWH7P : NormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicNA4FZDH3CX7X _ _ _ factLXNP36SV4BEG factOBK5TGFI3NE7 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem factMT4LNVY7BDJQ : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem factTUP2ARYO5GNJ : ¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1)) :=
  have _h452 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogic27A7SAUGIGCQ _ _ factPYPP4KO26BZQ (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem factLG6D4WBLN4CU : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic26GIZXE643U6 _ _ _ factMT4LNVY7BDJQ factTUP2ARYO5GNJ («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factETMFB3GLU4DU : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem factM3M7SFLNNL4D : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ factETMFB3GLU4DU (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem factEI6OMLV4HYPQ : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem factD6YRZ36PPKAI : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h461 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogicBTI3WTX5LYSO _ _ factEI6OMLV4HYPQ (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact5FE27C2HDAY3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicCEAWPNL42FWE _ _ _ factM3M7SFLNNL4D factD6YRZ36PPKAI (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem factI2UAASIIP3MN : ¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicHSOW4744KAQM _ _ fact5FE27C2HDAY3 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem factM5KXAVTS3CTT : ¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h465 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h466 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogicOPB6HJ3EFHA4 _ _ _ factI2UAASIIP3MN («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factWNBW3A5WVTE6 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem factATWLAYESSI2X : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicBTI3WTX5LYSO _ _ factWNBW3A5WVTE6 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact3LBUU4SROAPM : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h471 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h472 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogicOPB6HJ3EFHA4 _ _ _ factATWLAYESSI2X («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factA6FEQK2X7C3L : ¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicZZGHTQPGM6GV _ _ _ factETMFB3GLU4DU factD6YRZ36PPKAI (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact5DSY75OGUMQI : ¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h477 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h478 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogic7WTFSRG6QWBW _ _ _ factA6FEQK2X7C3L («conditional_rule.product-scattered» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factYCIQSXHZHR55 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factLYEEXVTCGFNW (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem factPYHLCNXAWHYE : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ factCZ72Q7INLM26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem factLQTRWRZX3WAM : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ factPYHLCNXAWHYE (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem factSIUNK5DWW35B : TopologicalSpace.SeparableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factYCIQSXHZHR55 factLQTRWRZX3WAM (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factCJYXYWCWLWRZ : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem factEFEUQ6U46UPG : SigmaCompactSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factCJYXYWCWLWRZ (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact2CRRK2V44S2R : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ fact43LU25CFLHRD (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem factEWZBWKZMF7NO : SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factEFEUQ6U46UPG fact2CRRK2V44S2R (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factC5YUUAMOYNAQ : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicHSOW4744KAQM _ _ fact5FE27C2HDAY3 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem factMFI7EYF5QNHL : ¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h497 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h498 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogic7WTFSRG6QWBW _ _ _ factC5YUUAMOYNAQ («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact6237Z7RIMEI4 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h501 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h502 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogic7WTFSRG6QWBW _ _ _ fact5FE27C2HDAY3 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factO3UKLB4MKDM4 : TopologyByExample.LocalHomotopy.OpenPathComponents ((Set.Ico (0 : ℝ) 1)) :=
  propLogicOVQ5B3QYRHE2 _ _ factM3M7SFLNNL4D (fun _ ↦ «conditional_rule.path-connected-implies-open-path-components» (X := (Set.Ico (0 : ℝ) 1)))
theorem factW7YH2WZ4QIHJ : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
theorem factZOWNJIZNXCIA : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicOOVH3KWX4NDS _ _ _ _ _ factL3SHIYNEOITV factCZ72Q7INLM26 factB2OSXMXX27C5 factW7YH2WZ4QIHJ (fun _ _ _ h4 ↦ «conditional_rule.locally-connected-embeddable-in-real-line-cdh-no-iso-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)) (h4 := h4))
theorem factMDCVDWSWHDWX : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicHXGCY2TARWSJ _ _ _ factO3UKLB4MKDM4 factZOWNJIZNXCIA (fun h1 _ ↦ «conditional_rule.open-path-components-totally-separated-implies-countable-dense-homogeneous» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact3PVJUQYFOYMV : ¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h511 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h512 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogic7WTFSRG6QWBW _ _ _ factMDCVDWSWHDWX («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem factRHIYTDK3RCDQ : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factB5NLGMATWH7P factY7CCF2MTD7L3 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem factCQ7AUYOT2NMF : LindelofSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ factPYHLCNXAWHYE (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Set.Ico (0 : ℝ) 1)))
theorem factZXAOK7ZW2DLG : ¬(TopologyByExample.UltraparacompactSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic35ABAMOZBBM3 _ _ _ factIZ5V4J5222FS factW7YH2WZ4QIHJ (fun _ _ ↦ «conditional_rule.cw-complex-ultraparacompact-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact2UPJVHSH2MDN : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicCEAWPNL42FWE _ _ _ factCQ7AUYOT2NMF factZXAOK7ZW2DLG (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := (Set.Ico (0 : ℝ) 1)))
theorem factJNKXW2JR2CG2 : ¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h523 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h524 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogic7WTFSRG6QWBW _ _ _ fact2UPJVHSH2MDN («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact5AM7CWMOD6SE : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact2Z52AN6GOSPH : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem factFLDWCXMYT4O7 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogicBTI3WTX5LYSO _ _ fact2Z52AN6GOSPH (fun _ ↦ «conditional_rule.subsingleton-implies-rigid» (X := (TopologyByExample.CombSpace)))
theorem factBWUKENG2DZLC : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CombSpace) :=
  propLogicYBXLQPAK6EFF _ _ _ fact5AM7CWMOD6SE factFLDWCXMYT4O7 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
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
theorem fact6BNGVU6SKLRV : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic2ONNXVYZFURY _ _ factQYXZBQYYA5PO (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem factE7KXP2BZYADD : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic2ONNXVYZFURY _ _ factPLBZ6J73KGPA (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact6NLSTDJXRVRT : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogicB6XQEAJICZUX _ _ _ fact6BNGVU6SKLRV factE7KXP2BZYADD (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem factLKU56JW3M7VW : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factJK32BAIFUFZJ fact6NLSTDJXRVRT factGZHKK3O2KQCC (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem factBTSZ3KUMURF7 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic2ONNXVYZFURY _ _ factPLBZ6J73KGPA (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem factULKRCWADOXGS : TopologyByExample.CountablyParacompactSpace TopologyByExample.CombSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factBTSZ3KUMURF7 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CombSpace)))
theorem factDZ6VV4LZVOMY : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem factU4LOY3RJIWU3 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogicHSOW4744KAQM _ _ factDZ6VV4LZVOMY (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem factYFH4NIZ2WQP3 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem factT5W5P7WMRTIE : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CombSpace) :=
  propLogicBTI3WTX5LYSO _ _ factBWUKENG2DZLC (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CombSpace)))
theorem factAASJN4OWOGP5 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ fact2B2YZ4FBU24H factXJ4R3HF4XLE3 factFLDWCXMYT4O7 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem factJU6ORPKVGYHM : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factJHDUQGS74DS6 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h567 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h566 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact2B2YZ4FBU24H factDZ6VV4LZVOMY h567
  exact h566
theorem factAHCI5FDWO6DS : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogicNA4FZDH3CX7X _ _ _ factGZHKK3O2KQCC factFX4TQUB37RL2 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact2DYDEHNRKHO4 : NormalSpace TopologyByExample.CombSpace :=
  propLogicB6XQEAJICZUX _ _ _ factQYXZBQYYA5PO factJODATFTY4GTQ (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTK2L2AVUCAAR : Nonempty TopologyByExample.CombSpace := by
  have h573 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h573
theorem factK2UO2IWZZCW6 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  have _h574 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic27A7SAUGIGCQ _ _ factFX4TQUB37RL2 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem factZBN6AVXZRLEP : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2ONNXVYZFURY _ _ fact5AM7CWMOD6SE (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact4DEJJBYF3GYA : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogicCEAWPNL42FWE _ _ _ factZBN6AVXZRLEP factFLDWCXMYT4O7 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem factEZSX6IJH7QXB : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogicHSOW4744KAQM _ _ fact4DEJJBYF3GYA (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.CombSpace)))
theorem factUXBKG6CXA2ZR : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogicZZGHTQPGM6GV _ _ _ fact5AM7CWMOD6SE factFLDWCXMYT4O7 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem factRAFJHQKEUDSR : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic2ONNXVYZFURY _ _ fact6NLSTDJXRVRT (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem factZ5UWYR3SIGEA : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic35ABAMOZBBM3 _ _ _ fact2B2YZ4FBU24H factU4LOY3RJIWU3 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact4UW7C6AQJIKL : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogicBTI3WTX5LYSO _ _ factZ5UWYR3SIGEA (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem factXPPU7VBJX6JH : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.CombSpace) :=
  propLogic2ONNXVYZFURY _ _ factDYWTJPNPX6NG (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (TopologyByExample.CombSpace)))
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
theorem fact65CYMTC5HQS6 : ¬(LocallyConnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_locallyConnectedSpace
theorem factA67Z4XPBTSIL : ¬(DiscreteTopology TopologyByExample.CompactCubes) :=
  propLogicHSOW4744KAQM _ _ fact65CYMTC5HQS6 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CompactCubes)))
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
  have h613 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h613
theorem fact734EQTAX3J3O : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes) :=
  have _h614 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogic27A7SAUGIGCQ _ _ factE3RKTDZDCO4K (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact4LHF5CT2445M : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
theorem factIRV2KEY44AOZ : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_rigidSpace
theorem factEADCBPLLLNCW : T2Space TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.t2Space
theorem factZZWLQ3ANWBJ7 : T1Space TopologyByExample.CompactCubes :=
  propLogicOVQ5B3QYRHE2 _ _ factEADCBPLLLNCW (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactCubes)))
theorem factN346WXLYRYZG : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
theorem factUVBDUXRH3ZXR : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogicHSOW4744KAQM _ _ factN346WXLYRYZG (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem factBZI4FXRW4LW6 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes) :=
  propLogicPO62FX7M2V75 _ _ _ factZZWLQ3ANWBJ7 factUVBDUXRH3ZXR (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact4ZYBHEO5WNRB : TopologicalSpace.SeparableSpace TopologyByExample.CompactCubes :=
  propLogic2ONNXVYZFURY _ _ factC4HFFYA3SET3 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompactCubes)))
theorem fact5JU2GMBWFFNW : SigmaCompactSpace TopologyByExample.CompactCubes :=
  propLogic2ONNXVYZFURY _ _ fact4MWDKTT6UQMA (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompactCubes)))
theorem factBJVEXTMOLXU3 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogicBTI3WTX5LYSO _ _ factUVBDUXRH3ZXR (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem factSUOTT6NUVB2T : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factC4HFFYA3SET3 factFGI4KZXZFY7K factGPTAKFMAMJB3 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem factEIUP33AT2JFL : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogicHXGCY2TARWSJ _ _ _ fact5YCSBW54YGO7 factT5PGSBOO25PM (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
theorem factZWGC2A43I7EG : TopologyByExample.HasDispersionPoint TopologyByExample.CountableErdosStar.Space := TopologyByExample.CountableErdosStar.hasDispersionPoint
theorem factASJP3TT2HGJZ : TopologyByExample.BiconnectedSpace TopologyByExample.CountableErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factZWGC2A43I7EG (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact4LOAZ7XPHCP5 : ¬(TopologyByExample.RigidSpace TopologyByExample.CountableErdosStar.Space) := TopologyByExample.CountableErdosStar.not_rigid
theorem factSBHVI5AG2ASJ : ¬(Subsingleton TopologyByExample.CountableErdosStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact4LOAZ7XPHCP5 (fun _ ↦ «conditional_rule.subsingleton-implies-rigid» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factMGZC5NO7UY7N : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factASJP3TT2HGJZ factSBHVI5AG2ASJ (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factPKNNCNXOI3V3 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CountableErdosStar.Space := TopologyByExample.CountableErdosStar.isCompletelyMetrizableSpace
theorem fact5CK6UXY6SMON : BaireSpace TopologyByExample.CountableErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factPKNNCNXOI3V3 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact6ZWK5OJLEPOJ : TopologicalSpace.MetrizableSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ factPKNNCNXOI3V3 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact6D5WR4KCB7NG : T2Space TopologyByExample.CountableErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ fact6ZWK5OJLEPOJ (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factNZ2WBKO4D665 : ¬(CompactSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogicIC6WYX7FFY7B _ _ _ _ fact6D5WR4KCB7NG factASJP3TT2HGJZ factSBHVI5AG2ASJ (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact5NJAONR3UHNK : PerfectlyNormalSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ fact6ZWK5OJLEPOJ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact4PIUBNXD6ENQ : CompletelyNormalSpace TopologyByExample.CountableErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact5NJAONR3UHNK (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factJWFTSLQACJYN : TopologyByExample.FixedPointProperty TopologyByExample.CountableErdosStar.Space := TopologyByExample.CountableErdosStar.fixedPointProperty
theorem factS4A2KAWRQVP5 : PreconnectedSpace TopologyByExample.CountableErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factJWFTSLQACJYN (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factSIWANHW3R2PM : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic7P4VMALEVM6E _ _ _ fact6D5WR4KCB7NG factMGZC5NO7UY7N (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factKFZ5YE2BU3V7 : ¬(ContractibleSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ factSIWANHW3R2PM (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factTS634CBUQCXM : TopologicalSpace.SeparableSpace TopologyByExample.CountableErdosStar.Space := TopologyByExample.CountableErdosStar.separableSpace
theorem factSVYKKFHJEZ5S : SecondCountableTopology TopologyByExample.CountableErdosStar.Space :=
  propLogicB6XQEAJICZUX _ _ _ fact6ZWK5OJLEPOJ factTS634CBUQCXM (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factWUIB2H35SPF6 : T1Space TopologyByExample.CountableErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact6D5WR4KCB7NG (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factXL7AENA73XYE : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogicD64B6PB763CN _ _ _ _ factZWGC2A43I7EG factWUIB2H35SPF6 factSBHVI5AG2ASJ (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factHDFBJ7QSZZFS : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogicQOILV35227B2 _ _ _ _ _ factS4A2KAWRQVP5 factSVYKKFHJEZ5S fact5CK6UXY6SMON factXL7AENA73XYE (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factBKFH3FUBJNF5 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CountableErdosStar.Space := TopologyByExample.CountableErdosStar.countableDimensional
theorem fact6SSVONLYLHAJ : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CountableErdosStar.Space) := TopologyByExample.CountableErdosStar.not_finiteDimensional
theorem factB3HO5UBT6NBJ : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ fact6SSVONLYLHAJ (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factETSVVFYVPUT3 : ¬(DiscreteTopology TopologyByExample.CountableErdosStar.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factS4A2KAWRQVP5 factSBHVI5AG2ASJ (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact5MZQODFIRSQO : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factB3HO5UBT6NBJ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factI2ICZRIEUI2S : TopologyByExample.HasCountableDispersionSet TopologyByExample.CountableErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factZWGC2A43I7EG (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factXOTS7HPI7XVM : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CountableErdosStar.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factS4A2KAWRQVP5 factWUIB2H35SPF6 factSBHVI5AG2ASJ (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factNNQ7SOKAPL7V : T0Space TopologyByExample.CountableErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ factJWFTSLQACJYN (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factQXM4AUBGDQMV : ¬(IndiscreteTopology TopologyByExample.CountableErdosStar.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factNNQ7SOKAPL7V factSBHVI5AG2ASJ (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact2GSYWMWBGXKU : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogicVRXQJ3DJSTRX _ _ _ _ fact6D5WR4KCB7NG factASJP3TT2HGJZ factSBHVI5AG2ASJ (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factWPHSV3WNLLDV : ¬(LocallyCompactSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ fact2GSYWMWBGXKU (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factH2JPQK4TX4SS : ¬(LocallyConnectedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factASJP3TT2HGJZ fact6D5WR4KCB7NG factSBHVI5AG2ASJ (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem fact3SFAXD45QQNN : RegularSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ fact6ZWK5OJLEPOJ (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factZJ4VC6ASGGQH : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogicRPXJ56LLA5CL _ _ _ _ fact3SFAXD45QQNN factS4A2KAWRQVP5 factH2JPQK4TX4SS (fun _ _ _ ↦ «conditional_rule.locally-orderable-regular-connected-implies-locally-connected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factOUTMDIGHU36T : TopologyByExample.PunctiformSpace TopologyByExample.CountableErdosStar.Space :=
  propLogicILAKSUV5ZV37 _ _ _ fact6D5WR4KCB7NG factASJP3TT2HGJZ (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factSH6ETXVLWJPG : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CountableErdosStar.Space :=
  propLogicVWKSLQRFF7X5 _ _ _ _ _ factS4A2KAWRQVP5 fact6D5WR4KCB7NG factOUTMDIGHU36T factSBHVI5AG2ASJ (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)) (h4 := h4))
theorem factK4CARY73YC2L : ¬(TotallyDisconnectedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factS4A2KAWRQVP5 factSBHVI5AG2ASJ (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factZIXXVMONW3NC : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factWUIB2H35SPF6 factK4CARY73YC2L (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factMKNDOBB2M5AB : ¬(ZeroDimensionalSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factS4A2KAWRQVP5 factQXM4AUBGDQMV (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factHA7SWGPAOKQX : ¬(SigmaCompactSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogicW22LHGFPTENF _ _ _ _ _ fact3SFAXD45QQNN factWUIB2H35SPF6 factOUTMDIGHU36T factMKNDOBB2M5AB (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factEGENOL3BGMX2 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CountableErdosStar.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factASJP3TT2HGJZ fact6D5WR4KCB7NG (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factTCP5GNAMVZVP : ¬(TotallySeparatedSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factK4CARY73YC2L (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factKQMSWSQCXCP2 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factSVYKKFHJEZ5S fact4PIUBNXD6ENQ factBKFH3FUBJNF5 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)))
theorem factPI2Q42V52REO : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem factSQYWQ4PUNCGW : CompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ factPI2Q42V52REO («conditional_rule.countable-power-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factTVNPMGDMDN6V : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem factTFTEAY4XJBH7 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factPI2Q42V52REO (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact5GTO63DFULGW : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factTVNPMGDMDN6V factTFTEAY4XJBH7 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factMDDC64Z3OPYX : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ fact5GTO63DFULGW («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factYAIP52KGP3LG : TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ factTVNPMGDMDN6V («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factA2D2WST44GNB : PerfectlyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2ONNXVYZFURY _ _ factYAIP52KGP3LG (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factCYXMOFUPB5U2 : CompletelyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicOVQ5B3QYRHE2 _ _ factA2D2WST44GNB (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factVRBLL2DX3FKH : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem factHCDGD75IZXQS : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ factVRBLL2DX3FKH («conditional_rule.countable-power-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact2MRZEV6WOUVR : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem factJCCGHPON2GYX : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ fact2MRZEV6WOUVR (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factHYJZQQW54RY5 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ factJCCGHPON2GYX («conditional_rule.countable-power-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factW4DFJAFFH6QC : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factTVNPMGDMDN6V (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factWKQE63PPPEZY : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factW4DFJAFFH6QC factTFTEAY4XJBH7 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factVPBI2YPC3ID6 : LocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicSKMTQBF5QEOJ _ _ _ factWKQE63PPPEZY factPI2Q42V52REO («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factB5MH4FFS4CP4 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem factABQDUDOQLIZB : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicVSZOQKSYJEAT _ _ _ factB5MH4FFS4CP4 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factN5REOUAPGHTB : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicF5OFIOSP2OK7 _ _ _ _ _ _ factMDDC64Z3OPYX factHYJZQQW54RY5 factHCDGD75IZXQS factVPBI2YPC3ID6 factABQDUDOQLIZB (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factOHABSGWTELAN : SecondCountableTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ fact2MRZEV6WOUVR («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factGZGP7D5YX7FV : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := TopologyByExample.OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
theorem factHLEGV2KML7JN : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicAWLGMXG4S3EI _ _ _ _ factOHABSGWTELAN factCYXMOFUPB5U2 factGZGP7D5YX7FV (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factSV5XQVAVPYCR : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factTVNPMGDMDN6V (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factQN6XXUYMEOY3 : T2Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ factSV5XQVAVPYCR («conditional_rule.countable-power-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factVUP5BONMC3VI : NormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicB6XQEAJICZUX _ _ _ factSQYWQ4PUNCGW factQN6XXUYMEOY3 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factFENGZVUYHRPI : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicNXLAYIACK4BU _ _ _ factVUP5BONMC3VI factGZGP7D5YX7FV (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factZ3JJ5UA7YG3Z : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicHSOW4744KAQM _ _ factFENGZVUYHRPI (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factKWYQUQQ62YJT : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem factK6AOXD76NVIU : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factKWYQUQQ62YJT (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factHKCI6A7S3GIU : ¬(DiscreteTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicQVVFWS6YJUX6 _ _ factK6AOXD76NVIU («conditional_rule.countable-power-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factWYU3IXPJXOVW : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem factF43IHOCOTB66 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factWYU3IXPJXOVW (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factMHO4QJXTO4IQ : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicOQOI57QTEL7U _ _ _ factF43IHOCOTB66 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factC7CDT57MZ3CY : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic44LXJA634E5O _ _ _ factF43IHOCOTB66 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition4BBS3GEXIDUD : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h761 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h761
theorem fact22GOI2P5YV46 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h762 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogicARDEPOENCL2G _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factLIVZ7BLLFNHV : ¬(∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) := by
  have h765 : (∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) → (PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) → (LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space))
  have h764 : ¬(∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) (LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) factHCDGD75IZXQS factABQDUDOQLIZB h765
  exact h764
theorem factORX4JONR3A3E : RegularSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ factW4DFJAFFH6QC («conditional_rule.countable-power-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact5NSYODBDGGK2 : ¬(TopologyByExample.LocallyOrderableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicRPXJ56LLA5CL _ _ _ _ factORX4JONR3A3E factHCDGD75IZXQS factABQDUDOQLIZB (fun _ _ _ ↦ «conditional_rule.locally-orderable-regular-connected-implies-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factN6G25RGJL7XU : WeaklyLocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicLDO37SWA2XSL _ _ factPI2Q42V52REO («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionNCWM4EBGMSKM : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := by
  have h773 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
  exact h773
theorem fact2IBB6KPRKVW4 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h774 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  propLogic27A7SAUGIGCQ _ _ factN6G25RGJL7XU (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact4KGSJ6XRSRSS : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factPI2Q42V52REO factF43IHOCOTB66 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factHMVI7QETKC5R : ¬(TopologyByExample.PunctiformSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicAHLBXSEGHYIE _ _ fact4KGSJ6XRSRSS («conditional_rule.countable-power-punctiform-reflection» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact6XEB4EV6U4EX : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h781 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogic5C5RQVHIR7VH _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factYAEYNQLWDEMV : ¬(TopologyByExample.ScatteredSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicQVVFWS6YJUX6 _ _ factK6AOXD76NVIU («conditional_rule.countable-power-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factXQ2SNNBXQTEZ : SigmaCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicLDO37SWA2XSL _ _ factPI2Q42V52REO («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factA7HAZE5C7Y42 : ¬(TotallyDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicNKU4AAMQSKQG _ _ factF43IHOCOTB66 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factQTAAXH45RBMA : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem factOK3WXO3O6VCW : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ factQTAAXH45RBMA («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factIIBV5QUCXVLR : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factF43IHOCOTB66 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factBV3JTGQPYEA4 : ¬(TotallySeparatedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicNKU4AAMQSKQG _ _ factIIBV5QUCXVLR («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factPADHTZG5TW3M : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factQTAAXH45RBMA (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factRXAQ6BJROY4Q : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
theorem fact3LYQESNYS4GC : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicUUQU4HMOJRAE _ _ _ _ fact2MRZEV6WOUVR factPADHTZG5TW3M factRXAQ6BJROY4Q (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact7BZTQGJJIPSU : ¬(ZeroDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicNKU4AAMQSKQG _ _ fact3LYQESNYS4GC («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factH5K62LYUTHVU : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem factXOBO2ILNO2ST : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact5VFSHOWHY74B : BaireSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factAYT723KE6FN7 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
theorem factDK2VU2T23QOX : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factXOBO2ILNO2ST (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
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
theorem factMFQIINNMXBMT : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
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
  have h841 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h841
  have h840 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h841
    exact (inferInstance))
  exact h840
theorem factDT647Q4HHE2V : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  have _h842 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic27A7SAUGIGCQ _ _ factCB4WWIUZAGXW (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem factRHOQJCC7R4IO : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogicBTI3WTX5LYSO _ _ factH5K62LYUTHVU (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem factAHSVUTKSGPLY : ¬ IsMeagre (Set.univ : Set ℕ) :=
  have _h847 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic2ONNXVYZFURY _ _ fact5VFSHOWHY74B (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ)))
theorem factSEID3ZHK6EUD : SigmaCompactSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem factXRG76ZSZSM6O : TopologyByExample.UltranormalSpace ℕ :=
  propLogicVXPYTCAQVOBL _ _ _ factXOBO2ILNO2ST factHOXYCXMPGV2K (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-countable-implies-ultranormal» (X := (ℕ)))
theorem factZSJIJK5E2GUL : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factXRG76ZSZSM6O (fun _ ↦ «conditional_rule.ultranormal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem factFRIZUOMV3AWQ : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic5NROYUJ75XQI _ _ _ _ _ _ _ _ factRSWT63ZE73VV factHOXYCXMPGV2K («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem factZGA4XCTFDWJT : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic2ONNXVYZFURY _ _ factFRIZUOMV3AWQ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint ℕ)))
theorem factZZIFOKLGS7S3 : CompactSpace (OnePoint ℕ) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem factCRZGMKNFOZME : WeaklyLocallyCompactSpace (OnePoint ℕ) :=
  propLogic2ONNXVYZFURY _ _ factZZIFOKLGS7S3 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint ℕ)))
theorem factRHPDGPM6B4KQ : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint ℕ) :=
  propLogicNA4FZDH3CX7X _ _ _ factZGA4XCTFDWJT factCRZGMKNFOZME (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint ℕ)))
theorem factAZSG2AKP6HRF : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ factAYT723KE6FN7 factRHPDGPM6B4KQ (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem factLHQMVAPZ7CWY : TopologyByExample.CountableDimensionalSpace (OnePoint ℕ) :=
  propLogicSEI325XUY5XD _ _ factVHFYU5U3RL45 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem factQPSU7SUMK5LZ : TopologyByExample.CountableDimensionalSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ factVHFYU5U3RL45 factLHQMVAPZ7CWY (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem factKE7NWQH5YH4U : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogicAHLBXSEGHYIE _ _ factVFGF4EY7LHEF («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem factGCM5ISQDUGI5 : ¬(DiscreteTopology (ℕ × OnePoint ℕ)) :=
  have _h874 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicAHLBXSEGHYIE _ _ factKE7NWQH5YH4U («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem factYFDK6CI5RPLX : TopologyByExample.FiniteDimensionalSpace (OnePoint ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factKKXKMMLHL6XY (fun _ ↦ «conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem factQXAQI7GBWCND : TopologyByExample.FiniteDimensionalSpace (ℕ × OnePoint ℕ) :=
  propLogicPEIO6K2X23SX _ _ _ _ _ _ _ _ factRSWT63ZE73VV factYFDK6CI5RPLX («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem factGN6S64C7RN23 : TopologyByExample.HasCountableDispersionSet (OnePoint ℕ) :=
  propLogic5FNOLVT54PNP _ _ _ _ _ _ _ _ factMFQIINNMXBMT («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionYO4W6OLHZPDY : Nonempty (OnePoint ℕ) := by
  have h884 : Nonempty (OnePoint ℕ) := inferInstance
  exact h884
theorem factFGDDT4ZYAZ7O : TopologyByExample.HasCountableDispersionSet (ℕ × OnePoint ℕ) :=
  have _h883 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h885 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogic3E46LSOS32MX _ _ _ _ _ _ _ _ _ _ _ _ _ factHOXYCXMPGV2K factUVHLNSEAZAAW factGN6S64C7RN23 («conditional_rule.product-cds-polish-clauses» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem factLN4ZG2CI54LS : Countable (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ factHOXYCXMPGV2K («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem factLEYTNCXV3O3B : T1Space (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ factJLP57V5TYRIU («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact4FGJABYPUGTL : ¬ IsMeagre (Set.univ : Set (OnePoint ℕ)) :=
  propLogicQM2ZADIZB74N _ _ factAHSVUTKSGPLY («conditional_rule.one-point-compactification-second-category» (X := (ℕ)))
theorem factLTJLXJUSNEPU : TopologyByExample.HasIsolatedPoint (OnePoint ℕ) :=
  propLogicDNML6GFQF5Z4 _ _ _ _ factLN4ZG2CI54LS factLEYTNCXV3O3B fact4FGJABYPUGTL (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (OnePoint ℕ)) (h3 := h3))
theorem fact6BHCMRQNJLOF : TopologyByExample.HasIsolatedPoint (ℕ × OnePoint ℕ) :=
  propLogic4VMYNYUZUSO5 _ _ _ fact3S65DDYYO3GP factLTJLXJUSNEPU («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact7BQ7YZPYTY45 : NormalSpace (OnePoint ℕ) :=
  propLogicXNMFIWURJSDA _ _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem factK7DVJOBSHKYH : NormalSpace (ℕ × OnePoint ℕ) :=
  have _h900 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicX7EGJFB2ERZ6 _ _ _ factRSWT63ZE73VV fact7BQ7YZPYTY45 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem factIVYKMH2ATK4U : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint ℕ)) :=
  propLogicHQO2MM37OGWX _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem factHA2UNB5UQKVP : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ × OnePoint ℕ)) :=
  propLogic26GIZXE643U6 _ _ _ factDT647Q4HHE2V factIVYKMH2ATK4U («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact6TTNLTE7KU5N : TopologyByExample.ScatteredSpace (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ factJY2G4VY62ZXB («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem factCKAFGZPMHUHI : TotallyDisconnectedSpace (OnePoint ℕ) :=
  propLogicVXPYTCAQVOBL _ _ _ fact6TTNLTE7KU5N factLEYTNCXV3O3B (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint ℕ)))
theorem factULEMQRXJHQMM : TopologyByExample.PunctiformSpace (OnePoint ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factCKAFGZPMHUHI (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint ℕ)))
theorem factPGKGM6BUP4AX : TopologyByExample.PunctiformSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ factNHG6CL5TYFXT factULEMQRXJHQMM (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem factEC7ISC5LBEZI : TopologyByExample.ScatteredSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ factJY2G4VY62ZXB fact6TTNLTE7KU5N (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem factO2W4VYGXXUK7 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic2ONNXVYZFURY _ _ factFRIZUOMV3AWQ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
theorem factIUSZZPVZLBLT : SecondCountableTopology (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ factQKYQHGSQS6WJ factO2W4VYGXXUK7 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem fact3ZNVC56V2Y27 : TopologicalSpace.SeparableSpace (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ factDA5EWWZ2Q4L7 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact7UGBBLVBYPAB : TopologicalSpace.SeparableSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ factDA5EWWZ2Q4L7 fact3ZNVC56V2Y27 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem factIBDRQIKXXKRL : TotallyDisconnectedSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ factUVHLNSEAZAAW factCKAFGZPMHUHI (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem factRIOATYKJ23KW : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ factYH63BDNP45YY («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (ℕ)))
theorem factKD2KDXNWNKB5 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ factYH63BDNP45YY factRIOATYKJ23KW (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
theorem factN77ET5ENW62D : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ factK7DVJOBSHKYH factQXAQI7GBWCND (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ × OnePoint ℕ)))
theorem factDSAVAFEVTSED : Countable Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem factXX2IP5AIBPUC : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factUALHLJXZ5F6V (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact5GHANZSUCI62 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factUALHLJXZ5F6V (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem factJWC7VIN4CLB2 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact5GHANZSUCI62 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem factHIGK3ZGWBAPV : TopologyByExample.HasCountableDispersionSet Bool :=
  propLogic2ONNXVYZFURY _ _ factUALHLJXZ5F6V (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Bool)))
theorem factDXS7A3AEBYTZ : TopologyByExample.ScatteredSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem factODWB56WWDZOA : TopologyByExample.HasIsolatedPoint Bool :=
  propLogicOVDERZ3OLIMO _ _ _ factDXS7A3AEBYTZ factMCX7EKVT3VTI (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factGYGYREBIPDVU : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h947 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h946 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic2ONNXVYZFURY (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact7MBE5QM3AHDX h947
    exact h946
theorem factJIKAH2LTSILV : LocallyConnectedSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem factIVDC6QRFCKCG : WeaklyLocallyCompactSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem factW2WRIPCSCDLL : ¬(TopologyByExample.NowhereLocallyCompactSpace Bool) :=
  have _h953 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic27A7SAUGIGCQ _ _ factIVDC6QRFCKCG (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (Bool)))
theorem fact6TTNJ44ZKYAK : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic6WHBTTNKKPNE _ _ _ fact3XDCPFZ2Y5CU factMCX7EKVT3VTI (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact7IHJAARVWI4J : SigmaCompactSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factDQORMFDCDOSA (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem factRRPFSDBQI7WU : TopologyByExample.UltranormalSpace Bool :=
  propLogicB6XQEAJICZUX _ _ _ factDSAVAFEVTSED factI6M7N4X37LMJ (fun _ _ ↦ «conditional_rule.countable-zero-dimensional-implies-ultranormal» (X := (Bool)))
theorem factS7ZCFE72PA3K : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factRRPFSDBQI7WU (fun _ ↦ «conditional_rule.ultranormal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem factNVS6DRUNDKVS : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.FiniteErdosStar.Space := TopologyByExample.FiniteErdosStar.isCompletelyMetrizableSpace
theorem factEPR27YH7EKIR : BaireSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factNVS6DRUNDKVS (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact7CGQGI6HCLZU : TopologyByExample.HasDispersionPoint TopologyByExample.FiniteErdosStar.Space := TopologyByExample.FiniteErdosStar.hasDispersionPoint
theorem factCPCYOJ55LJNT : TopologyByExample.BiconnectedSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact7CGQGI6HCLZU (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factWGID6LRKIJ5R : TopologicalSpace.MetrizableSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ factNVS6DRUNDKVS (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factMNBQEYNCISEJ : T2Space TopologyByExample.FiniteErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ factWGID6LRKIJ5R (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factE67OWURPS2DQ : ¬(TopologyByExample.RigidSpace TopologyByExample.FiniteErdosStar.Space) := TopologyByExample.FiniteErdosStar.not_rigid
theorem factISY6MUSB6UAT : ¬(Subsingleton TopologyByExample.FiniteErdosStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factE67OWURPS2DQ (fun _ ↦ «conditional_rule.subsingleton-implies-rigid» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact5MEEPXJ76MXA : ¬(CompactSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogicIC6WYX7FFY7B _ _ _ _ factMNBQEYNCISEJ factCPCYOJ55LJNT factISY6MUSB6UAT (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factWEQN6UUHX7MR : TopologyByExample.FixedPointProperty TopologyByExample.FiniteErdosStar.Space := TopologyByExample.FiniteErdosStar.fixedPointProperty
theorem factDCXJMQBQF64A : PreconnectedSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factWEQN6UUHX7MR (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factU5X243DMUWUE : TopologicalSpace.SeparableSpace TopologyByExample.FiniteErdosStar.Space := TopologyByExample.FiniteErdosStar.separableSpace
theorem factPP64US3IJVRF : SecondCountableTopology TopologyByExample.FiniteErdosStar.Space :=
  propLogicB6XQEAJICZUX _ _ _ factWGID6LRKIJ5R factU5X243DMUWUE (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factMGRHLIELULC5 : T1Space TopologyByExample.FiniteErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factMNBQEYNCISEJ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factDW456WKYOPP4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogicD64B6PB763CN _ _ _ _ fact7CGQGI6HCLZU factMGRHLIELULC5 factISY6MUSB6UAT (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factKOVFESONC5QQ : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogicQOILV35227B2 _ _ _ _ _ factDCXJMQBQF64A factPP64US3IJVRF factEPR27YH7EKIR factDW456WKYOPP4 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factYDDB7TX3EMPY : TopologyByExample.FiniteDimensionalSpace TopologyByExample.FiniteErdosStar.Space := TopologyByExample.FiniteErdosStar.finiteDimensional
theorem factUND4GOQCTVO5 : RegularSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ factWGID6LRKIJ5R (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factRDNBMO6YDZKK : TopologyByExample.CountableDimensionalSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factYDDB7TX3EMPY factPP64US3IJVRF factUND4GOQCTVO5 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factTCBHTP2A6ZXP : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.FiniteErdosStar.Space) := TopologyByExample.FiniteErdosStar.not_dimAtMostOne
theorem factUHMMPZENPUYV : ¬(DiscreteTopology TopologyByExample.FiniteErdosStar.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factDCXJMQBQF64A factISY6MUSB6UAT (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factZW3QYSVWOWAB : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteErdosStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factTCBHTP2A6ZXP (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factHZNGNVDXYXCB : TopologyByExample.HasCountableDispersionSet TopologyByExample.FiniteErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact7CGQGI6HCLZU (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact7MEQLDPDK73G : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.FiniteErdosStar.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factDCXJMQBQF64A factMGRHLIELULC5 factISY6MUSB6UAT (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factDAVUEITCKDNY : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factTCBHTP2A6ZXP (fun _ ↦ «conditional_rule.ultraconnected-implies-dim-at-most-one» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact6CABLBXCGJRQ : ¬(IndiscreteTopology TopologyByExample.FiniteErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ factDAVUEITCKDNY (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factOU6QSPABHSER : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogicVRXQJ3DJSTRX _ _ _ _ factMNBQEYNCISEJ factCPCYOJ55LJNT factISY6MUSB6UAT (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factAT243JXJ5H5D : ¬(LocallyCompactSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ factOU6QSPABHSER (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factW42KB4X7ELN7 : ¬(LocallyConnectedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factCPCYOJ55LJNT factMNBQEYNCISEJ factISY6MUSB6UAT (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factVI3LFU344JB5 : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogicRPXJ56LLA5CL _ _ _ _ factUND4GOQCTVO5 factDCXJMQBQF64A factW42KB4X7ELN7 (fun _ _ _ ↦ «conditional_rule.locally-orderable-regular-connected-implies-locally-connected» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factN2JQFRTBR73E : ParacompactSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ factWGID6LRKIJ5R (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factYME3NO4UWCL4 : NormalSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factN2JQFRTBR73E factMNBQEYNCISEJ (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factXH76HORJJVBB : TopologyByExample.PunctiformSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogicILAKSUV5ZV37 _ _ _ factMNBQEYNCISEJ factCPCYOJ55LJNT (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factCWRGVNO6YHIO : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogicVWKSLQRFF7X5 _ _ _ _ _ factDCXJMQBQF64A factMNBQEYNCISEJ factXH76HORJJVBB factISY6MUSB6UAT (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)) (h4 := h4))
theorem factYAPQOUBTY2EC : ¬(TopologyByExample.UltranormalSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factDCXJMQBQF64A factDAVUEITCKDNY (fun _ _ ↦ «conditional_rule.connected-ultranormal-implies-ultraconnected» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factPGTW7FUHVHIN : ¬(TopologyByExample.ScatteredSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic2VY7WH4Z3PC5 _ _ _ _ factN2JQFRTBR73E factMNBQEYNCISEJ factYAPQOUBTY2EC (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-ultranormal» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact66KNXGPLYJV6 : ¬(ZeroDimensionalSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factDCXJMQBQF64A fact6CABLBXCGJRQ (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factO5NCFLJJIQSD : ¬(SigmaCompactSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogicW22LHGFPTENF _ _ _ _ _ factUND4GOQCTVO5 factMGRHLIELULC5 factXH76HORJJVBB fact66KNXGPLYJV6 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factASDU3EXRFYQA : ¬(TotallyDisconnectedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factDCXJMQBQF64A factISY6MUSB6UAT (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factX6PWE6IA6AF2 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factCPCYOJ55LJNT factMNBQEYNCISEJ (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem fact2SZPQIRKX6WT : ¬(TotallySeparatedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factASDU3EXRFYQA (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factF7ZVWSSOD6A3 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factYME3NO4UWCL4 factYDDB7TX3EMPY (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)))
theorem factLVJBCTU7ZSYT : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem factNU54JUMEUMW7 : ¬(Subsingleton unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factLVJBCTU7ZSYT (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem factWF6WNIWGVHHN : ¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval)) :=
  propLogicQVVFWS6YJUX6 _ _ factNU54JUMEUMW7 («conditional_rule.countable-power-biconnected» (X := (unitInterval)))
theorem factBEM2OIU6CQCM : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact4WUNBJAIIFDP : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem factEL2EPMZAK7SA : CompactSpace (ℕ → unitInterval) :=
  propLogic4PMWLDHUWOJX _ _ fact4WUNBJAIIFDP («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem factKUOPZWI4E7GA : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
theorem fact3J46DJHMDNEY : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factDRIPGJVWVZKG : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval := by
  first
  | infer_instance
  |
    have h1041 : (ContractibleSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologicalSpace.IsCompletelyMetrizableSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1 h2
      let : ContractibleSpace unitInterval := h1
      first
      | exact («conditional_rule.contractible-linearly-orderable-implies-completely-metrizable» (X := X) (h2 := h2) : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval)
      | exact («conditional_rule.contractible-linearly-orderable-implies-completely-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval)
    have h1040 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval := propLogicNA4FZDH3CX7X (TopologicalSpace.IsCompletelyMetrizableSpace unitInterval) (ContractibleSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) factKUOPZWI4E7GA fact3J46DJHMDNEY h1041
    exact h1040
theorem factOZOYN7CDL3EK : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic4PMWLDHUWOJX _ _ factDRIPGJVWVZKG («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem factIVXFGWZB3ELY : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem factS4LGU2DRFLIA : PreconnectedSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factIVXFGWZB3ELY (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact2E4V3OQD5BVD : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic4PMWLDHUWOJX _ _ factS4LGU2DRFLIA («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem factQDNSNCMMQRPX : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem factGR4MK4YAUWN7 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
theorem factPWAVRZOKONXE : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem factSS6P6ERTSIAR : T2Space unitInterval :=
  propLogic2ONNXVYZFURY _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem factDNN4XBDOGLKJ : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem factJ5UVTUZT4RFM : LocallyPathConnectedSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factDNN4XBDOGLKJ (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem factUN2MJVDYFL6M : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact2ITWKRYHGREN : ¬(DiscreteTopology unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factUN2MJVDYFL6M (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact7IVDMND56V3Z : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factJ5UVTUZT4RFM fact2ITWKRYHGREN (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem factO2N2KQGDDZQF : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogicWCWUF5FBZ7WC _ _ _ _ _ factSS6P6ERTSIAR fact7IVDMND56V3Z («conditional_rule.countable-power-closed-arc-dimension» (X := (unitInterval)))
theorem factF3W4W6S3WKGI : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogicWSOL3WWAK5UO _ _ _ _ _ factSS6P6ERTSIAR fact7IVDMND56V3Z («conditional_rule.countable-power-closed-arc-dimension» (X := (unitInterval)))
theorem factIYGJA6MDKTFW : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogicHSOW4744KAQM _ _ factF3W4W6S3WKGI (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem factYWXVSCYXAMHD : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogicQVVFWS6YJUX6 _ _ factNU54JUMEUMW7 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact5RKWKV5355FK : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem factTJBMSXPZJS33 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem factW66JCCXZ4NXA : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factDNN4XBDOGLKJ fact2ITWKRYHGREN (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
theorem factD4TXN4YTBWLV : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factW66JCCXZ4NXA (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
theorem factJUNXRTOEJZ5H : ¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval)) :=
  propLogicIBBLHP4BUOTA _ _ _ factD4TXN4YTBWLV («conditional_rule.countable-power-has-dispersion-point» (X := (unitInterval)))
theorem factZ3XDUFZQXJA7 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic2ONNXVYZFURY _ _ factBEM2OIU6CQCM (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem factP3LUBKOVAP6F : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic7P4VMALEVM6E _ _ _ factZ3XDUFZQXJA7 factYWXVSCYXAMHD (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact4CGH4JKYOKJ2 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact6JIIX4VPO64F : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact2EQETW5VIBJO : LocallyCompactSpace unitInterval :=
  propLogicIRMZMUXRMMDI _ _ _ fact6JIIX4VPO64F fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem factARPEQTBSRJEB : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogicSKMTQBF5QEOJ _ _ _ fact2EQETW5VIBJO fact4WUNBJAIIFDP («conditional_rule.countable-power-locally-compact» (X := (unitInterval)))
theorem factMXZWGAOPM7Z6 : LocallyConnectedSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ fact6JIIX4VPO64F (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem factNQDZCFWX5QJK : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogicSKMTQBF5QEOJ _ _ _ factMXZWGAOPM7Z6 factS4LGU2DRFLIA («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem factZUWJIQY3SYHL : ¬(TopologyByExample.LocallyOrderableSpace (ℕ → unitInterval)) := TopologyByExample.LocalOrder.hilbertCube
theorem factOIEFSBJ7OE5E : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogicLDO37SWA2XSL _ _ fact4WUNBJAIIFDP («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAMBQH76BDV23 : Nonempty (ℕ → unitInterval) := by
  have h1084 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h1084
theorem factQ5ECNQGK56BM : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  have _h1085 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  propLogic27A7SAUGIGCQ _ _ factOIEFSBJ7OE5E (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → unitInterval)))
theorem factNUJAZKMKE3X3 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem factAFQNB75WNNXD : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factNUJAZKMKE3X3 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem factU5W7F2OCOP5P : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic4PMWLDHUWOJX _ _ factAFQNB75WNNXD («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact525DNL55A5AQ : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem factF7PKZBPFNEF5 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogicAHLBXSEGHYIE _ _ fact525DNL55A5AQ («conditional_rule.countable-power-punctiform-reflection» (X := (unitInterval)))
theorem fact72APRJYHN4C3 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem factJ36ZVPYVQGZI : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogicQVVFWS6YJUX6 _ _ factNU54JUMEUMW7 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem factCXLT2KSOIZ5H : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem factMKMWRJW6O4OG : SecondCountableTopology unitInterval :=
  propLogic2ONNXVYZFURY _ _ factCXLT2KSOIZ5H (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem factS5GX4FV7JWLI : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic4PMWLDHUWOJX _ _ factMKMWRJW6O4OG («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem factT7JRU7IEPCOS : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic4SX2UIMPHRR6 _ _ factUN2MJVDYFL6M (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem factJXJGZP5NLAMX : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic4PMWLDHUWOJX _ _ factT7JRU7IEPCOS («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem factYRAJRO6SDM3F : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogicLDO37SWA2XSL _ _ fact4WUNBJAIIFDP («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem factUXJ7D6G5HHIW : T2Space (ℕ → unitInterval) :=
  propLogic4PMWLDHUWOJX _ _ factSS6P6ERTSIAR («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem factV37E7SMVNWYK : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ fact525DNL55A5AQ (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact2KPDKFJQFP3S : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogicNKU4AAMQSKQG _ _ factV37E7SMVNWYK («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem factF3RVZ2P4MIDJ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogicNKU4AAMQSKQG _ _ fact7IVDMND56V3Z («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem factE2CNKZ7YCZ4Q : ¬(TotallySeparatedSpace unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factV37E7SMVNWYK (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem factQI3NFMB45YZB : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogicNKU4AAMQSKQG _ _ factE2CNKZ7YCZ4Q («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem factJLYLL7HX5NB5 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem factKQXR42J3PX3L : TopologyByExample.LocalHomotopy.WeakContractible (unitInterval) :=
  propLogic2ONNXVYZFURY _ _ factKUOPZWI4E7GA (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (unitInterval)))
theorem factEMRU5SGVZJPA : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact62JPNCBVRHQM : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogicHXGCY2TARWSJ _ _ _ factKQXR42J3PX3L factEMRU5SGVZJPA (fun h1 _ ↦ «conditional_rule.weakly-contractible-zero-dimensional-implies-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem factKA4WW5HVOKBN : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogicNKU4AAMQSKQG _ _ fact62JPNCBVRHQM («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact6QALYVFFZBPI : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem factZRSE3H57TZ2K : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2ONNXVYZFURY _ _ fact6QALYVFFZBPI (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem factIMU7MSQPBCLV : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2ONNXVYZFURY _ _ factZRSE3H57TZ2K (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem factCFP3H2CE4RV7 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogicOVQ5B3QYRHE2 _ _ factIMU7MSQPBCLV (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem factDFLXRORPN6G7 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_countableDimensional
theorem factUFQLOPNHA7T2 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
theorem factHIN4SHMQZFOX : ¬(DiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogicHSOW4744KAQM _ _ factUFQLOPNHA7T2 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem factZNDV625VWTK2 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
theorem factMHW7TSDRPKK3 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_nowhereLocallyCompact
theorem factLIL2HYB5KA52 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic2LID34P6SCUI _ _ factMHW7TSDRPKK3 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem factEXBBTR3MEI5D : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem factPXQGS5XOLADR : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2ONNXVYZFURY _ _ factEXBBTR3MEI5D (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem factNDFQ6DZMFJTG : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogicOVQ5B3QYRHE2 _ _ factPXQGS5XOLADR (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem factJ2ASWCQ643KO : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factPXQGS5XOLADR factHIN4SHMQZFOX (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem factDUVGR3ORX5GR : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogicHSOW4744KAQM _ _ factJ2ASWCQ643KO (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem factGFWPRTPLKDPA : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem factGXI33XMOHIRK : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2ONNXVYZFURY _ _ factGFWPRTPLKDPA (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem factBU7PLKDXPHI5 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factGFWPRTPLKDPA factCFP3H2CE4RV7 factDFLXRORPN6G7 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem factEHWMIKPMBQIR : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact25QZXQXUS6KN : Countable TopologyByExample.MetricFan := inferInstance
theorem factTRNJINOARUN7 : Cardinal.mk TopologyByExample.MetricFan < Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ fact25QZXQXUS6KN (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.MetricFan)))
theorem fact67LASIFB6W6A : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem factDAFX44QMVXGW : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogicHSOW4744KAQM _ _ fact67LASIFB6W6A (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem factOZFMTKGZF4FC : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factEHWMIKPMBQIR (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem factKVG7BRSLOABO : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem factXPC5LIWDRTCY : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogicZ5QG5UVBVFQI _ _ _ factOZFMTKGZF4FC factKVG7BRSLOABO (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem factVN5MVCBBP3P7 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factEHWMIKPMBQIR (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem factL7AHZSNTBIIR : TopologyByExample.UltraparacompactSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factEHWMIKPMBQIR (fun _ ↦ «conditional_rule.almost-discrete-implies-ultraparacompact» (X := (TopologyByExample.MetricFan)))
theorem factWGWYQHRDPHBN : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.MetricFan) :=
  propLogicPO62FX7M2V75 _ _ _ factL7AHZSNTBIIR fact67LASIFB6W6A (fun _ _ ↦ «conditional_rule.strongly-connected-ultraparacompact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem factJSGWVU66YKFZ : ¬(PreconnectedSpace TopologyByExample.MetricFan) :=
  propLogicPO62FX7M2V75 _ _ _ fact25QZXQXUS6KN factWGWYQHRDPHBN (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.MetricFan)))
theorem factI7SISAFIDX6O : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ fact25QZXQXUS6KN (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem factJLNADLPJT7CS : NormalSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factVN5MVCBBP3P7 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MetricFan)))
theorem factYERTJNEIJGB4 : TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan :=
  propLogicILAKSUV5ZV37 _ _ _ factJLNADLPJT7CS factTRNJINOARUN7 (fun _ h2 ↦ «conditional_rule.normal-less-than-continuum-implies-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (h2 := h2))
theorem fact7WSWFO65MDNI : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogicHSOW4744KAQM _ _ fact67LASIFB6W6A (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem factNHGWKSTLIPPG : TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factYERTJNEIJGB4 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem factSM6BC5PL2N4H : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogicOVQ5B3QYRHE2 _ _ factKVG7BRSLOABO (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact37TYQDKZ77HZ : TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ fact25QZXQXUS6KN (fun _ ↦ «conditional_rule.countable-implies-omega-rothberger» (X := (TopologyByExample.MetricFan)))
theorem factEIAAW5CQI56B : ¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan) :=
  propLogicPO62FX7M2V75 _ _ _ fact37TYQDKZ77HZ factWGWYQHRDPHBN (fun _ h2 ↦ «conditional_rule.fixed-point-property-omega-rothberger-implies-strongly-connected» (X := (TopologyByExample.MetricFan)) (h2 := h2))
theorem factMUO7PTUAENDV : TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ fact25QZXQXUS6KN (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.MetricFan)))
theorem factJWS25PER4B6G : TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan := TopologyByExample.PolishSpaces.metricFan_hasIsolatedPoint
theorem factTVLOJC6BEBBY : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem factUCKLWCRCGM3D : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem factMIBE3QEPH26X : ParacompactSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factKVG7BRSLOABO (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.MetricFan)))
theorem factAGONW4SMB4EJ : ¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_rigid
theorem factA3NIYJQFF5WV : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogicVXPYTCAQVOBL _ _ _ fact25QZXQXUS6KN factSM6BC5PL2N4H (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem factEOYQG2JCZF6E : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ fact25QZXQXUS6KN (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact7WPSLWB3CGTB : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ fact25QZXQXUS6KN (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem factRNFY5DU2ME4R : T2Space TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factKVG7BRSLOABO (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem factXHQWLYAEVSPG : T1Space TopologyByExample.MetricFan :=
  propLogicOVQ5B3QYRHE2 _ _ factRNFY5DU2ME4R (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem factNOND76Q2SXA5 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogicVXPYTCAQVOBL _ _ _ factOZFMTKGZF4FC factXHQWLYAEVSPG (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem factMT3BYO5IL56M : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogicIRMZMUXRMMDI _ _ _ factRNFY5DU2ME4R factTRNJINOARUN7 (fun _ h2 ↦ «conditional_rule.t2-cardinality-less-than-c-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (h2 := h2))
theorem factBIPV5T6VEQZ6 : TopologyByExample.UltranormalSpace TopologyByExample.MetricFan :=
  propLogicDPJCKFJ5PK3S _ _ _ _ factMIBE3QEPH26X factRNFY5DU2ME4R factOZFMTKGZF4FC (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-ultranormal» (X := (TopologyByExample.MetricFan)))
theorem factTPZJPXF2GM35 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factBIPV5T6VEQZ6 (fun _ ↦ «conditional_rule.ultranormal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)))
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
theorem factNVYIPQICL32K : Countable (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factHOXYCXMPGV2K («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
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
theorem factP72PPWU4RBKB : T1Space (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factJLP57V5TYRIU («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem factRFFNQI3PJKMM : ¬ IsMeagre (Set.univ : Set (OnePoint (ℕ))) :=
  propLogicQM2ZADIZB74N _ _ factAHSVUTKSGPLY («conditional_rule.one-point-compactification-second-category» (X := (ℕ)))
theorem factH77ULC77DMHQ : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogicDNML6GFQF5Z4 _ _ _ _ factNVYIPQICL32K factP72PPWU4RBKB factRFFNQI3PJKMM (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (OnePoint (ℕ))) (h3 := h3))
theorem factAAAXFOPGVBET : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogicNWOGHX4ZCO42 _ _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW factQCVMVQCGXYVL («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factLOMBIWWD4ENB : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1232 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h1231 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic6UEUJWFMZNZJ (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) factHOXYCXMPGV2K factRSWT63ZE73VV h1232
    exact h1231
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
theorem factGXUHF4DRHWDN : NormalSpace (OnePoint (ℕ)) :=
  propLogicXNMFIWURJSDA _ _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem factJH233TVO7HYH : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogicHQO2MM37OGWX _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact2NOGPH557VSM : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents ((OnePoint (ℕ)))) :=
  propLogic7P4VMALEVM6E _ _ _ factTLHBEMTC7YVR factPN2FTHQXD7NN (fun _ h2 ↦ «conditional_rule.totally-path-disconnected-open-path-components-implies-discrete» (X := (OnePoint (ℕ))) (h2 := h2))
theorem factMFLQE2HNUPBX : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factJY2G4VY62ZXB («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem factARFJEBTB6GZC : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogicVXPYTCAQVOBL _ _ _ factMFLQE2HNUPBX factP72PPWU4RBKB (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem factNKLMP4BJLK7Z : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factARFJEBTB6GZC (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem factSYRQ2SVY3MWV : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogicFMFBO3QBI4TO _ _ factRHOQJCC7R4IO («conditional_rule.one-point-compactification-rigid» (X := (ℕ)))
theorem factYVTRC3FWFYOI : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ factIGRGQUIEWV2Y (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact233J6M3KDARZ : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factDA5EWWZ2Q4L7 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem factA3X2JY4JT74H : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ factTLLITFECCQSB (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem factKRYLONAQNAJ5 : T0Space (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ fact653MRF5ZY6ZJ («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem factGFJEFCLCHGM3 : T2Space (OnePoint (ℕ)) :=
  propLogicEKXBWKHCEO2D _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem factYXF56QD6F3VE : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogicILAKSUV5ZV37 _ _ _ factMKPW5XQMTYOX factKRYLONAQNAJ5 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem factYXYGYFNYPN64 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogicV6SBFFCWOE6F _ _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW factZSJIJK5E2GUL («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact4WSYKLXBZIHL : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem factXKGAJDMB4VGW : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ fact4WSYKLXBZIHL (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factBOUAPUXFDJCB : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem factPVIOK2PCUB2S : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem factOPB4EI3TOZ66 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem factDE4FV4DAZ443 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factOPB4EI3TOZ66 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factOWQD2UW4V7ER : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factDE4FV4DAZ443 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factKBFQWTC7Y2IS : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact3NJMOD33LRSJ : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factKBFQWTC7Y2IS (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factUOF42N37FY5Z : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionNTKKHZOR5DM6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h1281 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h1281
theorem factA32YXRXOM3BS : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h1282 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicBTI3WTX5LYSO _ _ factUOF42N37FY5Z (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factIOEO3TVNVT5J : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicVDM227JSYIR7 _ _ _ _ fact4WSYKLXBZIHL fact3NJMOD33LRSJ factA32YXRXOM3BS (fun _ _ _ ↦ «conditional_rule.cdh-rigid-separable-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factBXD3CQ22MYYF : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factKBFQWTC7Y2IS (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factVYSCROMUNY7X : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem factMOCE3NJAXYTV : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factVYSCROMUNY7X (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factE6FUZGPZFESN : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogicB6XQEAJICZUX _ _ _ factBXD3CQ22MYYF factMOCE3NJAXYTV (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factS64TRGGBJP6S : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factPVIOK2PCUB2S (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factVR2P2ZMASHTJ : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factS64TRGGBJP6S (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factGA2W32FWTYA4 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem factUQ752RRYFBVT : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factGA2W32FWTYA4 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factTRULF2ZH6VJU : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
theorem fact44LDGT4JP3X7 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factE6FUZGPZFESN factVR2P2ZMASHTJ factUQ752RRYFBVT factTRULF2ZH6VJU (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factM27MUY4A7XQX : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ fact44LDGT4JP3X7 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factBVOGPWDKN62W : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factM27MUY4A7XQX factKBFQWTC7Y2IS factVR2P2ZMASHTJ (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factJUEEDXPLXSWP : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factLTJYJWAOQKXH : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h1305 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h1304 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) factKBFQWTC7Y2IS factJUEEDXPLXSWP h1305
  exact h1304
theorem factKQ7V5K6DEPVM : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogicHSOW4744KAQM _ _ factLTJYJWAOQKXH (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factDT3LUYZLND3I : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ factBOUAPUXFDJCB (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factATVEAUPQCQXY : ¬(TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4UB2S7LKD7V7 _ _ _ factKBFQWTC7Y2IS factJUEEDXPLXSWP (fun _ _ ↦ «conditional_rule.go-space-second-countable-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factP4GEKBKPIQH4 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem factTYWT5F53IZ2E : ParacompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factS64TRGGBJP6S (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factKP3F4EYLRPYF : NormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogicNA4FZDH3CX7X _ _ _ factTYWT5F53IZ2E factGA2W32FWTYA4 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factDHMRKGDYTXMA : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicCEAWPNL42FWE _ _ _ factDE4FV4DAZ443 factA32YXRXOM3BS (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factMD4H4PJVTGBX : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicHSOW4744KAQM _ _ factDHMRKGDYTXMA (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factUFX554VZWR46 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicRPXJ56LLA5CL _ _ _ _ factUQ752RRYFBVT factXKGAJDMB4VGW factDT3LUYZLND3I (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factJHYHD4ZN2KDD : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.OpenRigidDendrite) :=
  propLogic2ONNXVYZFURY _ _ factOPB4EI3TOZ66 (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factU3RVIWOTOW3R : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4UB2S7LKD7V7 _ _ _ factJHYHD4ZN2KDD factATVEAUPQCQXY (fun _ h2 ↦ «conditional_rule.totally-disconnected-weakly-contractible-implies-go-space» (X := (TopologyByExample.OpenRigidDendrite)) (h2 := h2))
theorem factY42TUINYXXL3 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ factU3RVIWOTOW3R (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factVUJMG3N4YNPN : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogicIRMZMUXRMMDI _ _ _ factKP3F4EYLRPYF factM27MUY4A7XQX (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factJEBD6GUYW6AQ : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicUUQU4HMOJRAE _ _ _ _ factKBFQWTC7Y2IS factUQ752RRYFBVT factJUEEDXPLXSWP (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factSJIAR5TQODOH : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factF3TXXHE7LFMZ fact2TC6EJBQUBTF (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem factUASZ7O7II5JX : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factZDS34OKY6BV2 factLKU56JW3M7VW (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem factMXSPFSYQVGWX : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicQESWQQTIZVGB _ _ _ _ _ _ _ _ factD66FVHDWD7OV factGEQMZFXENIYF factQYXZBQYYA5PO factKVJTNGSLP4CB («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem factLCWV7TFFJW4C : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1338 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1339 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicYVBQRYXDBRBZ _ _ _ factYFH4NIZ2WQP3 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem factBXRNJ6674D2X : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicVK7VGPMDJUC4 _ _ _ _ _ _ _ _ factD66FVHDWD7OV factGEQMZFXENIYF factQYXZBQYYA5PO factJK32BAIFUFZJ («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem factBCNCWBXL2ZEJ : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  propLogicHFT7VIK6DIKV _ _ _ factI4CIH7HY653J factZ5UWYR3SIGEA («conditional_rule.product-not-has-countable-dispersion-set-left» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem factP2YDE3D6AI2Y : NormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicPMY47UV3FY42 _ _ _ _ _ _ _ _ _ _ _ factD66FVHDWD7OV factXV67EOTIOSKM factBT7MKTLRPNFQ fact2DYDEHNRKHO4 factULKRCWADOXGS («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem factTQBRA5475KYZ : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1348 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1349 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicYVBQRYXDBRBZ _ _ _ factEZSX6IJH7QXB («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem factPKAMQTGO2AYN : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1352 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1353 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic6LDRQV7FJAA5 _ _ _ factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem factWHGOCHSCTOPR : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factBT7MKTLRPNFQ fact6NLSTDJXRVRT (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact6KLGKMT6W7RE : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factK6ZP6FDQYJS2 factRAFJHQKEUDSR (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact7H4LJURTY7OG : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factH2QKYGLQH4PR factLKYMJGTJ3BH2 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact5V67AURSBOQR : ¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1362 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1363 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicEORSNBC7IGRK _ _ _ factZ5UWYR3SIGEA («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem factPDWEVWCFDQNH : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1366 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1367 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicEORSNBC7IGRK _ _ _ fact4DEJJBYF3GYA («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem factSK7DPXAE2V2H : ¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1370 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1371 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicEORSNBC7IGRK _ _ _ fact4UW7C6AQJIKL («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem factSHKVWXFFGCNI : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogicIRMZMUXRMMDI _ _ _ factP2YDE3D6AI2Y factBXRNJ6674D2X (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
theorem factM7L2FK22O2MD : ¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1376 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1377 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicEORSNBC7IGRK _ _ _ factQS6AUBSVE5MO («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact3G5X7SHKJ2SD : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1380 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1381 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicEORSNBC7IGRK _ _ _ factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factDHIEE6Z24UTN : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factF3TXXHE7LFMZ factAYT723KE6FN7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factI2OKNEOPM4JS : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have _h1386 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicO42LYDPA36XR _ _ _ factRSWT63ZE73VV factKSLWHEGVZ7VW («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factKQUKIKJXHUD7 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicVEBSKBEKPPNU _ _ _ _ _ factVDT2UMRDJT5N factRSWT63ZE73VV («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factKWLNQWTXZMUU : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factZDS34OKY6BV2 factVHFYU5U3RL45 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factTRZOVMLUAPIR : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicSPIDRE3GIRWV _ _ _ _ _ factD66FVHDWD7OV factAXLUVNBQBBT5 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factDWESPWWKZHSU : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factGEQMZFXENIYF factBDRKDOJASCVW (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact2DBZUBWZTTWJ : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ factTRZOVMLUAPIR factDWESPWWKZHSU (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
theorem factCEGEIJM4KEDV : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have _h1399 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMFBO3QBI4TO _ _ factM6MNJHGZ2VKI («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factOLUPXXK5LMIY : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ fact2DBZUBWZTTWJ (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem factX7RQICGJANWX : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact3U4CR55TYHCD («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factE3LP2B6PM57H : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factTTOL2UZI6OBG factD6VHW4RVWGLK (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factNBY4KUKO3JP4 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1408 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1409 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6LDRQV7FJAA5 _ _ _ factZ66TQWN3CUB6 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factMAALP3RX3G2Q : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogicSDYYPOFVIXUN _ _ _ fact3AJ6HM64QSIP factDT647Q4HHE2V («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factP2I7J455T5AA : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1414 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1415 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicAQEP42RROULG _ _ _ factSQAA5WZHYY7Z («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factQ7TDSWSLYPSY : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1418 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1419 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6LDRQV7FJAA5 _ _ _ factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact62JSLGRCZCB7 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factBT7MKTLRPNFQ factQKYQHGSQS6WJ (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factCXCBKLNCSJU5 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factK6ZP6FDQYJS2 factDA5EWWZ2Q4L7 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factRLTR7JEXYFPC : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factH2QKYGLQH4PR factSEID3ZHK6EUD (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factYMNPQ3AVDKK4 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factY4JKAKQJQ4AV factUVHLNSEAZAAW (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem factDOMPOONA24JR : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic7TZYYRTXJ2KD _ _ _ _ fact62JSLGRCZCB7 factI2OKNEOPM4JS factKWLNQWTXZMUU (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionHVMGW7HRRZW2 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h1433 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h1433
theorem factGVDG54M2HSBO : ¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1432 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1434 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicAQEP42RROULG _ _ _ factWF6WNIWGVHHN («conditional_rule.product-biconnected-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factFKZMRLUROMFB : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem factRJVTSSNZHFCN : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogicHSOW4744KAQM _ _ factFKZMRLUROMFB (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem factTMA5YXBVYUJZ : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1439 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1440 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicEORSNBC7IGRK _ _ _ factRJVTSSNZHFCN («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factZMDOVVQSZ3CC : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem factIIKCK2F3BDKF : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factOZOYN7CDL3EK factZMDOVVQSZ3CC (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factEEPIMFCRVJXS : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact526JNMM4QRA7 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogicOVQ5B3QYRHE2 _ _ factEEPIMFCRVJXS (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem factSJLG26TS5YOE : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact2E4V3OQD5BVD fact526JNMM4QRA7 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factOVNQRITPS376 : ContractibleSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
theorem factILXVSJHL4WWW : ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogicWZFWVUAVDWQS _ _ _ factQDNSNCMMQRPX factOVNQRITPS376 («conditional_rule.product-contractible» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factHPGBIBNDS6MO : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1451 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1452 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicAQEP42RROULG _ _ _ factO2N2KQGDDZQF («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factNW5OFE5Z7ZJJ : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1455 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1456 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicAQEP42RROULG _ _ _ factIYGJA6MDKTFW («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factKOYWHMN6GSDX : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1459 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicFMFBO3QBI4TO _ _ factYWXVSCYXAMHD («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factQU5ZUGJNG37S : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem factSLZTVVSYBITW : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2ONNXVYZFURY _ _ factQU5ZUGJNG37S (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem factSYKP65UA33FC : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogicHSOW4744KAQM _ _ factFKZMRLUROMFB (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem factTZNJFNT7F7TV : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factSLZTVVSYBITW factSYKP65UA33FC (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact36IBAYFO5PIT : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1468 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1469 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogic7W43GSPUHTQD _ _ _ factF3RVZ2P4MIDJ factTZNJFNT7F7TV («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factIN2RS5PTNDN7 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1472 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1473 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicAQEP42RROULG _ _ _ factF3W4W6S3WKGI («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factZW3FE5AY5TKC : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem factPBVP5XFRIUH6 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogicYVBQRYXDBRBZ _ _ _ factZW3FE5AY5TKC («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factSBHXNWAZXRRZ : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1478 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1479 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicAQEP42RROULG _ _ _ factTJBMSXPZJS33 («conditional_rule.product-has-countable-dispersion-set-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact3S6JZTEVQ45Y : ¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogicAQEP42RROULG _ _ _ factJUNXRTOEJZ5H («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factH2FC6XN6EVXY : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factP3LUBKOVAP6F («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factMX3ZUIDF2KM2 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem factEIJ2DJ74UAWH : ¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1486 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1487 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicYVBQRYXDBRBZ _ _ _ factMX3ZUIDF2KM2 («conditional_rule.product-locally-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factFNHJBOSI7ZSB : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogicOVQ5B3QYRHE2 _ _ factSLZTVVSYBITW (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact3YASZ362B6MH : LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factNQDZCFWX5QJK factFNHJBOSI7ZSB (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factBDMEZ25ALTAI : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem factFVXMEBFS2ICB : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogicSDYYPOFVIXUN _ _ _ factQ5ECNQGK56BM factBDMEZ25ALTAI («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factT7BX5CTGDLA4 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factU5W7F2OCOP5P factEEPIMFCRVJXS (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factRCKFLFLUHYJY : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1498 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1499 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicAQEP42RROULG _ _ _ factF7PKZBPFNEF5 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factKJM6VXANJZGI : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1502 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1503 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicAQEP42RROULG _ _ _ fact72APRJYHN4C3 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factVKMTDPX37K2W : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1506 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1507 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogic6LDRQV7FJAA5 _ _ _ factJ36ZVPYVQGZI («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact66ZJJ2UO7JFP : TopologyByExample.EuclideanEmbeddable TopologyByExample.RationalTangentDisc := TopologyByExample.EuclideanEmbeddable.rationalTangent
theorem factBO3QIG6P7HFA : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic2ONNXVYZFURY _ _ fact66ZJJ2UO7JFP (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem factIYIDMNLJPXLY : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factS5GX4FV7JWLI factBO3QIG6P7HFA (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact34O3UBGQ6OB5 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem factRTCWSLZF2LIL : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic4SX2UIMPHRR6 _ _ fact34O3UBGQ6OB5 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact6DTYSPBH7H5Q : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factJXJGZP5NLAMX factRTCWSLZF2LIL (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factHNUYFAOXK2NX : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact5WNBKGRVZXCZ : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factYRAJRO6SDM3F factHNUYFAOXK2NX (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factAYPJRH3VPMVS : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic2ONNXVYZFURY _ _ factZMDOVVQSZ3CC (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact3AYRRJ7BMCJE : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic2ONNXVYZFURY _ _ factAYPJRH3VPMVS (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem factSG6OVWARWEIJ : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factUXJ7D6G5HHIW fact3AYRRJ7BMCJE (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact4PWAS33EEYIX : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1526 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1527 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogic6LDRQV7FJAA5 _ _ _ fact2KPDKFJQFP3S («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factILCBUHKY26W5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1530 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1531 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogic6LDRQV7FJAA5 _ _ _ factF3RVZ2P4MIDJ («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factA3KCLEELXOGX : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1534 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1535 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogic6LDRQV7FJAA5 _ _ _ factQI3NFMB45YZB («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factSWZU4OHN2FJX : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1538 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1539 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicAQEP42RROULG _ _ _ factJLYLL7HX5NB5 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factXVWYKYBW2HVL : ¬(WeaklyLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1542 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1543 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicEORSNBC7IGRK _ _ _ factFKZMRLUROMFB («conditional_rule.product-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem factDK4KPX7NILBM : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1546 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h1547 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogic6LDRQV7FJAA5 _ _ _ factKA4WW5HVOKBN («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionBAT5KXUJWGJF : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := by
  have h1551 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  let : Nonempty (ℕ → unitInterval) := h1551
  have h1552 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  let : Nonempty TopologyByExample.RationalTangentDisc := h1552
  have h1550 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  exact h1550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionWDZH25TRUVHH : Nonempty (Circle × Circle) := by
  have h1555 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h1555
  have h1556 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h1556
  have h1554 : Nonempty (Circle × Circle) := inferInstance
  exact h1554
theorem factOIBIUUVWZ372 : ¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) :=
  have _h1553 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h1557 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6X4LPGK4BAIJ _ _ _ factTMA5YXBVYUJZ («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem factMKHSQ2OZ3IVM : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factKXM4P5V2OUKI factKXM4P5V2OUKI (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Circle)))
theorem factIMU35B2X7ZYL : TopologicalSpace.IsCompletelyMetrizableSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ factIIKCK2F3BDKF factMKHSQ2OZ3IVM (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem factSWBRHVHWIERI : PreconnectedSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ fact7IOEVKABKI3D fact7IOEVKABKI3D (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Circle)))
theorem factBYRSJ6YBSB6D : PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ factSJLG26TS5YOE factSWBRHVHWIERI (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem factEBXGUNOK5DCE : ¬(ContractibleSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_contractible
theorem factSZAPN3MSKSXZ : ¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) :=
  propLogicFV2LFWBCLOWO _ _ _ factEBXGUNOK5DCE («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem factPPEJT6E4V2HC : ¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) :=
  have _h1570 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h1571 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicNACS6WE5I6RT _ _ _ factHPGBIBNDS6MO («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem fact5BHZT4ZCCLQR : ¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) :=
  have _h1574 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h1575 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicNACS6WE5I6RT _ _ _ factNW5OFE5Z7ZJJ («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem factZER6KSD3R7NU : ¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) :=
  have _h1578 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFMFBO3QBI4TO _ _ factKOYWHMN6GSDX («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem fact227TS2RO7D2Q : ¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) :=
  have _h1581 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h1582 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicNACS6WE5I6RT _ _ _ factIN2RS5PTNDN7 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem fact2GPUMCAZFHUL : ¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) :=
  propLogicNACS6WE5I6RT _ _ _ factPBVP5XFRIUH6 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem fact27W5PXMBIZSC : ¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) :=
  have _h1587 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h1588 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicNACS6WE5I6RT _ _ _ factSBHXNWAZXRRZ («conditional_rule.product-has-countable-dispersion-set-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem factC6KVY2SGA352 : ¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) :=
  have _h1591 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h1592 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicNACS6WE5I6RT _ _ _ factEIJ2DJ74UAWH («conditional_rule.product-locally-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem factGHHY6IK7K7G6 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle)) :=
  propLogicUJMSL3HGKMLX _ _ factK6VRVHNZ5WVX factK6VRVHNZ5WVX («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Circle)))
theorem factVHFW3EPDSOZI : ¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) :=
  propLogicJZ4QQWTL2QRT _ _ _ factFVXMEBFS2ICB factGHHY6IK7K7G6 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem fact45DKGEAFGQIT : TopologyByExample.PathPreconnectedSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ fact4KY3B2TUSJY7 fact4KY3B2TUSJY7 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (Circle)))
theorem factQOM5D3VHHOEO : TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ factT7BX5CTGDLA4 fact45DKGEAFGQIT (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem factICPRX5JDM7UJ : SecondCountableTopology (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factZMIH2WLE7WN7 factZMIH2WLE7WN7 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
theorem factDF7VX7ZUBG7D : SecondCountableTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ factIYIDMNLJPXLY factICPRX5JDM7UJ (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem factJD2OTRVZU7KU : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factTGINRJEPPBZW factTGINRJEPPBZW (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
theorem factH7W2I2XDG5SL : TopologicalSpace.SeparableSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ fact6DTYSPBH7H5Q factJD2OTRVZU7KU (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem factENI5RDGW3OUF : SigmaCompactSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factTEVRI4M5X6D6 factTEVRI4M5X6D6 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem factVGWCSCZ5QLU2 : SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ fact5WNBKGRVZXCZ factENI5RDGW3OUF (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem factDOUG2WRTL3ZT : T2Space (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factWAWTMTDH57HF factWAWTMTDH57HF (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact7F547BFODQ3M : T2Space (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ factSG6OVWARWEIJ factDOUG2WRTL3ZT (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem factUYYZHXSH64VT : ¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) :=
  have _h1619 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h1620 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6X4LPGK4BAIJ _ _ _ factILCBUHKY26W5 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem factIEWBLJ5LCXNK : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) :=
  have _h1623 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h1624 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicNACS6WE5I6RT _ _ _ factSWZU4OHN2FJX («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem factTZYV23PJA2CW : ¬(WeaklyLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) :=
  have _h1627 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h1628 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6X4LPGK4BAIJ _ _ _ factXVWYKYBW2HVL («conditional_rule.product-weakly-locally-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
theorem fact6BABSPGCRHWY : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicNDFIW4KYMVYV _ _ _ factQTAAXH45RBMA factK6AOXD76NVIU (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factYALDKNKP4U2Y : ¬(ContractibleSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ fact6BABSPGCRHWY (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factBC3YZJRKJS7E : TopologyByExample.DimAtMostOneSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_dimAtMostOne
theorem fact6WIHPMQVVKFE : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factBC3YZJRKJS7E (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factF3NDL6KG3L52 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ fact6WIHPMQVVKFE fact2MRZEV6WOUVR factW4DFJAFFH6QC (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factJYLW2YF76HQW : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ factB5MH4FFS4CP4 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factJIVPLNBNMPM2 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem factW5VMAJSPKKDB : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factJIVPLNBNMPM2 factJYLW2YF76HQW (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factTSXWCPEO3XPI : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := by
  have h1643 : (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) → (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
  have h1642 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) factVRBLL2DX3FKH factB5MH4FFS4CP4 h1643
  exact h1642
theorem factLL7DIHWJQEQC : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicRPXJ56LLA5CL _ _ _ _ factW4DFJAFFH6QC factVRBLL2DX3FKH factB5MH4FFS4CP4 (fun _ _ _ ↦ «conditional_rule.locally-orderable-regular-connected-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factAJXA76RRHURO : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicB6XQEAJICZUX _ _ _ factPI2Q42V52REO factSV5XQVAVPYCR (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAGQAHKRT3GXR : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h1649 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h1649
theorem factJX6DY3I26D3G : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) :=
  have _h1650 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogic27A7SAUGIGCQ _ _ factTFTEAY4XJBH7 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factXYW7ENE3UKXA : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factPADHTZG5TW3M factF43IHOCOTB66 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factRCZ5SPYXZ3A3 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factPI2Q42V52REO (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factXBFVPIEDVFGX : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factAJXA76RRHURO fact6WIHPMQVVKFE (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factMVTGDX4P5YN5 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact7UVRA5FYM2GX : ¬(Countable TopologyByExample.RationalTangentDisc) :=
  propLogicHSOW4744KAQM _ _ factMVTGDX4P5YN5 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem factDZPNGJMGLCH4 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem factPSJR4VSVAZUK : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem factKCFVGGSSRM6R : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem factKBQPFHEY4ND3 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem factJUFVA7GJAA7E : T1Space TopologyByExample.RationalTangentDisc :=
  propLogicOVQ5B3QYRHE2 _ _ fact3AYRRJ7BMCJE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem factWP7FXXLWYIKD : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h1664 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicBTI3WTX5LYSO _ _ factZW3FE5AY5TKC (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem factFWZMXDXEEJ67 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ fact526JNMM4QRA7 factJUFVA7GJAA7E factWP7FXXLWYIKD (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem factPW6IGKTGWC7X : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
theorem factMU6LZ2FT7OST : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogicOVQ5B3QYRHE2 _ _ factHNUYFAOXK2NX (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem factJNNSZJP5XWPB : ParacompactSpace TopologyByExample.RationalTangentDisc :=
  propLogic2ONNXVYZFURY _ _ factAYPJRH3VPMVS (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RationalTangentDisc)))
theorem factNPXO3UYJA725 : NormalSpace TopologyByExample.RationalTangentDisc :=
  propLogicNA4FZDH3CX7X _ _ _ factJNNSZJP5XWPB fact3AYRRJ7BMCJE (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact3OKXSJJBENZ3 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogicHSOW4744KAQM _ _ factTZNJFNT7F7TV (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact77DK2KHT22JN : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem factHPVLAIN35LIB : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic7P4VMALEVM6E _ _ _ factBO3QIG6P7HFA fact7UVRA5FYM2GX (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem factECCVJXVBOJER : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogicBTI3WTX5LYSO _ _ factMVTGDX4P5YN5 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem factNODZFUVFPAAS : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogicBTI3WTX5LYSO _ _ factECCVJXVBOJER (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact7FAW6DORYLAG : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogicIRMZMUXRMMDI _ _ _ factNPXO3UYJA725 factKBQPFHEY4ND3 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem factRJ7DZ2GFN7CZ : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogicHXGCY2TARWSJ _ _ _ factMU6LZ2FT7OST factPSJR4VSVAZUK (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem factMZ2LXXFHRAEG : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factUYZNWAUJWACQ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem factORBRTPO755C3 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factTB5I4RNN73P3 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h1688 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h1687 : CompletelyNormalSpace ℝ := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) factMJN5IHBHX6WV h1688
    exact h1687
theorem factOL5GHQGFV5EW : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ fact3HSLZOPX4KLE (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem factSER6WPROXDCR : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factOL5GHQGFV5EW (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem factELSCXGGM4ND5 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic2ONNXVYZFURY _ _ fact3HSLZOPX4KLE (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem factSZK62QEXEFSH : TopologyByExample.LocalModels.Charts ℝ ℝ := TopologyByExample.LocalModels.line
theorem factFH3OWNN27C3T : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic27A7SAUGIGCQ _ _ factSZK62QEXEFSH (fun h1 ↦ «conditional_rule.locally-one-euclidean-implies-not-has-isolated-point» (X := (ℝ)) (h1 := h1))
theorem fact2DAQQPSB2EQA : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factMZ2LXXFHRAEG (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem factOBB7RUMJQ4XD : ¬(IndiscreteTopology ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factORBRTPO755C3 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact6YMX73T23BJ4 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem factL2R2SRW6CPR6 : T2Space ℝ :=
  propLogic2ONNXVYZFURY _ _ factVHAUSWYPUWPE (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem factX7E4JT5B7UY7 : T1Space ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factL2R2SRW6CPR6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem factNL6WZINCSBOQ : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogicBTI3WTX5LYSO _ _ fact6YMX73T23BJ4 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem factDQMQPY6ZDENH : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogicCEAWPNL42FWE _ _ _ factNJHBFIV6BQT5 factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact5NAPMU2TGSHO : ¬(TotallySeparatedSpace ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factNL6WZINCSBOQ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem factJ25XQY3ORFHA : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factLYEEXVTCGFNW factTB5I4RNN73P3 factEHKAO3LN3XCQ (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem factPSEDOHEBRWAM : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic35ABAMOZBBM3 _ _ _ factGL3NJRTX2I7V factOBB7RUMJQ4XD (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem factFDPGZ3E24H55 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem factPHJ3POTOXQDZ : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factFDPGZ3E24H55 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem factJ3UC2RHH7UXC : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem factBHEO7RU42RHV : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem factCDXQKNSJEIR6 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
theorem fact23SI44P6WRE5 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factCDXQKNSJEIR6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
theorem factBFRGLX2EOOJY : ContractibleSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.contractibleSpace
theorem factMKBUQYRUGJAX : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem factQPQ4FORIZAMK : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem factD4TATKTA5UQ2 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factLYBU27RU4FWY : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h1721 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h1720 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) factQPQ4FORIZAMK factD4TATKTA5UQ2 h1721
  exact h1720
theorem factEEO7UPNIHAN2 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factJ3UC2RHH7UXC factMKBUQYRUGJAX factLYBU27RU4FWY (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem factKUXIFN5RZK33 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factQPQ4FORIZAMK (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem factKWMVFUOKVHNZ : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic5BCOJZKOQKEX _ _ _ _ factKUXIFN5RZK33 factPHJ3POTOXQDZ factEEO7UPNIHAN2 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem factKV4EFRE4USZN : SigmaCompactSpace TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factJ3UC2RHH7UXC (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidDendrite)))
theorem factBNF5MKGZRWIZ : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factBHEO7RU42RHV (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem factVMN5SHBZ6YUH : RegularSpace TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factBNF5MKGZRWIZ (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidDendrite)))
theorem factZOR4BNRAW66J : T1Space TopologyByExample.RigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factMKBUQYRUGJAX (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem factYLCXRUTIPU5L : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.hasCountableDispersionSet
theorem factHMRJB5UTK4CT : TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factKV4EFRE4USZN factVMN5SHBZ6YUH factZOR4BNRAW66J factYLCXRUTIPU5L (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)))
theorem factZIXPL2TRMJH3 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factHMRJB5UTK4CT (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem factAOOGWMPHJ2WH : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factZIXPL2TRMJH3 factQPQ4FORIZAMK factVMN5SHBZ6YUH (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem factTVPPVCXOZJQN : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogicHSOW4744KAQM _ _ factLYBU27RU4FWY (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact2PIIKV56KZFK : ¬(TopologyByExample.GeneralizedOrderedSpace TopologyByExample.RigidDendrite) :=
  propLogic4UB2S7LKD7V7 _ _ _ factQPQ4FORIZAMK factD4TATKTA5UQ2 (fun _ _ ↦ «conditional_rule.go-space-second-countable-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)))
theorem factPSQ5DNBSVYAS : WeaklyLocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factJ3UC2RHH7UXC (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem factL7CWIFC6KQ4S : LocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogicNA4FZDH3CX7X _ _ _ factVMN5SHBZ6YUH factPSQ5DNBSVYAS (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact2MCFDMHWQWU4 : LocallyConnectedSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.locallyConnectedSpace
theorem fact5CAENBKXGFLI : LocallyPathConnectedSpace TopologyByExample.RigidDendrite :=
  propLogicVXPYTCAQVOBL _ _ _ factBHEO7RU42RHV fact2MCFDMHWQWU4 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.RigidDendrite)))
theorem factLWS6YWBSOKVO : NormalSpace TopologyByExample.RigidDendrite :=
  propLogicB6XQEAJICZUX _ _ _ factJ3UC2RHH7UXC factMKBUQYRUGJAX (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact3SVTBKXDWXPY : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.RigidDendrite) :=
  propLogic2ONNXVYZFURY _ _ factBFRGLX2EOOJY (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (TopologyByExample.RigidDendrite)))
theorem factM4PZJ2ZUL7AE : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact3SVTBKXDWXPY fact2PIIKV56KZFK (fun _ h2 ↦ «conditional_rule.totally-disconnected-weakly-contractible-implies-go-space» (X := (TopologyByExample.RigidDendrite)) (h2 := h2))
theorem fact4ATK6ZD5QV23 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite) :=
  propLogicZZGHTQPGM6GV _ _ _ factJ3UC2RHH7UXC factM4PZJ2ZUL7AE (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
theorem factSYGIYOP2NSBF : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite) :=
  propLogicPO62FX7M2V75 _ _ _ factZOR4BNRAW66J factM4PZJ2ZUL7AE (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
theorem fact3VY4WLRSAHOD : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact5CAENBKXGFLI factTVPPVCXOZJQN (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem factRI5SVWIPDNZM : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ factM4PZJ2ZUL7AE (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
theorem factSGXHSJOIP2FC : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogicIRMZMUXRMMDI _ _ _ factLWS6YWBSOKVO factZIXPL2TRMJH3 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact2ZUTREKQ6MDB : ¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite) :=
  propLogicUUQU4HMOJRAE _ _ _ _ factQPQ4FORIZAMK factZOR4BNRAW66J factD4TATKTA5UQ2 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)))
theorem factDM6I6SGKD7C6 : CompactSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.compactSpace
theorem factWUZ7RHYB63P6 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.metrizableSpace
theorem factWNZZ4UMLLQNB : WeaklyLocallyCompactSpace TopologyByExample.RigidSquare :=
  propLogic2ONNXVYZFURY _ _ factDM6I6SGKD7C6 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidSquare)))
theorem factHN6K5S4OXV2G : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidSquare :=
  propLogicNA4FZDH3CX7X _ _ _ factWUZ7RHYB63P6 factWNZZ4UMLLQNB (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidSquare)))
theorem factLHYBP2TRZZT5 : TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.fixedPointProperty
theorem factSZHDPGU4N6ZX : PreconnectedSpace TopologyByExample.RigidSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factLHYBP2TRZZT5 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidSquare)))
theorem factD3U7F5XGOGDW : ContractibleSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.contractibleSpace
theorem factGMTBGSIZPCZE : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_hasCountableDispersionSet
theorem fact3UDVTBKWBJVP : ¬(Countable TopologyByExample.RigidSquare) :=
  propLogicHSOW4744KAQM _ _ factGMTBGSIZPCZE (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem factD4WXJOMHXZAP : CountablyCompactSpace TopologyByExample.RigidSquare :=
  propLogic2ONNXVYZFURY _ _ factDM6I6SGKD7C6 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidSquare)))
theorem factEI6JORE7YFO6 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidSquare :=
  propLogic2ONNXVYZFURY _ _ factWUZ7RHYB63P6 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidSquare)))
theorem factTE6CO62U5L7J : SecondCountableTopology TopologyByExample.RigidSquare :=
  propLogicB6XQEAJICZUX _ _ _ factD4WXJOMHXZAP factEI6JORE7YFO6 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidSquare)))
theorem factYXIV3RDQQ2Z2 : TopologyByExample.RigidSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.rigidSpace
theorem factAHYSGFAYZJKP : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare) :=
  propLogicBTI3WTX5LYSO _ _ factGMTBGSIZPCZE (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionWM6LWWO56NMX : Nonempty TopologyByExample.RigidSquare := by
  have h1788 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  exact h1788
theorem factNWFP2RBWVFVP : ¬(Subsingleton TopologyByExample.RigidSquare) :=
  have _h1789 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicBTI3WTX5LYSO _ _ factAHYSGFAYZJKP (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidSquare)))
theorem fact2DPI5QRYU3AT : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidSquare) :=
  propLogicPO62FX7M2V75 _ _ _ factYXIV3RDQQ2Z2 factNWFP2RBWVFVP (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
theorem factRZLCEUUYAKTS : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogicNDFIW4KYMVYV _ _ _ factTE6CO62U5L7J fact2DPI5QRYU3AT (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.RigidSquare)))
theorem factJLCILHQU55O2 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.finiteDimensionalSpace
theorem factJMRRMFDYDFST : RegularSpace TopologyByExample.RigidSquare :=
  propLogic2ONNXVYZFURY _ _ factWUZ7RHYB63P6 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidSquare)))
theorem fact2YPTSUVSKELW : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factJLCILHQU55O2 factTE6CO62U5L7J factJMRRMFDYDFST (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidSquare)))
theorem fact43ZYSZVS26VJ : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factYXIV3RDQQ2Z2 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidSquare)))
theorem factGAHWUZBNKV74 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogicOVQ5B3QYRHE2 _ _ fact43ZYSZVS26VJ (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidSquare)))
theorem factXSQCGGVWBCWI : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_dimAtMostOneSpace
theorem factG5IWL6WNR32Y : T2Space TopologyByExample.RigidSquare :=
  propLogic2ONNXVYZFURY _ _ factWUZ7RHYB63P6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidSquare)))
theorem factWKB36N7XZB3Z : FirstCountableTopology TopologyByExample.RigidSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factWUZ7RHYB63P6 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidSquare)))
theorem factWKNQONNLHSMF : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare) :=
  propLogicTPFIV3GQH5MF _ _ _ _ _ factDM6I6SGKD7C6 factG5IWL6WNR32Y factWKB36N7XZB3Z fact3UDVTBKWBJVP (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidSquare)))
theorem factTBARWCBNV3TJ : ¬(DiscreteTopology TopologyByExample.RigidSquare) :=
  propLogicHSOW4744KAQM _ _ factWKNQONNLHSMF (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidSquare)))
theorem factHDIPKDJR7POB : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) :=
  propLogicHSOW4744KAQM _ _ factGMTBGSIZPCZE (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem factDWNXJMJT7XGR : T1Space TopologyByExample.RigidSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factG5IWL6WNR32Y (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidSquare)))
theorem factPK5SQBJWZM3G : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factSZHDPGU4N6ZX factDWNXJMJT7XGR factNWFP2RBWVFVP (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
theorem fact5B7LAJITDEH4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factGAHWUZBNKV74 fact3UDVTBKWBJVP (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact4YJUOTCGMGOU : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := by
  have h1818 : (SecondCountableTopology TopologyByExample.RigidSquare) → (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidSquare := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
  have h1817 : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidSquare) factTE6CO62U5L7J factHDIPKDJR7POB h1818
  exact h1817
theorem factPGHJYHMYAZJO : LocallyCompactSpace TopologyByExample.RigidSquare :=
  propLogicNA4FZDH3CX7X _ _ _ factJMRRMFDYDFST factWNZZ4UMLLQNB (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidSquare)))
theorem factAL3ISVXPI4FE : LocallyConnectedSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.locallyConnectedSpace
theorem factNYNLM2I2XZFZ : NormalSpace TopologyByExample.RigidSquare :=
  propLogicB6XQEAJICZUX _ _ _ factDM6I6SGKD7C6 factG5IWL6WNR32Y (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RigidSquare)))
theorem factPWC4K7GJXNT4 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare) :=
  have _h1824 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogic27A7SAUGIGCQ _ _ factWNZZ4UMLLQNB (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RigidSquare)))
theorem factUSGR7NVFC6XS : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic2ONNXVYZFURY _ _ factD3U7F5XGOGDW (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidSquare)))
theorem fact23LAGY4GUXUY : ¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogicBTI3WTX5LYSO _ _ factGMTBGSIZPCZE (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem factN72QGPLBZWXQ : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare) :=
  propLogicZZGHTQPGM6GV _ _ _ factDM6I6SGKD7C6 fact23LAGY4GUXUY (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
theorem fact6PRJAVDBNA2P : TopologicalSpace.SeparableSpace TopologyByExample.RigidSquare :=
  propLogic2ONNXVYZFURY _ _ factTE6CO62U5L7J (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidSquare)))
theorem factKX45VQAOYXSO : SigmaCompactSpace TopologyByExample.RigidSquare :=
  propLogic2ONNXVYZFURY _ _ factDM6I6SGKD7C6 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidSquare)))
theorem factKUILFDJFDVAB : T0Space TopologyByExample.RigidSquare :=
  propLogic2ONNXVYZFURY _ _ factLHYBP2TRZZT5 (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (TopologyByExample.RigidSquare)))
theorem factBZIXS7P5OS2R : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogicCEAWPNL42FWE _ _ _ factUSGR7NVFC6XS factNWFP2RBWVFVP (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
theorem factXSHB6T3VCXDS : ¬(TotallySeparatedSpace TopologyByExample.RigidSquare) :=
  propLogicBTI3WTX5LYSO _ _ fact23LAGY4GUXUY (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
theorem factZUPP5U53HMLQ : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare :=
  propLogicIRMZMUXRMMDI _ _ _ factNYNLM2I2XZFZ factJLCILHQU55O2 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidSquare)))
theorem factJWOUX7XWTHEB : ¬(ZeroDimensionalSpace TopologyByExample.RigidSquare) :=
  propLogicCEAWPNL42FWE _ _ _ factKUILFDJFDVAB factXSHB6T3VCXDS (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidSquare)))
theorem factBHFD3GHSRCBB : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factDWUIPDWQWU43 factMDDC64Z3OPYX («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factEDGQ5QKPN3FO : ¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogicFV2LFWBCLOWO _ _ _ factHLEGV2KML7JN («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factIAXBQOACNC7Y : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogicFV2LFWBCLOWO _ _ _ factZ3JJ5UA7YG3Z («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factAEQDNVN7DDT6 : ¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact622PVBA4SBBF («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factNZAXD64O2M3O : ¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factTPWDQDKYGIOL («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact7OX3YEC3RTVO : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogicFV2LFWBCLOWO _ _ _ factFENGZVUYHRPI («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact532PHBPEK4DX : ¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogicFV2LFWBCLOWO _ _ _ factC7CDT57MZ3CY («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factEL4MCK6OJYQP : ¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogicJZ4QQWTL2QRT _ _ _ factIPLULKJNM5WK fact22GOI2P5YV46 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factIWNONRAG2U66 : LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factXMTYVT6CG4BP factVPBI2YPC3ID6 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factBVUJUCJXSSOE : ¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factKKRTZSTH62TP («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factRA2HASKKN6O5 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJL2QIJHVGCFW («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factT4Y5C56KTLWL : ¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXTLI3Y5VMMOC («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact26D7UN6WN3LK : ¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSEMMC6QQEHLR («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factQ6IZXP2KBWZG : ¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogicJTINVRQPEKBV _ _ _ fact6XEB4EV6U4EX («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factMIH4CIYB3MGX : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factEUAVOGUMJNTK («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factBBQ2WN4M2LWE : SecondCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAUU37Q44PXNP factOHABSGWTELAN («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factHUTIVS2SNOZ4 : TopologicalSpace.SeparableSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factZUY77FSDSHP3 factHYJZQQW54RY5 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factO64TNRVYHEWF : SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factQNTH2ULRXWBF factXQ2SNNBXQTEZ («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factDFXPE4AGQNGW : ¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJIUE7I6OIGDZ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factOHI4BGY4XL5W : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factCW2LSKM4JQHR factOK3WXO3O6VCW («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factEJA7KSAPQEBD : ¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factAWRYIDTPCTX7 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factUCCM66X5KCIQ : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogicFV2LFWBCLOWO _ _ _ factGZGP7D5YX7FV («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact5A2Z5BFR7IS2 : ¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSFOY7CFT7Z7L («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem factDLIWOIMEYZOJ : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factXPFJ3HT7GN76 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factLN4MM4DWQVO4 factAYT723KE6FN7 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factR5AVA5LCXQYV : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factKJGLG433DHP4 factVHFYU5U3RL45 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factX6PKPOXCCO2Y : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factTQ6OAF7PQ67I factGVG62FCSBBWY («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact7LYMPPBU43T3 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPN2FTHQXD7NN («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factZCA32737QEF6 : TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factIGRGQUIEWV2Y factBT6N3LDMDCVD («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factXLQGURAMWDRZ : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAGRDPTRTZ7RO factKKXKMMLHL6XY («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factY2IOVTKXEIDO : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factPEULGKFQDCFQ factMFQIINNMXBMT («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact3GBY52X4JPVK : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicJLNDTZPK3LVZ _ _ _ fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factTWZUSZ2CBNCQ : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factH7343SK6NUTW factD6VHW4RVWGLK («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact3YB4BDHPK7TU : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factIEUOMISJKKDM («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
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
theorem fact7KL3QTTS64OP : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factP72PPWU4RBKB factJLP57V5TYRIU («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factOSRRHYEQXR2J : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factARFJEBTB6GZC factUVHLNSEAZAAW («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factVWOYLOAGXUM6 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factTLHBEMTC7YVR factYH63BDNP45YY («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factCBQ7TFXV7OEG : TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factYXF56QD6F3VE factELKY6ICUKC7W («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factVRYZNRSDMI34 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factYXYGYFNYPN64 factZSJIJK5E2GUL («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factWDRCGIPUCJBF : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factMKPW5XQMTYOX factBDRKDOJASCVW («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem factAZ4INYVWLGIL : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle) := TopologyByExample.PolishSpaces.torus_admitsTopologicalGroupStructure
theorem fact6MMBREQDE76P : TopologyByExample.BihomogeneousSpace (Circle × Circle) :=
  propLogic2ONNXVYZFURY _ _ factAZ4INYVWLGIL (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × Circle)))
theorem factV64C2AT5MJKR : CompactSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factZDGZINGKFVX6 factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem factQCDL7PMWCALG : TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_countableDenseHomogeneous
theorem fact77LN7WUJLJ3E : TopologyByExample.CountableDimensionalSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factFSQKY2ONKWHO factFSQKY2ONKWHO (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Circle)))
theorem factU3BKNHRGSD2Z : ¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_torus
theorem factTKO6SGY7NYV3 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h1945 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAHLBXSEGHYIE _ _ factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
theorem factMUSILDZ3FJW3 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_embeddableInRealLine
theorem factVY23KZ7DLLLP : TopologyByExample.FiniteDimensionalSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_finiteDimensional
theorem factRY5MNT7XXX4Q : ¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_hasCountableDispersionSet
theorem factMC3XO6JGCX2M : ¬(TopologyByExample.HasIsolatedPoint (Circle × Circle)) :=
  propLogicZ3UQKDYSAYKN _ _ factG3RFBMITES34 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Circle)))
theorem fact7DRDWZHCZW4H : TopologyByExample.HomogeneousSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ fact3YBNUIIUYUH2 fact3YBNUIIUYUH2 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Circle)))
theorem factQM66LLGKDR23 : ¬(TopologyByExample.LocallyOrderableSpace (Circle × Circle)) := TopologyByExample.LocalOrder.torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factW23UWWG2WPIO : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) := by
  have h1952 : (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (Circle × Circle)) := by
    clear * -
    let X : Type _ := Circle × Circle
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (Circle × Circle))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (Circle × Circle))
  have h1951 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (Circle × Circle)) factQM66LLGKDR23 h1952
  exact h1951
theorem fact7QQ5HK5UAZSX : LocallyCompactSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factK6TBV6VPJPSI factK6TBV6VPJPSI (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
theorem factT6GWAKBWCPS2 : LocallyConnectedSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factBAXPULWZJPXK factBAXPULWZJPXK (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Circle)))
theorem factC6FJWP5GHAP6 : NormalSpace (Circle × Circle) :=
  propLogicUJ7EBN44NHH7 _ _ _ _ _ _ factZDGZINGKFVX6 factF4RIIKJRLRUL factZMIH2WLE7WN7 factQ6GHHWLBBBGU factNJ2ZXZQ5QD6G («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (Circle)))
theorem factFIKKTKG2NOAO : ¬(TopologyByExample.PunctiformSpace (Circle × Circle)) :=
  have _h1960 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1961 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic2A4QOZ2YRGUV _ _ factYXUGHMYWRI77 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Circle)))
theorem factAZD7WI6TNZ34 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h1964 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1965 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicZ3UQKDYSAYKN _ _ factS7TSYJ6LNJIU («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
theorem factDRA4ZUJUUJSX : ¬(TotallyDisconnectedSpace (Circle × Circle)) :=
  have _h1968 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1969 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicZ3UQKDYSAYKN _ _ factSBM5QDAJRNIY («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Circle)))
theorem fact2B5YBP4HB263 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h1972 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1973 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicZ3UQKDYSAYKN _ _ factE5O74DQ6ZXEW («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
theorem fact5VRGFYSYLL3K : ¬(TotallySeparatedSpace (Circle × Circle)) :=
  have _h1976 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1977 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicZ3UQKDYSAYKN _ _ fact53BZCRRL74LC («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Circle)))
theorem factLKSMM53G3724 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle) :=
  propLogicIRMZMUXRMMDI _ _ _ factC6FJWP5GHAP6 factVY23KZ7DLLLP (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle × Circle)))
theorem factS6JBHC3XODHW : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h1982 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1983 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicZ3UQKDYSAYKN _ _ factQXCBVKXH47MD («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factEIH4TVAHEGEJ : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h1986 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h1985 : CompletelyNormalSpace unitInterval := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact3J46DJHMDNEY h1986
    exact h1985
theorem factNRKZDHSKALHY : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factCXLT2KSOIZ5H (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem factDQ6VXZR7LGYD : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem factA3VAMV4VKWC2 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factDQ6VXZR7LGYD (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact3KRTAGDIALHW : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic2ONNXVYZFURY _ _ factCXLT2KSOIZ5H (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem factA5JIJKCBSY3V : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogicCEAWPNL42FWE _ _ _ factS4LGU2DRFLIA factEMRU5SGVZJPA (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem factC36UFTQHDI3D : SigmaCompactSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ fact4WUNBJAIIFDP (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem factG5PJV4MCKXPT : T1Space unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factSS6P6ERTSIAR (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem factQERQMLTT6EXC : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factMKMWRJW6O4OG factEIH4TVAHEGEJ factNRKZDHSKALHY (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
