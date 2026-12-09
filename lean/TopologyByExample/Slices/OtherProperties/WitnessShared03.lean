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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AppertSpace
import TopologyByExample.Spaces.ArensPlane
public import TopologyByExample.Spaces.ArensSquare
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClopenTransversalSeed
import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedIntegerContinuum
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DivisorMetacompactness
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.EllentuckAlmostDisjoint
public import TopologyByExample.Spaces.EllentuckBaire
public import TopologyByExample.Spaces.EllentuckCompactness
public import TopologyByExample.Spaces.EllentuckNormality
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.SwingleProfiles
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.VaughanSpace
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableExtentEmbeddings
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
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TriageBatch8Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 03).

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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared03
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_pseudocompactSpace
theorem fact1 : ¬(CountablyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
theorem fact2 : ¬(CompactSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact3 : T2Space TopologyByExample.ArensSquare := inferInstance
theorem fact4 : Countable TopologyByExample.ArensSquare := inferInstance
theorem fact5 : SigmaCompactSpace TopologyByExample.ArensSquare :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact6 : TotallyDisconnectedSpace TopologyByExample.ArensSquare := inferInstance
theorem fact7 : T1Space TopologyByExample.ArensSquare :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSquare)))
theorem fact8 : T0Space TopologyByExample.ArensSquare :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ArensSquare)))
theorem fact9 : ¬(T25Space TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_t25Space
theorem fact10 : ¬(TotallySeparatedSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact11 : ¬(ZeroDimensionalSpace TopologyByExample.ArensSquare) :=
  propLogic2 _ _ _ fact8 fact10 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSquare)))
theorem fact12 : ¬(NormalSpace TopologyByExample.ArensSquare) :=
  propLogic133 _ _ _ _ _ fact3 fact5 fact6 fact11 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.ArensSquare)))
theorem fact13 : ¬(CompletelyNormalSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ArensSquare)))
theorem fact14 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact15 : ¬(CompletelyRegularSpace TopologyByExample.ArensSquare) :=
  propLogic12 _ _ _ fact8 fact14 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ArensSquare)))
theorem fact16 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
theorem fact17 : ¬(PreconnectedSpace TopologyByExample.ArensSquare) :=
  propLogic20 _ _ _ fact4 fact16 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.ArensSquare)))
theorem fact18 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_hasIsolatedPoint
theorem fact19 : ¬(Subsingleton TopologyByExample.ArensSquare) :=
  have _h30 : Nonempty TopologyByExample.ArensSquare := ⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ArensSquare.isArensSet.left_mem⟩⟩
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ArensSquare)))
theorem fact20 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ArensSquare) :=
  propLogic134 _ _ _ fact18 fact19 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.ArensSquare)) (h2 := h2))
theorem fact21 : ¬(DiscreteTopology TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact20 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ArensSquare)))
theorem fact22 : SecondCountableTopology TopologyByExample.ArensSquare := inferInstance
theorem fact23 : FirstCountableTopology TopologyByExample.ArensSquare :=
  propLogic4 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSquare)))
theorem fact24 : LindelofSpace TopologyByExample.ArensSquare :=
  propLogic4 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ArensSquare)))
theorem fact25 : ¬(LocallyConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic14 _ _ _ fact6 fact21 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ArensSquare)))
theorem fact26 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ArensSquare :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ArensSquare)))
theorem fact27 : ¬(LocallyPathConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic15 _ _ _ fact26 fact21 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ArensSquare)))
theorem fact28 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.ArensSquare) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ArensSquare)))
theorem fact29 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ArensSquare)))
theorem fact30 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ArensSquare) :=
  propLogic16 _ _ _ fact26 fact19 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ArensSquare)))
theorem fact31 : ¬(PerfectlyNormalSpace TopologyByExample.ArensSquare) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ArensSquare)))
theorem fact32 : ¬(RegularSpace TopologyByExample.ArensSquare) :=
  propLogic22 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact33 : TopologicalSpace.SeparableSpace TopologyByExample.ArensSquare :=
  propLogic3 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ArensSquare)))
theorem fact34 : ¬(SeqCompactSpace TopologyByExample.ArensSquare) :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact35 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic5 _ _ _ fact3 fact32 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ArensSquare)))
theorem fact36 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasDispersionPoint
theorem fact37 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact38 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact39 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact40 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact41 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact42 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact43 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic20 _ _ _ fact41 fact42 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact44 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact45 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact46 : PreconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact47 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact48 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact49 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact50 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact51 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact52 : FirstCountableTopology TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact53 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasClosedPoint
theorem fact54 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact55 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact56 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact57 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact58 : ¬(T2Space TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact59 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact60 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact61 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
theorem fact62 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact63 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact64 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact65 : ¬(TotallyDisconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact66 : ¬(TotallySeparatedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact67 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact68 : ¬(T25Space TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact69 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact70 : ¬(ZeroDimensionalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic2 _ _ _ fact41 fact66 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact71 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact72 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h110 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h110
  have h111 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h110
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h111
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h110
    let h_infinite := h111
    exact (Infinite.not_finite))
theorem fact73 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic22 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact74 : ¬(CompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ fact73 («conditional_rule.countable-power-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact75 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact71 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact76 : TopologicalSpace.MetrizableSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic24 _ _ fact75 («conditional_rule.countable-power-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact77 : PerfectlyNormalSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact78 : CompletelyNormalSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact79 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact71 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact80 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact81 : CompletelyRegularSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic24 _ _ fact80 («conditional_rule.countable-power-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact82 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact83 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic22 _ _ _ fact71 fact82 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact84 : ¬(PreconnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ fact83 («conditional_rule.countable-power-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact85 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact71 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
theorem fact86 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact85 fact73 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact87 : ¬(CountablyCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic25 _ _ fact86 («conditional_rule.countable-power-countably-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact88 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact89 : FirstCountableTopology (ℕ → WithDiscreteTopology ℝ) :=
  propLogic24 _ _ fact88 («conditional_rule.countable-power-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact90 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h148 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h148
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h148
    exact (not_countable))
theorem fact91 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic15 _ _ _ fact71 fact90 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
theorem fact92 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (WithDiscreteTopology ℝ)))
theorem fact93 : ¬(LindelofSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic25 _ _ fact92 («conditional_rule.countable-power-lindelof» (X := (WithDiscreteTopology ℝ)))
theorem fact94 : ¬(LocallyConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic28 _ _ _ fact83 («conditional_rule.countable-power-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact95 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact96 : ¬(LocallyPathConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic29 _ _ _ fact95 («conditional_rule.countable-power-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact97 : ParacompactSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact98 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact75 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact99 : T2Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic24 _ _ fact98 («conditional_rule.countable-power-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact100 : NormalSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic7 _ _ _ fact97 fact99 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact101 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ fact95 («conditional_rule.countable-power-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact102 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact75 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact103 : RegularSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic24 _ _ fact102 («conditional_rule.countable-power-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact104 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact71 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact105 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact104 fact90 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact106 : ¬(SecondCountableTopology (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ fact105 («conditional_rule.countable-power-second-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact107 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic14 _ _ _ fact71 fact90 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact108 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact109 : ¬(TopologicalSpace.SeparableSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ fact108 («conditional_rule.countable-power-separable» (X := (WithDiscreteTopology ℝ)))
theorem fact110 : ¬(SeqCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact75 fact73 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact111 : ¬(SeqCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ fact110 («conditional_rule.countable-power-sequentially-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact112 : ¬(SigmaCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic30 _ _ fact73 («conditional_rule.countable-power-sigma-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact113 : TopologyByExample.SigmaLocallyFiniteBase (ℕ → WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact114 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact115 : T0Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic24 _ _ fact114 («conditional_rule.countable-power-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact116 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact117 : T1Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic24 _ _ fact116 («conditional_rule.countable-power-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact118 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic13 _ _ _ fact79 fact114 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact119 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact118 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact120 : TotallyDisconnectedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic24 _ _ fact119 («conditional_rule.countable-power-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact121 : TotallySeparatedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic24 _ _ fact118 («conditional_rule.countable-power-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact122 : T25Space (WithDiscreteTopology ℝ) :=
  propLogic9 _ _ _ fact114 fact102 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (WithDiscreteTopology ℝ)))
theorem fact123 : T25Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic24 _ _ fact122 («conditional_rule.countable-power-urysohn» (X := (WithDiscreteTopology ℝ)))
theorem fact124 : ¬(WeaklyLocallyCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic30 _ _ fact73 («conditional_rule.countable-power-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact125 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact126 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact127 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact128 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact129 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact130 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact131 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact132 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ _ fact130 fact131 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact133 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact134 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact133 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact135 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact136 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ _ fact132 fact135 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact137 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact138 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact139 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact138 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact140 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic15 _ _ _ fact139 fact126 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact141 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact142 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic22 _ _ _ fact138 fact125 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact143 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact142 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact144 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact138 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact145 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact146 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact147 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h249 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact148 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact149 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact150 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact151 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact152 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic15 _ _ _ fact133 fact143 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact153 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h259 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact154 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic16 _ _ _ fact133 fact153 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact155 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact156 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact138 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact157 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ _ fact127 fact126 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact158 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact138 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact159 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact160 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact137 fact143 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact161 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact162 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact146 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact163 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact139 fact125 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact164 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact137 fact150 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact165 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact166 : CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic74 _ _ fact165 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact167 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact168 : T1Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact169 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h288 : Nontrivial TopologyByExample.ContinuumCube := inferInstance
  propLogic60 _ _ fact168 («conditional_rule.closed-extension-not-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact170 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact169 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact171 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h293 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact172 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact173 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic39 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact174 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact173 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact175 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact176 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic74 _ _ fact175 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact177 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact178 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic52 _ _ fact177 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact179 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic53 _ _ _ _ fact165 fact167 fact178 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ContinuumCube)))
theorem fact180 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ fact179 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact181 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h312 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic4 _ _ fact168 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact182 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact181 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact183 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact184 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact185 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic74 _ _ fact184 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact186 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic39 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact187 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact188 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h327 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ContinuumCube)))
theorem fact189 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact190 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h331 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact191 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact192 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ fact191 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact193 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic39 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.ContinuumCube)))
theorem fact194 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact195 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ fact194 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact196 : SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic74 _ _ fact183 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact197 : T0Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact168 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact198 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic74 _ _ fact197 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact199 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h348 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact200 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h351 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact201 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h354 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.ContinuumCube)))
theorem fact202 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))))
theorem fact203 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact204 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube)) :=
  propLogic74 _ _ fact203 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact205 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ContinuumCube))) :=
  have _h363 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ContinuumCube)))
theorem fact206 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
theorem fact207 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
theorem fact208 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
theorem fact209 : RegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic3 _ _ fact208 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact210 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic3 _ _ fact207 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact211 : CompletelyRegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic7 _ _ _ fact209 fact210 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact212 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
theorem fact213 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact212 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact214 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic3 _ _ fact207 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact215 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
theorem fact216 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic1 _ _ fact215 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact217 : FirstCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact208 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact218 : FrechetUrysohnSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic3 _ _ fact217 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact219 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic3 _ _ fact208 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact220 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact221 : TopologyByExample.HasClosedPoint TopologyByExample.ClosedInfiniteBroom :=
  have _h386 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact222 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact223 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic1 _ _ fact222 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact224 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact225 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedInfiniteBroom :=
  propLogic3 _ _ fact208 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact226 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic6 _ _ _ fact214 fact225 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact227 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact228 : SequentialSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic3 _ _ fact218 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact229 : SeqCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic9 _ _ _ fact228 fact214 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact230 : SigmaCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic3 _ _ fact207 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact231 : T0Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact232 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic8 _ _ _ fact213 fact216 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact233 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact234 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic8 _ _ _ fact213 fact223 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact235 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_biconnected
theorem fact236 : CompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.compactSpace
theorem fact237 : PreirreducibleSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.preirreducible
theorem fact238 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact237 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact239 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.totallyPathDisconnected
theorem fact240 : ¬(Subsingleton TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact241 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic16 _ _ _ fact239 fact240 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact242 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact241 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact243 : ¬(NormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic20 _ _ _ fact238 fact242 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact244 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact245 : T1Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact239 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact246 : T0Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact247 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic22 _ _ _ fact238 fact240 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact248 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic12 _ _ _ fact246 fact247 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact249 : PreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact238 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact250 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_separable
theorem fact251 : ¬(Countable TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact250 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact252 : ∀ S : Set (Set TopologyByExample.CofiniteRightRayOmegaOnePlusOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact253 : CountablyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact236 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact254 : ¬(DiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic5 _ _ _ fact252 fact251 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (h1 := h1))
theorem fact255 : ¬(SequentialSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
theorem fact256 : ¬(FrechetUrysohnSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact257 : ¬(FirstCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact256 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact258 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  have _h449 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := inferInstance
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact259 : ¬(SecondCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact250 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact260 : ¬(IndiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact261 : SigmaCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact236 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact262 : LindelofSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact261 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact263 : LocallyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact237 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact264 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic21 _ _ _ fact249 fact241 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact265 : ¬(T2Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact237 fact240 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact266 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact265 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact267 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact253 fact257 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact268 : ¬(RegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact237 fact260 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact269 : SeqCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.seqCompactSpace
theorem fact270 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact249 fact254 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact271 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact272 : ¬(T25Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact273 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact236 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact274 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact249 fact260 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact275 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact276 : TopologicalSpace.MetrizableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact275 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact277 : ParacompactSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact276 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact278 : T2Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact276 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact279 : NormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic7 _ _ _ fact277 fact278 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact280 : TotallyDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact281 : T1Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact280 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact282 : T0Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact283 : ¬(TotallySeparatedSpace TopologyByExample.ClopenTransversalSeed.Space) := TopologyByExample.ClopenTransversalSeed.not_totallySeparatedSpace
theorem fact284 : ¬(ZeroDimensionalSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic2 _ _ _ fact282 fact283 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact285 : ¬(SigmaCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic135 _ _ _ _ _ fact279 fact278 fact280 fact284 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact286 : ¬(CompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic1 _ _ fact285 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact287 : PerfectlyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact276 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact288 : CompletelyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact287 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact289 : R0Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact290 : CompletelyRegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic7 _ _ _ fact279 fact289 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact291 : ¬(DiscreteTopology TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic1 _ _ fact284 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact292 : ¬(PreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic12 _ _ _ fact280 fact291 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact293 : SecondCountableTopology TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact294 : LindelofSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact293 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact295 : ¬(CountablyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic15 _ _ _ fact294 fact286 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact296 : FirstCountableTopology TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic4 _ _ fact293 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact297 : ¬(LocallyConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic14 _ _ _ fact280 fact291 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact298 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact280 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact299 : ¬(LocallyPathConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic15 _ _ _ fact298 fact291 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact300 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic0 _ _ fact292 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact301 : RegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact276 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact302 : TopologicalSpace.SeparableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic3 _ _ fact293 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact303 : ¬(SeqCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic5 _ _ _ fact276 fact286 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact304 : T25Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic9 _ _ _ fact282 fact301 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact305 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic88 _ _ _ _ fact278 fact280 fact284 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact306 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact307 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact308 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ _ fact165 fact167 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact309 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact308 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact310 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact311 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact310 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact312 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact175 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact313 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic56 _ _ _ _ fact165 fact167 fact194 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact314 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact313 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact315 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact316 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact315 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact317 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact316 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact318 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact307 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact319 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact318 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact320 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ _ fact165 fact167 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact321 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic7 _ _ _ fact167 fact203 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact322 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact323 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ _ fact311 fact314 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact324 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact323 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact325 : T25Space TopologyByExample.ContinuumCube :=
  propLogic9 _ _ _ fact197 fact321 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact326 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ _ fact317 fact318 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact327 : CompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := inferInstance
theorem fact328 : Countable (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.countable
theorem fact329 : T1Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.t1Space
theorem fact330 : CountablyCompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic3 _ _ fact327 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact331 : ¬(FirstCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) := TopologyByExample.ConvergingSequenceNonHausdorff.not_firstCountableTopology
theorem fact332 : ¬(PerfectlyNormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic8 _ _ _ fact330 fact331 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact333 : ¬(NormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic56 _ _ _ _ fact328 fact329 fact332 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact334 : ¬(CompletelyNormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic1 _ _ fact333 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact335 : HereditarilyLindelofSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact336 : ¬(RegularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic2 _ _ _ fact335 fact332 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact337 : ¬(CompletelyRegularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic1 _ _ fact336 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact338 : TopologyByExample.ScatteredSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.scatteredSpace
theorem fact339 : TotallyDisconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic11 _ _ _ fact338 fact329 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact340 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic0 _ _ fact331 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact341 : ¬(DiscreteTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic1 _ _ fact340 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact342 : ¬(PreconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic12 _ _ _ fact339 fact341 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact343 : ¬(TopologyByExample.SubmetrizableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic2 _ _ _ fact330 fact340 (fun _ _ ↦ «conditional_rule.submetrizable-countably-compact-implies-metrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact344 : ¬(TopologyByExample.FunctionallyHausdorffSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic21 _ _ _ fact328 fact343 (fun _ _ ↦ «conditional_rule.countable-functionally-hausdorff-implies-submetrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact345 : ¬(LocallyConnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic14 _ _ _ fact339 fact341 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact346 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic11 _ _ _ fact328 fact329 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact347 : ¬(LocallyPathConnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic15 _ _ _ fact346 fact341 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact348 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact349 : ¬(SecondCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic0 _ _ fact331 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact350 : TopologicalSpace.SeparableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact351 : T0Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic4 _ _ fact329 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact352 : WeaklyLocallyCompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic3 _ _ fact327 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact353 : ¬(T2Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic14 _ _ _ fact352 fact336 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact354 : ¬(TotallySeparatedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact355 : ¬(T25Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic0 _ _ fact353 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact356 : ¬(ZeroDimensionalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic0 _ _ fact337 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact357 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact358 : ¬(Finite ℕ) :=
  have h623 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h623
  (by
    let X := ℕ
    let h_infinite := h623
    exact (Infinite.not_finite))
theorem fact359 : ¬(CompactSpace ℕ) :=
  propLogic22 _ _ _ fact357 fact358 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact360 : ¬(CompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h626 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h626
  have _h625 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h626
    exact (inferInstance))
  have h628 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h628
  have _h627 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h628
    exact (inferInstance))
  propLogic67 _ _ _ fact359 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact361 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact362 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact361 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact363 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact362 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact364 : CompletelyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h637 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h637
  have _h636 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h637
    exact (inferInstance))
  propLogic40 _ _ _ fact357 fact363 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact365 : ZeroDimensionalSpace ℕ :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact366 : CompletelyRegularSpace ℕ :=
  propLogic4 _ _ fact365 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact367 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact361 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact368 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact367 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact369 : CompletelyRegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic121 _ _ _ fact366 fact368 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact370 : ¬(Subsingleton ℕ) :=
  propLogic0 _ _ fact358 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact371 : ¬(PreconnectedSpace ℕ) :=
  propLogic22 _ _ _ fact357 fact370 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact372 : ¬(PreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h655 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h655
  have _h654 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h655
    exact (inferInstance))
  have h657 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h657
  have _h656 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h657
    exact (inferInstance))
  propLogic67 _ _ _ fact371 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact373 : Countable ℕ :=
  have h663 : Countable ℕ := inferInstance
  let : Countable ℕ := h663
  (by
    let X := ℕ
    let h_countable := h663
    exact (inferInstance))
theorem fact374 : LindelofSpace ℕ :=
  propLogic3 _ _ fact373 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact375 : ¬(CountablyCompactSpace ℕ) :=
  propLogic15 _ _ _ fact374 fact359 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact376 : ¬(CountablyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h667 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h667
  have _h666 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h667
    exact (inferInstance))
  propLogic62 _ _ fact375 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact377 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact362 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact378 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h673 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h673
  have _h672 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h673
    exact (inferInstance))
  propLogic40 _ _ _ fact357 fact377 («conditional_rule.product-with-discrete-first-factor-countably-paracompact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact379 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact380 : SecondCountableTopology ℕ :=
  propLogic3 _ _ fact379 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact381 : FirstCountableTopology ℕ :=
  propLogic4 _ _ fact380 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact382 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact383 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact382 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact384 : FirstCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic121 _ _ _ fact381 fact383 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact385 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact386 : LindelofSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic136 _ _ _ _ _ fact374 fact385 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact387 : LocallyConnectedSpace ℕ :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact388 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact389 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact388 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact390 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact389 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact391 : LocallyConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic121 _ _ _ fact387 fact390 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact392 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact393 : LocallyPathConnectedSpace ℕ :=
  propLogic3 _ _ fact392 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact394 : LocallyPathConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic121 _ _ _ fact393 fact389 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact395 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact396 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h707 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h707
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h707
    exact (not_subsingleton X))
theorem fact397 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ _ fact395 fact396 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact398 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact397 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact399 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h711 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h711
  have _h710 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h711
    exact (inferInstance))
  have h713 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h713
  have _h712 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h713
    exact (inferInstance))
  propLogic64 _ _ _ fact398 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact400 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact361 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact401 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact400 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact402 : NormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h721 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h721
  have _h720 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h721
    exact (inferInstance))
  propLogic43 _ _ _ fact357 fact401 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact403 : TopologyByExample.PSpace ℕ :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (ℕ)))
theorem fact404 : AlexandrovDiscrete (WithTopology (ℝ) ⊤) :=
  propLogic7 _ _ _ fact390 fact367 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithTopology (ℝ) ⊤)))
theorem fact405 : TopologyByExample.PSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact404 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (WithTopology (ℝ) ⊤)))
theorem fact406 : TopologyByExample.PSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic121 _ _ _ fact403 fact405 (fun _ _ ↦ «conditional_rule.product-p-space» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact407 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic0 _ _ fact371 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact408 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h735 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h735
  have _h734 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h735
    exact (inferInstance))
  have h737 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h737
  have _h736 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h737
    exact (inferInstance))
  propLogic67 _ _ _ fact407 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact409 : PerfectlyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h741 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h741
  have _h740 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h741
    exact (inferInstance))
  propLogic43 _ _ _ fact357 fact362 («conditional_rule.product-with-discrete-first-factor-perfectly-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact410 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact411 : RegularSpace ℕ :=
  propLogic3 _ _ fact410 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact412 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact368 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact413 : RegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic121 _ _ _ fact411 fact412 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact414 : SecondCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic121 _ _ _ fact380 fact382 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact415 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic3 _ _ fact373 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact416 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact382 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact417 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic121 _ _ _ fact415 fact416 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact418 : ¬(SeqCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  propLogic0 _ _ fact376 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact419 : SigmaCompactSpace ℕ :=
  propLogic3 _ _ fact373 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact420 : SigmaCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact385 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact421 : SigmaCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic121 _ _ _ fact419 fact420 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact422 : TopologyByExample.SigmaLocallyFiniteBase ℕ :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (ℕ)))
theorem fact423 : TopologyByExample.SigmaLocallyFiniteBase (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact382 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (WithTopology (ℝ) ⊤)))
theorem fact424 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic121 _ _ _ fact422 fact423 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact425 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ _ fact361 fact396 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact426 : ¬(T0Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h777 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h777
  have _h776 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h777
    exact (inferInstance))
  have h779 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h779
  have _h778 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h779
    exact (inferInstance))
  propLogic64 _ _ _ fact425 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact427 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact425 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact428 : ¬(T1Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h785 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h785
  have _h784 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h785
    exact (inferInstance))
  have h787 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h787
  have _h786 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h787
    exact (inferInstance))
  propLogic64 _ _ _ fact427 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact429 : ¬(T2Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h791 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h791
  have _h790 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h791
    exact (inferInstance))
  have h793 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h793
  have _h792 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h793
    exact (inferInstance))
  propLogic64 _ _ _ fact397 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact430 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact431 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic20 _ _ _ fact361 fact396 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact432 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ _ fact430 fact431 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact433 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h803 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h803
  have _h802 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h803
    exact (inferInstance))
  have h805 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h805
  have _h804 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h805
    exact (inferInstance))
  propLogic64 _ _ _ fact432 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact434 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact435 : ¬(TotallySeparatedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h811 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h811
  have _h810 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h811
    exact (inferInstance))
  have h813 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h813
  have _h812 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h813
    exact (inferInstance))
  propLogic64 _ _ _ fact434 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact436 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact437 : ¬(T25Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h819 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h819
  have _h818 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h819
    exact (inferInstance))
  have h821 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h821
  have _h820 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h821
    exact (inferInstance))
  propLogic64 _ _ _ fact436 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact438 : WeaklyLocallyCompactSpace ℕ :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact439 : WeaklyLocallyCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact385 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact440 : WeaklyLocallyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic121 _ _ _ fact438 fact439 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact441 : ZeroDimensionalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic121 _ _ _ fact365 fact367 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact442 : AlexandrovDiscrete TopologyByExample.DivisorTopology := inferInstance
theorem fact443 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_locallyRelativelyCompactSpace
theorem fact444 : ¬(CompactSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact443 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact445 : ¬(CompletelyNormalSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_completelyNormalSpace
theorem fact446 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_semiregularSpace
theorem fact447 : ¬(RegularSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact446 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DivisorTopology)))
theorem fact448 : ¬(CompletelyRegularSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact447 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact449 : TopologyByExample.UltraconnectedSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.ultraconnectedSpace
theorem fact450 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact449 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact451 : PreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact450 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact452 : Countable TopologyByExample.DivisorTopology := inferInstance
theorem fact453 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_countablyMetacompactSpace
theorem fact454 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact453 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact455 : ¬(CountablyCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact454 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact456 : FirstCountableTopology TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact442 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact457 : LindelofSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact452 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.DivisorTopology)))
theorem fact458 : LocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact442 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact459 : LocallyPathConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact442 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact460 : LocallyConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact459 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact461 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact453 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact462 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DivisorTopology) :=
  propLogic1 _ _ fact447 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact463 : NormalSpace TopologyByExample.DivisorTopology :=
  propLogic4 _ _ fact449 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact464 : ¬(PerfectlyNormalSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact445 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact465 : TopologyByExample.ScatteredSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.scatteredSpace
theorem fact466 : SecondCountableTopology TopologyByExample.DivisorTopology :=
  propLogic11 _ _ _ fact452 fact456 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact467 : TopologicalSpace.SeparableSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact452 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.DivisorTopology)))
theorem fact468 : ¬(SeqCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact455 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact469 : SigmaCompactSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact452 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact470 : T0Space TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact465 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DivisorTopology)))
theorem fact471 : ¬(T1Space TopologyByExample.DivisorTopology) :=
  propLogic8 _ _ _ fact452 fact461 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact472 : ¬(T2Space TopologyByExample.DivisorTopology) :=
  propLogic5 _ _ _ fact469 fact461 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact473 : ¬(TotallyDisconnectedSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact471 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.DivisorTopology)))
theorem fact474 : ¬(TotallySeparatedSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact472 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact475 : ¬(T25Space TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact472 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact476 : WeaklyLocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic3 _ _ fact458 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact477 : ¬(ZeroDimensionalSpace TopologyByExample.DivisorTopology) :=
  propLogic0 _ _ fact448 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact478 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact479 : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h888 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h890 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h890
  have _h889 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h890
    exact (inferInstance))
  propLogic92 _ _ _ fact478 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact480 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact481 : PreconnectedSpace ℝ :=
  propLogic4 _ _ fact480 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact482 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact483 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact482 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact484 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic9 _ _ _ fact481 fact483 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact485 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact486 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic15 _ _ _ fact485 fact478 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact487 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact486 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact488 : ¬(CountablyCompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have h905 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h905
  have _h904 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h905
    exact (inferInstance))
  propLogic25 _ _ fact487 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact489 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact490 : SecondCountableTopology ℝ :=
  propLogic3 _ _ fact489 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact491 : LindelofSpace ℝ :=
  propLogic4 _ _ fact490 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact492 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact493 : LindelofSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic122 _ _ _ _ _ fact491 fact492 («conditional_rule.product-lindelof-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact494 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact482 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact495 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact496 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h921 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h921
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h921
    exact (not_subsingleton X))
theorem fact497 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic22 _ _ _ fact495 fact496 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact498 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic17 _ _ _ fact494 fact497 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact499 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact498 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact500 : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h925 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h927 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h927
  have _h926 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h927
    exact (inferInstance))
  propLogic95 _ _ _ fact499 («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact501 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic3 _ _ fact490 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact502 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact503 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact502 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
theorem fact504 : TopologicalSpace.SeparableSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic9 _ _ _ fact501 fact503 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact505 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact506 : SigmaCompactSpace ℝ :=
  propLogic4 _ _ fact505 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact507 : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact492 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact508 : SigmaCompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic9 _ _ _ fact506 fact507 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact509 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact482 fact496 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact510 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h945 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h947 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h947
  have _h946 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h947
    exact (inferInstance))
  propLogic95 _ _ _ fact509 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact511 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact509 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact512 : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h952 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h954 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h954
  have _h953 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h954
    exact (inferInstance))
  propLogic95 _ _ _ fact511 («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact513 : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h957 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h959 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h959
  have _h958 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h959
    exact (inferInstance))
  propLogic95 _ _ _ fact498 («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact514 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact482 fact496 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact515 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact483 fact514 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact516 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h966 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h968 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h968
  have _h967 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h968
    exact (inferInstance))
  propLogic95 _ _ _ fact515 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact517 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact498 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact518 : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h973 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h975 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h975
  have _h974 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h975
    exact (inferInstance))
  propLogic95 _ _ _ fact517 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact519 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact498 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact520 : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h980 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h982 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h982
  have _h981 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h982
    exact (inferInstance))
  propLogic95 _ _ _ fact519 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact521 : WeaklyLocallyCompactSpace ℝ :=
  propLogic3 _ _ fact505 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact522 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact492 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact523 : WeaklyLocallyCompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic9 _ _ _ fact521 fact522 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact524 : ¬(IndiscreteTopology ℝ) :=
  propLogic0 _ _ fact478 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact525 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic8 _ _ _ fact481 fact524 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact526 : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h995 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h997 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h997
  have _h996 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h997
    exact (inferInstance))
  propLogic92 _ _ _ fact525 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact527 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_weaklyLocallyCompactSpace
theorem fact528 : ¬(CompactSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact527 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact529 : ¬(NormalSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_normalSpace
theorem fact530 : ¬(CompletelyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact529 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact531 : ZeroDimensionalSpace TopologyByExample.Ellentuck := inferInstance
theorem fact532 : CompletelyRegularSpace TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact531 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact533 : ¬(∀ S : Set (Set TopologyByExample.Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.Ellentuck.not_countableChainCondition
theorem fact534 : ¬(∀ s : Set TopologyByExample.Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.Ellentuck.not_countableExtent
theorem fact535 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_countablyParacompactSpace
theorem fact536 : ¬(CountablyCompactSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact535 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact537 : FirstCountableTopology TopologyByExample.Ellentuck := inferInstance
theorem fact538 : ¬(LindelofSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact534 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Ellentuck)))
theorem fact539 : ¬(PerfectlyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact535 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact540 : ¬(LocallyConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic12 _ _ _ fact531 fact539 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact541 : ¬(LocallyPathConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact540 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact542 : RegularSpace TopologyByExample.Ellentuck :=
  propLogic3 _ _ fact532 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact543 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact533 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ellentuck)))
theorem fact544 : ¬(SecondCountableTopology TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact545 : ¬(SigmaCompactSpace TopologyByExample.Ellentuck) :=
  propLogic0 _ _ fact538 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact546 : T1Space TopologyByExample.Ellentuck := inferInstance
theorem fact547 : T0Space TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact546 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact548 : TotallySeparatedSpace TopologyByExample.Ellentuck :=
  propLogic13 _ _ _ fact531 fact547 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Ellentuck)))
theorem fact549 : T2Space TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact548 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact550 : T25Space TopologyByExample.Ellentuck :=
  propLogic3 _ _ fact548 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact551 : Finite Bool :=
  have h1033 : Finite Bool := inferInstance
  let : Finite Bool := h1033
  (by
    let X := Bool
    let h_finite := h1033
    exact (inferInstance))
theorem fact552 : CompactSpace Bool :=
  propLogic4 _ _ fact551 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact553 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact554 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1038 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h1036 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic3 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact553 h1038
    exact h1036
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact555 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h1039 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h1035 : CompletelyNormalSpace Bool := propLogic4 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact554 h1039
    exact h1035
theorem fact556 : ZeroDimensionalSpace Bool :=
  propLogic3 _ _ fact553 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact557 : CompletelyRegularSpace Bool :=
  propLogic4 _ _ fact556 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact558 : ¬(Subsingleton Bool) :=
  have h1046 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1046
  (by
    let X := Bool
    let h_nontrivial := h1046
    exact (not_subsingleton X))
theorem fact559 : ¬(PreconnectedSpace Bool) :=
  propLogic22 _ _ _ fact553 fact558 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact560 : Countable Bool :=
  propLogic4 _ _ fact551 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact561 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic4 _ _ fact553 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact562 : CountablyCompactSpace Bool :=
  propLogic3 _ _ fact552 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact563 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact564 : SecondCountableTopology Bool :=
  propLogic3 _ _ fact563 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact565 : FirstCountableTopology Bool :=
  propLogic4 _ _ fact564 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact566 : TopologyByExample.FullyT4Space Bool :=
  propLogic3 _ _ fact553 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact567 : TopologyByExample.ScatteredSpace Bool :=
  propLogic3 _ _ fact553 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact568 : T0Space Bool :=
  propLogic3 _ _ fact567 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact569 : TopologyByExample.HasClosedPoint Bool :=
  have h1066 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1066
  have _h1065 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1066
    exact (inferInstance))
  propLogic6 _ _ _ fact552 fact568 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact570 : LindelofSpace Bool :=
  propLogic4 _ _ fact564 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Bool)))
theorem fact571 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic3 _ _ fact553 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact572 : LocallyConnectedSpace Bool :=
  propLogic3 _ _ fact553 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact573 : LocallyPathConnectedSpace Bool :=
  propLogic3 _ _ fact571 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact574 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic3 _ _ fact553 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact575 : NormalSpace Bool :=
  propLogic3 _ _ fact566 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact576 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic0 _ _ fact559 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact577 : PerfectlyNormalSpace Bool :=
  propLogic3 _ _ fact574 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
theorem fact578 : RegularSpace Bool :=
  propLogic3 _ _ fact574 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact579 : TopologicalSpace.SeparableSpace Bool :=
  propLogic3 _ _ fact564 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact580 : SeqCompactSpace Bool :=
  propLogic11 _ _ _ fact552 fact560 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)))
theorem fact581 : SigmaCompactSpace Bool :=
  propLogic3 _ _ fact552 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact582 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic3 _ _ fact553 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact583 : T2Space Bool :=
  propLogic3 _ _ fact574 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact584 : T1Space Bool :=
  propLogic4 _ _ fact583 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact585 : TotallyDisconnectedSpace Bool :=
  propLogic18 _ _ _ _ fact552 fact563 fact561 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact586 : TotallySeparatedSpace Bool :=
  propLogic34 _ _ _ fact582 fact559 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact587 : T25Space Bool :=
  propLogic3 _ _ fact586 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact588 : WeaklyLocallyCompactSpace Bool :=
  propLogic3 _ _ fact553 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact589 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.almostDiscreteSpace
theorem fact590 : TopologyByExample.AnticompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.anticompactSpace
theorem fact591 : ¬(Countable TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_countable
theorem fact592 : ¬(SigmaCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic8 _ _ _ fact590 fact591 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact593 : ¬(CompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact592 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact594 : CompletelyNormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic3 _ _ fact589 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact595 : ¬(R0Space TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_r0Space
theorem fact596 : ¬(RegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic0 _ _ fact595 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact597 : ¬(CompletelyRegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact596 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact598 : ¬(PreconnectedSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_preconnectedSpace
theorem fact599 : ¬(∀ S : Set (Set TopologyByExample.FortissimoSierpinski), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic8 _ _ _ fact589 fact591 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)) (h2 := h2))
theorem fact600 : ¬(∀ s : Set TopologyByExample.FortissimoSierpinski, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.FortissimoSierpinski.not_limitPointCompact
theorem fact601 : ¬(CountablyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact600 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact602 : ¬(SequentialSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_sequentialSpace
theorem fact603 : ¬(FrechetUrysohnSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact602 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact604 : ¬(FirstCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact603 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact605 : LindelofSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.lindelofSpace
theorem fact606 : ¬(LocallyConnectedSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_locallyConnectedSpace
theorem fact607 : ¬(LocallyPathConnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic0 _ _ fact606 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact608 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact596 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact609 : NormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic3 _ _ fact594 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact610 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic0 _ _ fact598 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact611 : ¬(PerfectlyNormalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact595 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact612 : TopologyByExample.ScatteredSpace TopologyByExample.FortissimoSierpinski :=
  propLogic3 _ _ fact589 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact613 : ¬(SecondCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic32 _ _ _ fact612 fact592 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact614 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic0 _ _ fact599 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact615 : T0Space TopologyByExample.FortissimoSierpinski :=
  propLogic3 _ _ fact612 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact616 : ¬(T1Space TopologyByExample.FortissimoSierpinski) :=
  propLogic0 _ _ fact595 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact617 : ¬(T2Space TopologyByExample.FortissimoSierpinski) :=
  propLogic0 _ _ fact616 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact618 : ¬(TotallyDisconnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic0 _ _ fact616 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact619 : ¬(TotallySeparatedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic0 _ _ fact617 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact620 : ¬(T25Space TopologyByExample.FortissimoSierpinski) :=
  propLogic0 _ _ fact617 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact621 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic8 _ _ _ fact605 fact592 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact622 : ¬(ZeroDimensionalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic0 _ _ fact597 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact623 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
theorem fact624 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
theorem fact625 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic12 _ _ _ fact623 fact624 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact626 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic1 _ _ fact624 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact627 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
theorem fact628 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact627 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact629 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
theorem fact630 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact629 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact631 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
theorem fact632 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
theorem fact633 : RegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic7 _ _ _ fact623 fact632 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact634 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic16 _ _ _ fact633 fact624 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact635 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic15 _ _ _ fact632 fact631 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact636 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic12 _ _ _ fact627 fact635 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact637 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact636 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact638 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact631 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact639 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
theorem fact640 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact631 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact641 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
theorem fact642 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact634 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact643 : T0Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact639 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact644 : T1Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact623 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact645 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic11 _ _ _ fact639 fact644 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact646 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic13 _ _ _ fact627 fact643 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact647 : T25Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic9 _ _ _ fact643 fact633 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact648 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact649 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic92 _ _ _ fact648 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact650 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact651 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact652 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic36 _ _ _ fact650 fact651 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact653 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic62 _ _ fact652 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact654 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic95 _ _ _ fact653 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact655 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact656 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact657 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic7 _ _ _ fact655 fact656 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact658 : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic7 _ _ _ fact657 fact656 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact659 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact660 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact661 : CompletelyRegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic101 _ _ _ _ fact659 fact660 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact662 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact658 fact661 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact663 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact664 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact663 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact665 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact666 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact665 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact667 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact664 fact666 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact668 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact664 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact669 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact666 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact670 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact668 fact669 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact671 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact672 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact671 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact673 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact674 : ¬(DiscreteTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic92 _ _ _ fact673 («conditional_rule.sum-discrete» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact675 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
theorem fact676 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic95 _ _ _ fact675 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact677 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic17 _ _ _ fact664 fact648 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact678 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic92 _ _ _ fact677 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact679 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact680 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact679 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact681 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic38 _ _ _ _ fact655 fact680 fact656 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact682 : ¬(LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic12 _ _ _ fact681 fact671 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact683 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic92 _ _ _ fact682 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact684 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact680 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact685 : ¬(LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic15 _ _ _ fact684 fact673 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact686 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic92 _ _ _ fact685 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact687 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic92 _ _ _ fact672 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact688 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact689 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic101 _ _ _ _ fact659 fact660 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact690 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact688 fact689 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact691 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic92 _ _ _ fact671 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact692 : RegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic101 _ _ _ _ fact659 fact660 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact693 : RegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact657 fact692 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact694 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact695 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact696 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic74 _ _ fact695 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem fact697 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact694 fact696 («conditional_rule.sum-scattered» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact698 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact699 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic0 _ _ fact698 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact700 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic92 _ _ _ fact699 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact701 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact702 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic74 _ _ fact650 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
theorem fact703 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact701 fact702 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact704 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact663 fact665 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact705 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic0 _ _ fact677 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact706 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic92 _ _ _ fact705 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact707 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact694 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact708 : T0Space TopologyByExample.RationalSequence :=
  propLogic3 _ _ fact695 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact709 : T0Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic74 _ _ fact708 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact710 : T0Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact707 fact709 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact711 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact655 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact712 : T1Space TopologyByExample.RationalSequence :=
  propLogic4 _ _ fact659 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact713 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic74 _ _ fact712 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact714 : T1Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact711 fact713 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact715 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic102 _ _ _ fact659 fact660 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
theorem fact716 : T2Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact655 fact715 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact717 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic11 _ _ _ fact696 fact713 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact718 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact680 fact717 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact719 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact720 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic4 _ _ fact719 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact721 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic38 _ _ _ _ fact659 fact720 fact660 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact722 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic78 _ _ _ fact721 fact660 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact723 : TotallySeparatedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic13 _ _ _ fact722 fact709 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact724 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact679 fact723 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact725 : T25Space TopologyByExample.FranklinRajagopalan :=
  propLogic3 _ _ fact679 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact726 : T25Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic103 _ _ _ fact659 fact660 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.RationalSequence)))
theorem fact727 : T25Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact725 fact726 («conditional_rule.sum-urysohn» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact728 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic39 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact729 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact728 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact730 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact656 fact729 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact731 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ fact681 fact722 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact732 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact733 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact734 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact733 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact735 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact736 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact735 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact737 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact738 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact739 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic6 _ _ _ fact737 fact738 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact740 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic17 _ _ _ fact739 fact734 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact741 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic20 _ _ _ fact736 fact740 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact742 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact741 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact743 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact737 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact744 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic15 _ _ _ fact743 fact734 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact745 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic14 _ _ _ fact735 fact744 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact746 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact733 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact747 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic6 _ _ _ fact732 fact738 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact748 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic15 _ _ _ fact747 fact746 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact749 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact748 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact750 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact735 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact751 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic11 _ _ _ fact737 fact738 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact752 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic15 _ _ _ fact751 fact746 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact753 : ¬(PerfectlyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact745 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact754 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact749 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact755 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact737 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact756 : SigmaCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact737 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact757 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact738 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact758 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact759 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact760 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact761 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact760 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact762 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact763 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact762 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact764 : CompletelyRegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact761 fact763 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact765 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact758 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact766 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact765 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact767 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact768 : FirstCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact760 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact769 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact770 : TopologyByExample.SubmetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact760 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact771 : TopologyByExample.FunctionallyHausdorffSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact770 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact772 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact760 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact773 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact772 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact774 : TopologyByExample.HasClosedPoint (Set.Ico (0 : ℝ) 1) :=
  have _h1385 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic4 _ _ fact773 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact775 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic0 _ _ fact759 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact776 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact777 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact776 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact778 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact777 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact779 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact767 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact780 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact779 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact781 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact762 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact782 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact760 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact783 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h1402 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic0 _ _ fact769 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact784 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact773 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact785 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ _ fact765 fact783 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact786 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic1 _ _ fact785 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact787 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic0 _ _ fact786 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact788 : T25Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact771 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact789 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic8 _ _ _ fact766 fact775 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact790 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
theorem fact791 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact792 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact793 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact794 : TopologyByExample.RealcompactSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ _ fact791 fact793 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.Helly.Space)))
theorem fact795 : CompletelyRegularSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact794 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact796 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact790 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact797 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact796 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact798 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact799 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact798 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact800 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact801 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact800 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem fact802 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact791 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact803 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact802 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Helly.Space)))
theorem fact804 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic5 _ _ _ fact801 fact799 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact805 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact806 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact805 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact807 : T1Space TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact793 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
theorem fact808 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h1439 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic4 _ _ fact807 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact809 : SigmaCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact791 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact810 : LindelofSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact809 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Helly.Space)))
theorem fact811 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact812 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact811 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact813 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact812 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact814 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact792 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact815 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact814 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact816 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ _ fact791 fact793 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact817 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact791 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact818 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic7 _ _ _ fact793 fact817 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact819 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact798 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact820 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact806 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact821 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic9 _ _ _ fact820 fact802 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact822 : T0Space TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact807 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact823 : ¬(TotallyDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogic8 _ _ _ fact797 fact804 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact824 : ¬(TotallySeparatedSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact823 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)))
theorem fact825 : T25Space TopologyByExample.Helly.Space :=
  propLogic9 _ _ _ fact822 fact818 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact826 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic8 _ _ _ fact813 fact814 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact827 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
theorem fact828 : ¬(CompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic1 _ _ fact827 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact829 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
theorem fact830 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteBroom :=
  propLogic3 _ _ fact829 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact831 : PerfectlyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic3 _ _ fact830 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact832 : CompletelyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact831 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact833 : PreconnectedSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.preconnectedSpace
theorem fact834 : SigmaCompactSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.sigmaCompactSpace
theorem fact835 : LindelofSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact834 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteBroom)))
theorem fact836 : ¬(CountablyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic15 _ _ _ fact835 fact828 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact837 : FirstCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact830 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact838 : T2Space TopologyByExample.InfiniteBroom :=
  propLogic3 _ _ fact830 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteBroom)))
theorem fact839 : T1Space TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact838 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteBroom)))
theorem fact840 : TopologyByExample.HasClosedPoint TopologyByExample.InfiniteBroom :=
  have _h1494 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  propLogic4 _ _ fact839 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.InfiniteBroom)))
theorem fact841 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
theorem fact842 : ¬(IndiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic1 _ _ fact841 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact843 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
theorem fact844 : ¬(LocallyPathConnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic0 _ _ fact843 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact845 : ParacompactSpace TopologyByExample.InfiniteBroom :=
  propLogic3 _ _ fact830 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact846 : NormalSpace TopologyByExample.InfiniteBroom :=
  propLogic7 _ _ _ fact845 fact838 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact847 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteBroom :=
  propLogic9 _ _ _ fact830 fact835 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact848 : ¬(SeqCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic5 _ _ _ fact830 fact828 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact849 : T0Space TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact839 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InfiniteBroom)))
theorem fact850 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
theorem fact851 : ¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic1 _ _ fact850 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact852 : ¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom) :=
  propLogic0 _ _ fact851 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact853 : ¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom) :=
  propLogic8 _ _ _ fact833 fact842 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.InfiniteBroom)))
theorem fact854 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact855 : T2Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact854 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
theorem fact856 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
theorem fact857 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact858 : SigmaCompactSpace TopologyByExample.IrregularLattice :=
  propLogic9 _ _ _ fact856 fact857 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrregularLattice)))
theorem fact859 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact854 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact860 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact861 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact860 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact862 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact861 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact863 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact862 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact864 : ¬(NormalSpace TopologyByExample.IrregularLattice) :=
  propLogic133 _ _ _ _ _ fact855 fact858 fact859 fact863 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.IrregularLattice)))
theorem fact865 : ¬(CompletelyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact864 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact866 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
theorem fact867 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact866 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact868 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact856 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
theorem fact869 : TopologicalSpace.SeparableSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact856 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrregularLattice)))
theorem fact870 : T0Space TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact857 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact871 : T1Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact855 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
theorem fact872 : T25Space TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact854 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.IrregularLattice)))
theorem fact873 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic5 _ _ _ fact855 fact861 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact874 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact875 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := TopologyByExample.omegaOne_not_finitelyManyOrbits
theorem fact876 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact875 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OmegaOne)))
theorem fact877 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic20 _ _ _ fact874 fact876 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact878 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact879 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact880 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1551 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1550 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic4 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact879 h1551
    exact h1550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact881 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1555 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1554 : T2Space TopologyByExample.OmegaOne := propLogic3 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact879 h1555
    exact h1554
theorem fact882 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact883 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ _ fact881 fact882 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact884 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ _ fact883 fact882 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact885 : T1Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact881 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact886 : TopologyByExample.HasIsolatedPoint TopologyByExample.OmegaOne :=
  propLogic94 _ _ _ fact874 fact876 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact887 : ¬(PreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic118 _ _ _ _ fact885 fact886 fact876 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact888 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact889 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact890 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact889 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact891 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact890 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact892 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact893 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact892 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact894 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact893 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact895 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact896 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h1573 : Nonempty TopologyByExample.OmegaOne := inferInstance
  propLogic4 _ _ fact885 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact897 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic17 _ _ _ fact890 fact878 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact898 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic14 _ _ _ fact874 fact894 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact899 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic11 _ _ _ fact874 fact885 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact900 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic14 _ _ _ fact899 fact894 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact901 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic15 _ _ _ fact881 fact898 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact902 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact880 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact903 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic15 _ _ _ fact881 fact877 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact904 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact888 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact905 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact904 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact906 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1594 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h1593 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic9 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact879 fact890 h1594
    exact h1593
theorem fact907 : ¬(SigmaCompactSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact897 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact908 : T0Space TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact874 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact909 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic38 _ _ _ _ fact881 fact899 fact882 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact910 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic13 _ _ _ fact909 fact908 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact911 : T25Space TopologyByExample.OmegaOne :=
  propLogic9 _ _ _ fact908 fact883 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact912 : ¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic75 _ _ fact878 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact913 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic39 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact914 : PreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact913 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
theorem fact915 : CountablyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic74 _ _ fact890 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact916 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact896 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact917 : ¬(LindelofSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic75 _ _ fact897 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact918 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic39 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact919 : SeqCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic74 _ _ fact906 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact920 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic75 _ _ fact907 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact921 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic74 _ _ fact882 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact922 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic23 _ _ fact878 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact923 : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePower.not_completelyNormalSpace
theorem fact924 : CompletelyRegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic24 _ _ fact884 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact925 : ¬(PreconnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic23 _ _ fact887 («conditional_rule.countable-power-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact926 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic24 _ _ fact906 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact927 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact926 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact928 : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact927 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact929 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic24 _ _ fact895 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact930 : TopologyByExample.HasClosedPoint (ℕ → TopologyByExample.OmegaOne) :=
  propLogic27 _ _ fact896 («conditional_rule.countable-power-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact931 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic25 _ _ fact897 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact932 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ _ fact887 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact933 : ¬(LocallyPathConnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic29 _ _ _ fact903 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact934 : ¬(TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic23 _ _ fact893 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact935 : NormalSpace (ℕ → TopologyByExample.OmegaOne) := TopologyByExample.OmegaOnePower.instNormalSpace
theorem fact936 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic23 _ _ fact903 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact937 : ¬(PerfectlyNormalSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact923 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact938 : RegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic24 _ _ fact883 («conditional_rule.countable-power-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact939 : ¬(SecondCountableTopology (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic23 _ _ fact905 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact940 : ¬(TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic23 _ _ fact904 («conditional_rule.countable-power-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact941 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic30 _ _ fact878 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact942 : T0Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic24 _ _ fact908 («conditional_rule.countable-power-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact943 : T1Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic24 _ _ fact885 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact944 : T2Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic24 _ _ fact881 («conditional_rule.countable-power-t2» (X := (TopologyByExample.OmegaOne)))
theorem fact945 : TotallyDisconnectedSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic24 _ _ fact899 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact946 : TotallySeparatedSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic24 _ _ fact910 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact947 : T25Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic24 _ _ fact911 («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact948 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic30 _ _ fact878 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact949 : ZeroDimensionalSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic24 _ _ fact909 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact950 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact951 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact952 : CompactSpace Unit :=
  propLogic121 _ _ _ fact950 fact951 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact953 : Subsingleton Unit := inferInstance
theorem fact954 : IndiscreteTopology Unit :=
  propLogic4 _ _ fact953 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact955 : PerfectlyNormalSpace Unit :=
  propLogic3 _ _ fact954 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact956 : CompletelyNormalSpace Unit :=
  propLogic4 _ _ fact955 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact957 : CountablyCompactSpace Unit :=
  propLogic3 _ _ fact952 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact958 : DiscreteTopology Unit :=
  propLogic4 _ _ fact953 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact959 : ExtremallyDisconnected Unit :=
  propLogic3 _ _ fact958 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact960 : SecondCountableTopology Unit :=
  propLogic3 _ _ fact951 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact961 : FirstCountableTopology Unit :=
  propLogic4 _ _ fact960 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact962 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact963 : T0Space Unit :=
  propLogic3 _ _ fact962 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact964 : TopologyByExample.HasClosedPoint Unit :=
  have _h1698 : Nonempty Unit := inferInstance
  propLogic6 _ _ _ fact952 fact963 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact965 : LocallyConnectedSpace Unit :=
  propLogic3 _ _ fact958 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Unit)))
theorem fact966 : LocallyPathConnectedSpace Unit :=
  propLogic3 _ _ fact954 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (Unit)))
theorem fact967 : TopologyByExample.UltraconnectedSpace Unit :=
  propLogic3 _ _ fact954 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (Unit)))
theorem fact968 : NormalSpace Unit :=
  propLogic4 _ _ fact967 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (Unit)))
theorem fact969 : SeqCompactSpace Unit :=
  propLogic3 _ _ fact954 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact970 : WeaklyLocallyCompactSpace Unit :=
  propLogic3 _ _ fact952 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact971 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic39 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Appert)))
theorem fact972 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact973 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact972 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact974 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic24 _ _ fact973 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact975 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic39 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact976 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact977 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact978 : T2Space TopologyByExample.Appert :=
  propLogic4 _ _ fact977 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact979 : T1Space TopologyByExample.Appert :=
  propLogic4 _ _ fact978 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact980 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact981 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact980 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact982 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic35 _ _ _ _ fact976 fact979 fact981 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact983 : ¬(LocallyCompactSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact982 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact984 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic23 _ _ fact983 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact985 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic14 _ _ _ fact975 fact984 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact986 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic1 _ _ fact985 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact987 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic39 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.Appert)))
theorem fact988 : Countable TopologyByExample.Appert := inferInstance
theorem fact989 : Countable (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic24 _ _ fact988 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Appert)))
theorem fact990 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic39 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.Appert)))
theorem fact991 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact977 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact992 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic14 _ _ _ fact991 fact981 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact993 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic23 _ _ fact992 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact994 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic1 _ _ fact993 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact995 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic6 _ _ _ fact976 fact979 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact996 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic15 _ _ _ fact995 fact981 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact997 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact996 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact998 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic23 _ _ fact997 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Appert)))
theorem fact999 : ¬(FrechetUrysohnSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic25 _ _ fact996 («conditional_rule.open-extension-frechet-urysohn-reflects» (X := (TopologyByExample.Appert)))
theorem fact1000 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic39 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.Appert)))
theorem fact1001 : HereditarilyLindelofSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact988 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.Appert)))
theorem fact1002 : NormalSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact973 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact1003 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact988 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact1004 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic80 _ _ _ _ _ fact1002 fact978 fact1003 fact991 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact1005 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact1004 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact1006 : RegularSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact1005 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact1007 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Appert :=
  propLogic6 _ _ _ fact1001 fact1006 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (TopologyByExample.Appert)))
theorem fact1008 : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic27 _ _ fact1007 («conditional_rule.open-extension-hereditarily-paracompact» (X := (TopologyByExample.Appert)))
theorem fact1009 : ¬(SecondCountableTopology TopologyByExample.Appert) :=
  propLogic0 _ _ fact997 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact1010 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic23 _ _ fact1009 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Appert)))
theorem fact1011 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic1 _ _ fact1010 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1012 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic39 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.Appert)))
theorem fact1013 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic0 _ _ fact992 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact1014 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic23 _ _ fact1013 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.Appert)))
theorem fact1015 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic0 _ _ fact998 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1016 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic39 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.Appert)))
theorem fact1017 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic39 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.Appert)))
theorem fact1018 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic8 _ _ _ fact990 fact998 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1019 : TopologicalSpace.SeparableSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact988 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.Appert)))
theorem fact1020 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic24 _ _ fact1019 («conditional_rule.open-extension-separable» (X := (TopologyByExample.Appert)))
theorem fact1021 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic39 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.Appert)))
theorem fact1022 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic39 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact1023 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact972 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact1024 : T0Space TopologyByExample.Appert :=
  propLogic3 _ _ fact1023 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact1025 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic24 _ _ fact1024 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Appert)))
theorem fact1026 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic61 _ _ _ _ fact989 fact1016 fact1018 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1027 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic137 _ _ _ _ fact971 fact1008 fact999 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1028 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic8 _ _ _ fact987 fact994 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1029 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic0 _ _ fact1027 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1030 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic0 _ _ fact1027 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1031 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic8 _ _ _ fact987 fact1011 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1032 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic39 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1033 : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact1034 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic24 _ _ fact1033 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1035 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic39 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1036 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic39 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1037 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
theorem fact1038 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact1039 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic11 _ _ _ fact1037 fact1038 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1040 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
theorem fact1041 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact1040 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1042 : ¬(LocallyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic14 _ _ _ fact1039 fact1041 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1043 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic23 _ _ fact1042 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1044 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact1042 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1045 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic23 _ _ fact1044 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1046 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic39 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1047 : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
theorem fact1048 : CountablyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic4 _ _ fact1047 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1049 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
theorem fact1050 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact1049 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1051 : ¬(LindelofSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic17 _ _ _ fact1048 fact1050 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1052 : ¬(SecondCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact1051 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1053 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic23 _ _ fact1052 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1054 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
theorem fact1055 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic24 _ _ fact1054 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1056 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic39 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1057 : T0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic4 _ _ fact1038 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1058 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic24 _ _ fact1057 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1059 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic39 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1060 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact1061 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact1062 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic13 _ _ _ fact1060 fact1061 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact1063 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact1062 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact1064 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic50 _ _ _ fact129 fact1063 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1065 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic24 _ _ fact1064 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1066 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have h1876 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h1876
  have _h1875 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1067 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact1068 : FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic50 _ _ _ fact144 fact1067 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1069 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic24 _ _ fact1068 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1070 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic39 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1071 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic39 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1072 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact1073 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact1072 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact1074 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact1073 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact1075 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic50 _ _ _ fact151 fact1074 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1076 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic24 _ _ fact1075 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1077 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic49 _ _ _ fact152 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1078 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic23 _ _ fact1077 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1079 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic39 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1080 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have h1902 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h1902
  have _h1901 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1081 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have h1906 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h1906
  have _h1905 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1082 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact1083 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic47 _ _ _ fact1082 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1084 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic23 _ _ fact1083 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1085 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact1086 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic50 _ _ _ fact156 fact1085 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1087 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic24 _ _ fact1086 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1088 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic39 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1089 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic39 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1090 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact1091 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1090 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1092 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1093 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1923 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h1922 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic4 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact1092 h1923
    exact h1922
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1094 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1927 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1926 : T2Space TopologyByExample.OpenLongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact1092 h1927
    exact h1926
theorem fact1095 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact1096 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic7 _ _ _ fact1094 fact1095 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1097 : CompletelyRegularSpace TopologyByExample.OpenLongRay :=
  propLogic7 _ _ _ fact1096 fact1095 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1098 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact1099 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact1098 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1100 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact1101 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact1102 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact1103 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1102 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact1104 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact1105 : T1Space TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact1094 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact1106 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h1937 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  propLogic4 _ _ fact1105 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact1107 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact1108 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1107 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1109 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact1110 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic32 _ _ _ fact1101 fact1109 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1111 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact1112 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact1111 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1113 : LocallyConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact1112 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1114 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1107 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1115 : NormalSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact1093 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1116 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact1100 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact1117 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1116 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact1118 : ¬(SeqCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact1090 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1119 : ¬(SigmaCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact1110 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenLongRay)))
theorem fact1120 : T0Space TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact1105 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1121 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ _ fact1099 fact1103 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1122 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact1121 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1123 : T25Space TopologyByExample.OpenLongRay :=
  propLogic9 _ _ _ fact1120 fact1096 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact1124 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ _ fact1099 fact1108 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1125 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h1970 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have _h1971 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  propLogic49 _ _ _ fact126 («conditional_rule.product-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1126 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1127 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1126 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1128 : ¬(CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h1976 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic62 _ _ fact1127 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1129 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1130 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic7 _ _ _ fact136 fact1129 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1131 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1132 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1131 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1133 : PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic7 _ _ _ fact137 fact1132 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1134 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h1985 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  propLogic62 _ _ fact140 («conditional_rule.product-countably-compact-first-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1135 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1136 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h1988 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic62 _ _ fact1135 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1137 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1129 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1138 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic16 _ _ _ fact1137 fact1126 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1139 : ¬(LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h1995 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic62 _ _ fact1138 («conditional_rule.product-lindelof-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1140 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1141 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1140 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1142 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic7 _ _ _ fact151 fact1141 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1143 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2002 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have _h2003 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  propLogic49 _ _ _ fact152 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1144 : ¬(NormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2006 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic62 _ _ fact1126 («conditional_rule.product-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1145 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2009 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have _h2010 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  propLogic49 _ _ _ fact154 («conditional_rule.product-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1146 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1127 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1147 : ¬(PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2015 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic62 _ _ fact1146 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1148 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic7 _ _ _ fact155 fact1137 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1149 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1135 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1150 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2022 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic62 _ _ fact1149 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1151 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1152 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic7 _ _ _ fact156 fact1151 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1153 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  propLogic0 _ _ fact1134 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))))
theorem fact1154 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2029 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have _h2030 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  propLogic49 _ _ _ fact125 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1155 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2033 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have _h2034 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  propLogic49 _ _ _ fact163 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1156 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact1157 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact1156 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1158 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact1157 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1159 : ¬(CompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2041 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h2042 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic49 _ _ _ fact1158 («conditional_rule.product-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1160 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1161 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2045 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  propLogic62 _ _ fact1160 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1162 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact1163 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact1164 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic20 _ _ _ fact1162 fact1163 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1165 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact1164 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1166 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact1165 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact1167 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2054 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h2055 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic49 _ _ _ fact1166 («conditional_rule.product-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1168 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instPathPreconnectedSpace
theorem fact1169 : PreconnectedSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact1168 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1170 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1171 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1170 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1172 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1171 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1173 : PreconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact1169 fact1172 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1174 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace
theorem fact1175 : PreirreducibleSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact1174 fact1170 (fun _ _ ↦ «conditional_rule.product-hyperconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1176 : ¬(LindelofSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2068 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic62 _ _ fact1156 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1177 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact1178 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact1177 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1179 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1170 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1180 : LocallyConnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact1178 fact1179 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1181 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact1163 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1182 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact1181 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1183 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2081 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h2082 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic49 _ _ _ fact1182 («conditional_rule.product-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1184 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact1164 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1185 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2087 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic62 _ _ fact1184 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1186 : ¬(RegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2090 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h2091 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic49 _ _ _ fact1165 («conditional_rule.product-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1187 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact1156 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1188 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2096 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic62 _ _ fact1187 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1189 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact1190 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1191 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1190 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1192 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact1189 fact1191 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1193 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact1194 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1195 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic11 _ _ _ fact1194 fact1190 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1196 : SeqCompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact1193 fact1195 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1197 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact1198 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1197 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1199 : T0Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact1162 fact1198 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1200 : ¬(T1Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2111 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h2112 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic49 _ _ _ fact1163 («conditional_rule.product-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1201 : ¬(T2Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2115 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h2116 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic49 _ _ _ fact1181 («conditional_rule.product-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1202 : ¬(TotallyDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact1163 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1203 : ¬(TotallyDisconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2121 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h2122 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic49 _ _ _ fact1202 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1204 : ¬(TotallySeparatedSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact1181 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1205 : ¬(TotallySeparatedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2127 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h2128 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic49 _ _ _ fact1204 («conditional_rule.product-totally-separated» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1206 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact1207 : NormalSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact1206 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact1208 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact1174 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1209 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay :=
  propLogic11 _ _ _ fact1207 fact1208 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LeftRay)))
theorem fact1210 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1211 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic11 _ _ _ fact1210 fact1171 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1212 : TopologyByExample.UltraconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic7 _ _ _ fact1209 fact1211 (fun _ _ ↦ «conditional_rule.product-ultraconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1213 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact1181 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1214 : ¬(T25Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2143 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h2144 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic49 _ _ _ fact1213 («conditional_rule.product-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1215 : ¬(ZeroDimensionalSpace TopologyByExample.LeftRay) :=
  propLogic2 _ _ _ fact1162 fact1204 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LeftRay)))
theorem fact1216 : ¬(ZeroDimensionalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2149 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h2150 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic49 _ _ _ fact1215 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1217 : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
theorem fact1218 : PerfectlyNormalSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1219 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) := TopologyByExample.RadialInterval.not_firstCountableTopology
theorem fact1220 : ¬(CountablyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic12 _ _ _ fact1218 fact1219 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1221 : ¬(CompactSpace TopologyByExample.RadialInterval) :=
  propLogic1 _ _ fact1220 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1222 : CompletelyNormalSpace TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1218 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1223 : NormalSpace TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1222 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1224 : T1Space TopologyByExample.RadialInterval := inferInstance
theorem fact1225 : R0Space TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1224 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RadialInterval)))
theorem fact1226 : CompletelyRegularSpace TopologyByExample.RadialInterval :=
  propLogic7 _ _ _ fact1223 fact1225 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1227 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1228 : PreconnectedSpace TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1227 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1229 : ¬(∀ s : Set TopologyByExample.RadialInterval, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic31 _ _ fact1217 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialInterval)) (h1 := h1))
theorem fact1230 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1218 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialInterval)))
theorem fact1231 : T0Space TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1224 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1232 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialInterval :=
  propLogic6 _ _ _ fact1226 fact1231 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RadialInterval)))
theorem fact1233 : TopologyByExample.HasClosedPoint TopologyByExample.RadialInterval :=
  have _h2175 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic4 _ _ fact1224 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1234 : ¬(LindelofSpace TopologyByExample.RadialInterval) :=
  propLogic0 _ _ fact1229 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialInterval)))
theorem fact1235 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.locallyArcConnectedSpace
theorem fact1236 : LocallyPathConnectedSpace TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1235 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1237 : LocallyConnectedSpace TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1236 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1238 : RegularSpace TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1226 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1239 : ¬(SecondCountableTopology TopologyByExample.RadialInterval) :=
  propLogic0 _ _ fact1219 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1240 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialInterval) :=
  propLogic126 _ _ _ fact1217 fact1230 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RadialInterval)) (h2 := h2))
theorem fact1241 : ¬(SeqCompactSpace TopologyByExample.RadialInterval) :=
  propLogic0 _ _ fact1220 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1242 : ¬(SigmaCompactSpace TopologyByExample.RadialInterval) :=
  propLogic0 _ _ fact1234 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1243 : T25Space TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1232 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1244 : T2Space TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1243 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1245 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic17 _ _ _ fact1218 fact1219 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1246 : SigmaCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact728 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1247 : LindelofSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact1246 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1248 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic36 _ _ _ fact650 fact651 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1249 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact1248 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
theorem fact1250 : ¬(LocallyConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic12 _ _ _ fact721 fact1249 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1251 : ¬(LocallyConnectedSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic62 _ _ fact1250 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1252 : ¬(LocallyPathConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact1250 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1253 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic62 _ _ fact1252 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1254 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic0 _ _ fact675 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1255 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic62 _ _ fact1249 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1256 : ¬(SecondCountableTopology (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic0 _ _ fact675 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1257 : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1258 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem fact1259 : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic12 _ _ _ fact1257 fact1258 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1260 : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem fact1261 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1262 : T1Space TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact1257 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1263 : R0Space TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact1262 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1264 : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic7 _ _ _ fact1261 fact1263 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1265 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
theorem fact1266 : ¬(CountablyCompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1265 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1267 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_scatteredSpace
theorem fact1268 : ¬(DiscreteTopology TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1267 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1269 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1270 : ¬(FirstCountableTopology TopologyByExample.RudinDowker.Space) :=
  propLogic138 _ _ _ _ fact1269 fact1262 fact1268 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1271 : T0Space TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact1262 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1272 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinDowker.Space :=
  propLogic6 _ _ _ fact1264 fact1271 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1273 : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ fact1264 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1274 : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogic11 _ _ _ fact1269 fact1273 (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1275 : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogic0 _ _ fact1260 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1276 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic12 _ _ _ fact1274 fact1275 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1277 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogic6 _ _ _ fact1269 fact1262 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1278 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ fact1277 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1279 : T25Space TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ fact1272 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1280 : Finite Prop := inferInstance
theorem fact1281 : AlexandrovDiscrete Prop :=
  propLogic4 _ _ fact1280 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
theorem fact1282 : CompactSpace Prop :=
  propLogic4 _ _ fact1280 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact1283 : CompletelyNormalSpace Prop := inferInstance
theorem fact1284 : T0Space Prop := inferInstance
theorem fact1285 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact1286 : ¬(R0Space Prop) :=
  propLogic20 _ _ _ fact1284 fact1285 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact1287 : ¬(RegularSpace Prop) :=
  propLogic0 _ _ fact1286 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact1288 : ¬(CompletelyRegularSpace Prop) :=
  propLogic1 _ _ fact1287 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact1289 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact1290 : PreconnectedSpace Prop :=
  propLogic4 _ _ fact1289 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact1291 : Countable Prop :=
  propLogic4 _ _ fact1280 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Prop)))
theorem fact1292 : CountablyCompactSpace Prop :=
  propLogic3 _ _ fact1282 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Prop)))
theorem fact1293 : TopologyByExample.CountablyParacompactSpace Prop :=
  propLogic3 _ _ fact1292 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Prop)))
theorem fact1294 : SecondCountableTopology Prop :=
  propLogic3 _ _ fact1280 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact1295 : FirstCountableTopology Prop :=
  propLogic4 _ _ fact1294 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
theorem fact1296 : LindelofSpace Prop :=
  propLogic4 _ _ fact1294 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Prop)))
theorem fact1297 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact1298 : LocallyConnectedSpace Prop :=
  propLogic4 _ _ fact1297 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact1299 : ¬(T2Space Prop) :=
  propLogic0 _ _ fact1285 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact1300 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic1 _ _ fact1299 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact1301 : NormalSpace Prop :=
  propLogic3 _ _ fact1283 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact1302 : TopologyByExample.PSpace Prop :=
  propLogic3 _ _ fact1281 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (Prop)))
theorem fact1303 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic1 _ _ fact1286 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact1304 : TopologicalSpace.SeparableSpace Prop :=
  propLogic3 _ _ fact1294 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Prop)))
theorem fact1305 : SeqCompactSpace Prop :=
  propLogic11 _ _ _ fact1282 fact1291 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Prop)))
theorem fact1306 : SigmaCompactSpace Prop :=
  propLogic3 _ _ fact1282 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Prop)))
theorem fact1307 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic0 _ _ fact1285 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact1308 : ¬(TotallySeparatedSpace Prop) :=
  propLogic0 _ _ fact1299 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact1309 : ¬(T25Space Prop) :=
  propLogic0 _ _ fact1299 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact1310 : WeaklyLocallyCompactSpace Prop :=
  propLogic3 _ _ fact1282 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Prop)))
theorem fact1311 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic2 _ _ _ fact1284 fact1308 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact1312 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
theorem fact1313 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
theorem fact1314 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic131 _ _ _ fact1312 fact1313 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
theorem fact1315 : CompactSpace (Ultrafilter ℕ) := inferInstance
theorem fact1316 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
theorem fact1317 : T2Space (Ultrafilter ℕ) := inferInstance
theorem fact1318 : TopologyByExample.RealcompactSpace (Ultrafilter ℕ) :=
  propLogic6 _ _ _ fact1315 fact1317 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (Ultrafilter ℕ)))
theorem fact1319 : CompletelyRegularSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1318 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (Ultrafilter ℕ)))
theorem fact1320 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1315 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
theorem fact1321 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
theorem fact1322 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic1 _ _ fact1321 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
theorem fact1323 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
theorem fact1324 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic53 _ _ _ _ fact1315 fact1317 fact1314 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Ultrafilter ℕ)))
theorem fact1325 : NormalSpace (Ultrafilter ℕ) :=
  propLogic6 _ _ _ fact1315 fact1317 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Ultrafilter ℕ)))
theorem fact1326 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
theorem fact1327 : ¬(TopologyByExample.UltraconnectedSpace (Ultrafilter ℕ)) :=
  propLogic8 _ _ _ fact1315 fact1326 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
theorem fact1328 : ¬(TopologyByExample.StronglyConnectedSpace (Ultrafilter ℕ)) :=
  propLogic21 _ _ _ fact1325 fact1327 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (Ultrafilter ℕ)))
theorem fact1329 : ¬(PreirreducibleSpace (Ultrafilter ℕ)) :=
  propLogic1 _ _ fact1328 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Ultrafilter ℕ)))
theorem fact1330 : SigmaCompactSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1315 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Ultrafilter ℕ)))
theorem fact1331 : LindelofSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1330 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Ultrafilter ℕ)))
theorem fact1332 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic11 _ _ _ fact1323 fact1317 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)))
theorem fact1333 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1332 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)))
theorem fact1334 : ¬(LocallyConnectedSpace (Ultrafilter ℕ)) :=
  propLogic14 _ _ _ fact1333 fact1322 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact1335 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic6 _ _ _ fact1323 fact1317 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
theorem fact1336 : TopologyByExample.TotallyPathDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1335 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Ultrafilter ℕ)))
theorem fact1337 : ¬(LocallyPathConnectedSpace (Ultrafilter ℕ)) :=
  propLogic15 _ _ _ fact1336 fact1322 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact1338 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1315 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact1339 : RegularSpace (Ultrafilter ℕ) :=
  propLogic7 _ _ _ fact1317 fact1338 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
theorem fact1340 : ¬(SecondCountableTopology (Ultrafilter ℕ)) :=
  propLogic0 _ _ fact1324 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Ultrafilter ℕ)))
theorem fact1341 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
theorem fact1342 : T1Space (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1317 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)))
theorem fact1343 : T0Space (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1342 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Ultrafilter ℕ)))
theorem fact1344 : T25Space (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1332 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Ultrafilter ℕ)))
theorem fact1345 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic38 _ _ _ _ fact1317 fact1333 fact1338 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
theorem fact1346 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1347 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic47 _ _ _ fact1346 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1348 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic25 _ _ fact1347 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1349 : ¬(CompactSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic47 _ _ _ fact1348 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1350 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic49 _ _ _ fact307 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1351 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic25 _ _ fact1350 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1352 : ¬(CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic47 _ _ _ fact1351 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1353 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact1354 : RegularSpace Circle :=
  propLogic3 _ _ fact1353 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact1355 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1356 : WeaklyLocallyCompactSpace Circle :=
  propLogic3 _ _ fact1355 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact1357 : CompletelyRegularSpace Circle :=
  propLogic7 _ _ _ fact1354 fact1356 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)))
theorem fact1358 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1359 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2379 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h2378 : T2Space TopologyByExample.LongLine := propLogic3 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1358 h2379
    exact h2378
theorem fact1360 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1361 : RegularSpace TopologyByExample.LongLine :=
  propLogic7 _ _ _ fact1359 fact1360 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1362 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic7 _ _ _ fact1361 fact1360 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1363 : CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact309 fact1362 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1364 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ fact1363 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1365 : CompletelyRegularSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic50 _ _ _ fact1357 fact1364 («conditional_rule.sum-completely-regular» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1366 : ¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  have _h2386 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h2387 : Nonempty (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1367 : CountablyCompactSpace Circle :=
  propLogic3 _ _ fact1355 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact1368 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1369 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1368 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1370 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact175 fact1369 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1371 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic24 _ _ fact1370 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1372 : CountablyCompactSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic50 _ _ _ fact1367 fact1371 («conditional_rule.sum-countably-compact» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1373 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic49 _ _ _ fact179 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1374 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic23 _ _ fact1373 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1375 : ¬(FirstCountableTopology ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic47 _ _ _ fact1374 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1376 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic17 _ _ _ fact1369 fact1346 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1377 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic47 _ _ _ fact1376 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1378 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic23 _ _ fact1377 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1379 : ¬(LindelofSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic47 _ _ _ fact1378 («conditional_rule.sum-lindelof» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1380 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact1381 : LocallyPathConnectedSpace Circle :=
  propLogic3 _ _ fact1380 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact1382 : LocallyConnectedSpace Circle :=
  propLogic4 _ _ fact1381 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Circle)))
theorem fact1383 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1384 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1383 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1385 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1384 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1386 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact317 fact1385 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1387 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1386 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1388 : LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic50 _ _ _ fact1382 fact1387 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1389 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact316 fact1384 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1390 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic27 _ _ fact1389 («conditional_rule.uniform-cone-locally-path-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1391 : LocallyPathConnectedSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic50 _ _ _ fact1381 fact1390 («conditional_rule.sum-locally-path-connected» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1392 : T2Space Circle :=
  propLogic3 _ _ fact1353 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact1393 : NormalSpace Circle :=
  propLogic6 _ _ _ fact1355 fact1392 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1394 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2442 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2441 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic4 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1358 h2442
    exact h2441
theorem fact1395 : NormalSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1394 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1396 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact320 fact1395 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1397 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1369 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1398 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact312 fact1397 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1399 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic70 _ _ _ fact1396 fact1398 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1400 : NormalSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic50 _ _ _ fact1393 fact1399 («conditional_rule.sum-normal» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1401 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  have _h2452 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h2453 : Nonempty (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1402 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic49 _ _ _ fact318 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1403 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic23 _ _ fact1402 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1404 : ¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic47 _ _ _ fact1403 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1405 : RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact321 fact1361 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1406 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1405 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1407 : RegularSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic50 _ _ _ fact1354 fact1406 («conditional_rule.sum-regular» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1408 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic49 _ _ _ fact191 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1409 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic25 _ _ fact1408 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1410 : ¬(SecondCountableTopology ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic47 _ _ _ fact1409 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1411 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact1412 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic0 _ _ fact1411 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact1413 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic47 _ _ _ fact1412 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1414 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic23 _ _ fact1413 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1415 : ¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic47 _ _ _ fact1414 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1416 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic49 _ _ _ fact194 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1417 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic23 _ _ fact1416 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1418 : ¬(SeqCompactSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic47 _ _ _ fact1417 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1419 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic0 _ _ fact1376 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1420 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic47 _ _ _ fact1419 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1421 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic23 _ _ fact1420 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1422 : ¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic47 _ _ _ fact1421 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1423 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic68 _ _ fact1347 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1424 : ¬(WeaklyLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic47 _ _ _ fact1423 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1425 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic47 _ _ _ fact1346 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1426 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1427 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic49 _ _ _ fact1426 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1428 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1429 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1430 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic6 _ _ _ fact1428 fact1429 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1431 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1430 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1432 : CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1431 fact1362 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1433 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1428 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1434 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1433 fact1369 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1435 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1433 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1436 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1435 fact1397 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1437 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1438 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact1439 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1437 fact1438 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1440 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic47 _ _ _ fact1376 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1441 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1442 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1441 fact1385 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1443 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1444 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic49 _ _ _ fact1443 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1445 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 _ _ fact1426 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1446 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1445 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1447 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic49 _ _ _ fact1446 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1448 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic6 _ _ _ fact1428 fact1429 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1449 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1448 fact1395 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1450 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic49 _ _ _ fact1445 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1451 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1428 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1452 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ _ fact1429 fact1451 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1453 : RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1452 fact1361 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1454 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1455 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1454 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1456 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic49 _ _ _ fact1455 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1457 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic49 _ _ _ fact1454 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1458 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1437 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1459 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1458 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1460 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic9 _ _ _ fact1459 fact1433 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1461 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1460 fact1368 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1462 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic47 _ _ _ fact1419 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1463 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1429 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1464 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1463 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1465 : T1Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1359 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1466 : T0Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1465 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1467 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1464 fact1466 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1468 : T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1463 fact1465 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1469 : T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1429 fact1359 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1470 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic9 _ _ _ fact1464 fact1452 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1471 : T25Space TopologyByExample.LongLine :=
  propLogic9 _ _ _ fact1466 fact1361 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1472 : T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1470 fact1471 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1473 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic49 _ _ _ fact1158 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1474 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic64 _ _ _ fact1473 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1475 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic67 _ _ _ fact307 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1476 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic49 _ _ _ fact1166 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1477 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic64 _ _ _ fact1476 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1478 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact1193 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1479 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic39 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1480 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1478 fact1479 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1481 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic65 _ _ _ fact175 fact1480 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1482 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact1478 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1483 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic39 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1484 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1482 fact1483 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1485 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic65 _ _ _ fact312 fact1484 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1486 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic67 _ _ _ fact179 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1487 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic49 _ _ _ fact1156 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1488 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic64 _ _ _ fact1487 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1489 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1490 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic24 _ _ fact1489 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1491 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1178 fact1490 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1492 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic65 _ _ _ fact317 fact1491 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1493 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h2623 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2623
  (by
    let X := ℕ
    let h_infinite := h2623
    exact (inferInstance))
theorem fact1494 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h2625 : Countable ℕ := inferInstance
  let : Countable ℕ := h2625
  have h2626 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2626
  (by
    let X := ℕ
    let h_countable := h2625
    let h_infinite := h2626
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1495 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic21 _ _ _ fact1493 fact1494 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1496 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic23 _ _ fact1495 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1497 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic47 _ _ _ fact1496 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1498 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic64 _ _ _ fact1497 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1499 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic67 _ _ _ fact319 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1500 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic39 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1501 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1207 fact1500 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1502 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic65 _ _ _ fact320 fact1501 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1503 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic67 _ _ _ fact318 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1504 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic49 _ _ _ fact1165 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1505 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic64 _ _ _ fact1504 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1506 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic67 _ _ _ fact191 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1507 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1508 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic24 _ _ fact1507 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1509 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1189 fact1508 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1510 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic65 _ _ _ fact322 fact1509 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1511 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic67 _ _ _ fact194 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1512 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic49 _ _ _ fact1157 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1513 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic64 _ _ _ fact1512 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1514 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1515 : T0Space (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1514 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1516 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic24 _ _ fact1515 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1517 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1162 fact1516 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1518 : T0Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic65 _ _ _ fact197 fact1517 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1519 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic49 _ _ _ fact1163 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1520 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic64 _ _ _ fact1519 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1521 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic49 _ _ _ fact1181 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1522 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic64 _ _ _ fact1521 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1523 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic49 _ _ _ fact1213 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1524 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic64 _ _ _ fact1523 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1525 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact1526 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic39 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1527 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1525 fact1526 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1528 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic65 _ _ _ fact203 fact1527 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1529 : ¬(CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic47 _ _ _ fact1158 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1530 : ¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic49 _ _ _ fact792 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1531 : ¬(CompletelyRegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic47 _ _ _ fact1166 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1532 : CountablyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact802 fact1478 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1533 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact1534 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact805 fact1533 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1535 : TopologyByExample.HasClosedPoint ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic46 _ _ _ fact808 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1536 : ¬(LindelofSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic47 _ _ _ fact1156 («conditional_rule.sum-lindelof» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1537 : LocallyConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact813 fact1178 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1538 : LocallyPathConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact812 fact1177 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1539 : NormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact816 fact1207 («conditional_rule.sum-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1540 : ¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic49 _ _ _ fact814 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1541 : ¬(RegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic47 _ _ _ fact1165 («conditional_rule.sum-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1542 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic49 _ _ _ fact819 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1543 : TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact800 fact1189 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1544 : SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact821 fact1193 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1545 : ¬(SigmaCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic47 _ _ _ fact1157 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1546 : WeaklyLocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact817 fact1525 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1547 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic25 _ _ fact126 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1548 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic24 _ _ fact128 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1549 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact1548 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1550 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic69 _ _ fact136 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1551 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic39 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1552 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact1551 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1553 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic23 _ _ fact140 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1554 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic24 _ _ fact144 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1555 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic39 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1556 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic24 _ _ fact139 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1557 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic3 _ _ fact151 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1558 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic25 _ _ fact152 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1559 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic3 _ _ fact155 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1560 : T2Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic3 _ _ fact131 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1561 : SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic3 _ _ fact138 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1562 : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic139 _ _ _ _ fact1559 fact1560 fact1561 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1563 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic70 _ _ _ fact132 fact141 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1564 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic24 _ _ fact156 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1565 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic23 _ _ fact157 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1566 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic23 _ _ fact125 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1567 : T0Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic69 _ _ fact159 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1568 : T1Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic69 _ _ fact134 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1569 : T25Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic69 _ _ fact162 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1570 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic68 _ _ fact126 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1571 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact1572 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact1573 : ¬(Finite (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact1572 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1574 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic21 _ _ _ fact1571 fact1573 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1575 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic25 _ _ fact1574 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1576 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h2781 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2781
  (by
    let X := ℝ
    let h_uncountable := h2781
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact1577 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact1576 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1578 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
theorem fact1579 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have h2787 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2787
  have _h2786 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2787
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic4 _ _ fact1578 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1580 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic17 _ _ _ fact1579 fact1574 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1581 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic20 _ _ _ fact1577 fact1580 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1582 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1581 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1583 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic25 _ _ fact1582 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1584 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic39 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1585 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact1584 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))))
theorem fact1586 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact1587 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic15 _ _ _ fact1586 fact1574 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1588 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic23 _ _ fact1587 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1589 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic6 _ _ _ fact1571 fact1578 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1590 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact1572 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1591 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic15 _ _ _ fact1589 fact1590 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1592 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1591 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1593 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic23 _ _ fact1592 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1594 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic24 _ _ fact1586 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1595 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact1576 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1596 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact1595 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1597 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact1589 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1598 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic15 _ _ _ fact1597 fact1590 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1599 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic25 _ _ fact1598 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1600 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic25 _ _ fact1581 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1601 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic14 _ _ _ fact1576 fact1587 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1602 : ¬(PerfectlyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact1601 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1603 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic23 _ _ fact1602 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1604 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h2835 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2835
  (by
    let X := ℝ
    let h_uncountable := h2835
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact1605 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1604 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1606 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic25 _ _ fact1605 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1607 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic23 _ _ fact1604 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1608 : ¬(Countable (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1604 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1609 : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic8 _ _ _ fact1571 fact1608 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1610 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic23 _ _ fact1609 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1611 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact1578 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1612 : T0Space (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic69 _ _ fact1611 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1613 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic68 _ _ fact1574 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1614 : ¬(CompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic62 _ _ fact922 («conditional_rule.uniform-cone-compact-reflection» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1615 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic62 _ _ fact923 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1616 : CompletelyRegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic72 _ _ fact924 («conditional_rule.uniform-cone-completely-regular» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1617 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic39 _ («conditional_rule.uniform-cone-path-connected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1618 : PreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact1617 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1619 : CountablyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic74 _ _ fact927 («conditional_rule.uniform-cone-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1620 : FirstCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic74 _ _ fact929 («conditional_rule.uniform-cone-first-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1621 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic39 _ («conditional_rule.uniform-cone-has-closed-point» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1622 : ¬(LindelofSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic75 _ _ fact931 («conditional_rule.uniform-cone-lindelof» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1623 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic62 _ _ fact932 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1624 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic62 _ _ fact934 («conditional_rule.uniform-cone-metrizable-reflection» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1625 : NormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic78 _ _ _ fact935 fact928 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1626 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic75 _ _ fact937 («conditional_rule.uniform-cone-perfectly-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1627 : RegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact938 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1628 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic62 _ _ fact939 («conditional_rule.uniform-cone-second-countable-reflection» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1629 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic75 _ _ fact940 («conditional_rule.uniform-cone-separable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1630 : SeqCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic74 _ _ fact926 («conditional_rule.uniform-cone-sequentially-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1631 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic75 _ _ fact941 («conditional_rule.uniform-cone-sigma-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1632 : T0Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic72 _ _ fact942 («conditional_rule.uniform-cone-t0» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1633 : T1Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic72 _ _ fact943 («conditional_rule.uniform-cone-t1» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1634 : T2Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact944 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1635 : T25Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic72 _ _ fact947 («conditional_rule.uniform-cone-urysohn» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1636 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic68 _ _ fact922 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1637 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic49 _ _ _ fact126 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1638 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic25 _ _ fact1637 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1639 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1640 : PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact128 fact1639 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1641 : PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ _ fact1640 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1642 : CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic4 _ _ fact1641 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1643 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1639 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1644 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1643 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1645 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact1646 : R0Space TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1645 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1647 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic7 _ _ _ fact1644 fact1646 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1648 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact136 fact1647 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1649 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic69 _ _ fact1648 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1650 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic39 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1651 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic4 _ _ fact1650 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1652 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic49 _ _ _ fact140 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1653 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic23 _ _ fact1652 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1654 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact1655 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic47 _ _ _ fact1654 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1656 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic23 _ _ fact1655 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1657 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1658 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1657 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1659 : LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact139 fact1658 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1660 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ _ fact1659 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1661 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.locallyArcConnectedSpace
theorem fact1662 : LocallyPathConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1661 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1663 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1662 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1664 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact151 fact1663 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1665 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic3 _ _ fact1664 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1666 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic49 _ _ _ fact152 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1667 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic25 _ _ fact1666 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1668 : NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact132 fact1644 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1669 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1639 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1670 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact141 fact1669 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1671 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic70 _ _ _ fact1668 fact1670 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1672 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1647 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1673 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact155 fact1672 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1674 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic3 _ _ fact1673 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1675 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic0 _ _ fact1654 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1676 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic47 _ _ _ fact1675 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1677 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic25 _ _ fact1676 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1678 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1679 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact156 fact1678 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1680 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ _ fact1679 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1681 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic49 _ _ _ fact157 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1682 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic23 _ _ fact1681 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1683 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic49 _ _ _ fact125 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1684 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic23 _ _ fact1683 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1685 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic68 _ _ fact1637 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1686 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic47 _ _ _ fact1158 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1687 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic25 _ _ fact1686 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1688 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic49 _ _ _ fact1426 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1689 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic25 _ _ fact1688 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1690 : ¬(CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic47 _ _ _ fact1166 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1691 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic68 _ _ fact1690 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1692 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1433 fact1478 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1693 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic24 _ _ fact1692 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1694 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1437 fact1533 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1695 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic24 _ _ fact1694 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1696 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic47 _ _ _ fact1156 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1697 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic23 _ _ fact1696 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1698 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1441 fact1178 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1699 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic3 _ _ fact1698 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1700 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic49 _ _ _ fact1443 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1701 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic25 _ _ fact1700 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1702 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic49 _ _ _ fact1446 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1703 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic25 _ _ fact1702 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1704 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1448 fact1207 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1705 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1435 fact1482 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1706 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic70 _ _ _ fact1704 fact1705 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1707 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic49 _ _ _ fact1445 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1708 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic23 _ _ fact1707 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1709 : ¬(RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic47 _ _ _ fact1165 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1710 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic25 _ _ fact1709 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1711 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic49 _ _ _ fact1455 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1712 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic25 _ _ fact1711 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1713 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic49 _ _ _ fact1454 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1714 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic23 _ _ fact1713 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1715 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1460 fact1193 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1716 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic24 _ _ fact1715 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1717 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic47 _ _ _ fact1157 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1718 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic23 _ _ fact1717 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1719 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1464 fact1162 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1720 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ fact1719 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1721 : ¬(T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic47 _ _ _ fact1163 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1722 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic68 _ _ fact1721 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1723 : ¬(T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic47 _ _ _ fact1181 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1724 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic25 _ _ fact1723 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1725 : ¬(T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic47 _ _ _ fact1213 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1726 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic68 _ _ fact1725 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1727 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic68 _ _ fact1686 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1728 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic25 _ _ fact1474 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1729 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic25 _ _ fact1475 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1730 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic68 _ _ fact1477 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1731 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic24 _ _ fact1481 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1732 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic23 _ _ fact1486 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1733 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic23 _ _ fact1488 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1734 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic3 _ _ fact1492 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1735 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic25 _ _ fact1498 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1736 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic25 _ _ fact1499 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1737 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic70 _ _ _ fact1502 fact1485 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1738 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic23 _ _ fact1503 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1739 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic25 _ _ fact1505 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1740 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic25 _ _ fact1506 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1741 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic24 _ _ fact1510 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1742 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic23 _ _ fact1511 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1743 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic23 _ _ fact1513 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1744 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic69 _ _ fact1518 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1745 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic68 _ _ fact1520 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1746 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic25 _ _ fact1522 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1747 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic68 _ _ fact1524 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1748 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic68 _ _ fact1474 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1749 : ZeroDimensionalSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instZeroDimensionalSpace
theorem fact1750 : T0Space TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instT0Space
theorem fact1751 : TotallySeparatedSpace TopologyByExample.VaughanSpace :=
  propLogic13 _ _ _ fact1749 fact1750 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.VaughanSpace)))
theorem fact1752 : T2Space TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1751 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1753 : ¬(NormalSpace TopologyByExample.VaughanSpace) := TopologyByExample.VaughanSpace.not_normalSpace
theorem fact1754 : ¬(CompactSpace TopologyByExample.VaughanSpace) :=
  propLogic12 _ _ _ fact1752 fact1753 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1755 : ¬(CompletelyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1753 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1756 : CompletelyRegularSpace TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1749 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1757 : TotallyDisconnectedSpace TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1751 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1758 : ¬(TopologyByExample.FullyT4Space TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1753 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1759 : ¬(DiscreteTopology TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1758 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.VaughanSpace)))
theorem fact1760 : ¬(PreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic12 _ _ _ fact1757 fact1759 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.VaughanSpace)))
theorem fact1761 : ¬(∀ S : Set (Set TopologyByExample.VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.VaughanSpace.not_countableChainCondition
theorem fact1762 : ∀ s : Set TopologyByExample.VaughanSpace, s.Countable → IsCompact (closure s) := fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs
theorem fact1763 : CountablyCompactSpace TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1762 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.VaughanSpace)) (h1 := h1))
theorem fact1764 : FirstCountableTopology TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instFirstCountableTopology
theorem fact1765 : FrechetUrysohnSpace TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1764 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1766 : RegularSpace TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1756 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1767 : ¬(LindelofSpace TopologyByExample.VaughanSpace) :=
  propLogic16 _ _ _ fact1766 fact1753 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1768 : ¬(PerfectlyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic0 _ _ fact1755 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1769 : ¬(LocallyConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic12 _ _ _ fact1749 fact1768 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1770 : ¬(LocallyPathConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic0 _ _ fact1769 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1771 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic0 _ _ fact1760 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1772 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.VaughanSpace) :=
  propLogic0 _ _ fact1761 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.VaughanSpace)))
theorem fact1773 : ¬(SecondCountableTopology TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1772 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1774 : SequentialSpace TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1765 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VaughanSpace)))
theorem fact1775 : SeqCompactSpace TopologyByExample.VaughanSpace :=
  propLogic9 _ _ _ fact1774 fact1763 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1776 : ¬(SigmaCompactSpace TopologyByExample.VaughanSpace) :=
  propLogic0 _ _ fact1767 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1777 : T1Space TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1752 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1778 : T25Space TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1751 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1779 : WeaklyLocallyCompactSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instWeaklyLocallyCompactSpace
theorem fact1780 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic39 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact1781 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic104 _ _ _ _ _ fact147 fact1780 fact126 («conditional_rule.wedge-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1782 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic24 _ _ fact1643 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1783 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic106 _ _ _ _ _ fact147 fact1780 fact129 fact1782 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1784 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h3168 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1785 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic105 _ _ _ _ _ fact147 fact1780 fact1784 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1786 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic39 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1787 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic106 _ _ _ _ _ fact147 fact1780 fact137 fact1786 («conditional_rule.wedge-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1788 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic104 _ _ _ _ _ fact147 fact1780 fact140 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1789 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic23 _ _ fact1654 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1790 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic105 _ _ _ _ _ fact147 fact1780 fact1789 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1791 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic39 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1792 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic107 _ _ _ _ _ fact147 fact1780 fact139 fact1791 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1793 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic24 _ _ fact1663 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1794 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic107 _ _ _ _ _ fact147 fact1780 fact151 fact1793 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1795 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic108 _ _ _ _ _ fact147 fact1780 fact152 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1796 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic39 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1797 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic107 _ _ _ _ _ fact147 fact1780 fact132 fact1796 («conditional_rule.wedge-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1798 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic108 _ _ _ _ _ fact147 fact1780 fact154 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1799 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h3199 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1800 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic109 _ _ _ _ _ fact147 fact1780 fact1799 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1801 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h3204 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1802 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic109 _ _ _ _ _ fact147 fact1780 fact1801 («conditional_rule.wedge-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1803 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic23 _ _ fact1675 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1804 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic109 _ _ _ _ _ fact147 fact1780 fact1803 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1805 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic24 _ _ fact1678 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1806 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic107 _ _ _ _ _ fact147 fact1780 fact156 fact1805 («conditional_rule.wedge-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1807 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic108 _ _ _ _ _ fact147 fact1780 fact157 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1808 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic108 _ _ _ _ _ fact147 fact1780 fact125 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1809 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic108 _ _ _ _ _ fact147 fact1780 fact163 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1810 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h3223 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic4 _ _ fact1465 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact1811 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic39 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1812 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic132 _ _ _ _ _ fact1810 fact1811 fact1346 («conditional_rule.wedge-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1813 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h3232 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3232
  have _h3231 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3232
    exact (inferInstance))
  propLogic25 _ _ fact1582 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1814 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic23 _ _ fact1813 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1815 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic71 _ _ _ _ _ fact1810 fact1811 fact1814 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1816 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h3240 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3240
  have h3239 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h3240
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h3239
  have h3242 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3242
  have h3241 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3242
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h3241
  have _h3238 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1817 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic71 _ _ _ _ _ fact1810 fact1811 fact1816 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1818 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic39 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1819 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic73 _ _ _ _ _ fact1810 fact1811 fact1369 fact1818 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1820 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h3253 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3253
  have _h3252 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3253
    exact (inferInstance))
  propLogic25 _ _ fact1592 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1821 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic23 _ _ fact1820 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1822 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic71 _ _ _ _ _ fact1810 fact1811 fact1821 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1823 : ¬(LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic77 _ _ _ _ _ fact1810 fact1811 fact1376 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1824 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact482 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1825 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1824 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact1826 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic6 _ _ _ fact1595 fact1825 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1827 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic24 _ _ fact1826 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1828 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic79 _ _ _ _ _ fact1810 fact1811 fact1385 fact1827 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1829 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h3273 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3273
  have _h3272 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h3273
    exact (TopologyByExample.CocountableTopology.nonempty))
  have h3275 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3275
  have _h3274 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3275
    exact (inferInstance))
  propLogic58 _ _ _ fact1598 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1830 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic23 _ _ fact1829 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1831 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic76 _ _ _ _ _ fact1810 fact1811 fact1830 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1832 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact1833 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact1832 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact1834 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic77 _ _ _ _ _ fact1810 fact1811 fact1833 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1835 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic39 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1836 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic79 _ _ _ _ _ fact1810 fact1811 fact1395 fact1835 («conditional_rule.wedge-normal» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1837 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic77 _ _ _ _ _ fact1810 fact1811 fact1832 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1838 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h3293 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3293
  have h3292 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h3293
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h3292
  have h3295 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3295
  have h3294 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3295
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h3294
  have _h3291 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1839 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic76 _ _ _ _ _ fact1810 fact1811 fact1838 («conditional_rule.wedge-regular» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1840 : ¬(SecondCountableTopology TopologyByExample.LongLine) :=
  propLogic1 _ _ fact1412 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongLine)))
theorem fact1841 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic77 _ _ _ _ _ fact1810 fact1811 fact1840 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1842 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic77 _ _ _ _ _ fact1810 fact1811 fact1412 («conditional_rule.wedge-separable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1843 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic39 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1844 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic79 _ _ _ _ _ fact1810 fact1811 fact1368 fact1843 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1845 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic77 _ _ _ _ _ fact1810 fact1811 fact1419 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1846 : ¬(T0Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h3314 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3314
  have _h3313 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h3314
    exact (TopologyByExample.CocountableTopology.nonempty))
  have h3316 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3316
  have _h3315 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3316
    exact (inferInstance))
  propLogic59 _ _ _ fact509 («conditional_rule.product-t0» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1847 : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic23 _ _ fact1846 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1848 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic76 _ _ _ _ _ fact1810 fact1811 fact1847 («conditional_rule.wedge-t0» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1849 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h3324 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3324
  have h3323 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h3324
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h3323
  have h3326 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3326
  have h3325 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3326
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h3325
  have _h3322 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1850 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic76 _ _ _ _ _ fact1810 fact1811 fact1849 («conditional_rule.wedge-t1» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1851 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h3333 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3333
  have h3332 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h3333
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h3332
  have h3335 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3335
  have h3334 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3335
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h3334
  have _h3331 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1852 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic76 _ _ _ _ _ fact1810 fact1811 fact1851 («conditional_rule.wedge-t2» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1853 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h3342 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3342
  have h3341 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h3342
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h3341
  have h3344 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3344
  have h3343 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3344
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h3343
  have _h3340 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1854 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic76 _ _ _ _ _ fact1810 fact1811 fact1853 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared03
