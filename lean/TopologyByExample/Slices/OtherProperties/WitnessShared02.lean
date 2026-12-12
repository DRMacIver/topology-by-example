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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
import TopologyByExample.Spaces.ArensPlane
public import TopologyByExample.Spaces.ArensSquare
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedDiameter
public import TopologyByExample.Spaces.DeletedIntegerContinuum
public import TopologyByExample.Spaces.DeletedOrdinalFunctions
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleOriginPlane
public import TopologyByExample.Spaces.DoubledDiscreteReals
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.IntervalTwoPoints
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLexicographicProduct
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PosetTwoZeros
import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
import TopologyByExample.Spaces.ScottArensBernsteinSpace
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.DeletedDiscArcs
import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubleOriginPlaneArcs
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.EuclideanEmbedding
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FixedPlanes
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomotopyMoreLong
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
public import TopologyByExample.Theorems.MiscMoreRadial
public import TopologyByExample.Theorems.MoreCompressions
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrdinalRayArcs
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialMetricArcs
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.SeparableCompression
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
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
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 02).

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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared02
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_pseudocompactSpace
theorem fact1 : ¬(CountablyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
theorem fact2 : ¬(CompactSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact3 : T2Space TopologyByExample.ArensSquare := inferInstance
theorem fact4 : Countable TopologyByExample.ArensSquare := inferInstance
theorem fact5 : SigmaCompactSpace TopologyByExample.ArensSquare :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact6 : TotallyDisconnectedSpace TopologyByExample.ArensSquare := inferInstance
theorem fact7 : T1Space TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSquare)))
theorem fact8 : T0Space TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ArensSquare)))
theorem fact9 : ¬(T25Space TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_t25Space
theorem fact10 : ¬(TotallySeparatedSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact11 : ¬(ZeroDimensionalSpace TopologyByExample.ArensSquare) :=
  propLogic26 _ _ _ fact8 fact10 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSquare)))
theorem fact12 : ¬(NormalSpace TopologyByExample.ArensSquare) :=
  propLogic116 _ _ _ _ _ fact3 fact5 fact6 fact11 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.ArensSquare)))
theorem fact13 : ¬(CompletelyNormalSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ArensSquare)))
theorem fact14 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact15 : ¬(CompletelyRegularSpace TopologyByExample.ArensSquare) :=
  propLogic20 _ _ _ fact8 fact14 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ArensSquare)))
theorem fact16 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
theorem fact17 : ¬(PreconnectedSpace TopologyByExample.ArensSquare) :=
  propLogic30 _ _ _ fact4 fact16 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.ArensSquare)))
theorem fact18 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition19 : Nonempty TopologyByExample.ArensSquare := by
  have h30 : Nonempty TopologyByExample.ArensSquare := ⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ArensSquare.isArensSet.left_mem⟩⟩
  exact h30
theorem fact20 : ¬(Subsingleton TopologyByExample.ArensSquare) :=
  have _h31 : Nonempty TopologyByExample.ArensSquare := condition19
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ArensSquare)))
theorem fact21 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ArensSquare) :=
  propLogic117 _ _ _ fact18 fact20 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.ArensSquare)) (h2 := h2))
theorem fact22 : ¬(DiscreteTopology TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ArensSquare)))
theorem fact23 : SecondCountableTopology TopologyByExample.ArensSquare := inferInstance
theorem fact24 : FirstCountableTopology TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSquare)))
theorem fact25 : LindelofSpace TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ArensSquare)))
theorem fact26 : ¬(LocallyConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic25 _ _ _ fact6 fact22 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ArensSquare)))
theorem fact27 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ArensSquare :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ArensSquare)))
theorem fact28 : ¬(LocallyPathConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic11 _ _ _ fact27 fact22 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ArensSquare)))
theorem fact29 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ArensSquare)))
theorem fact30 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ArensSquare)))
theorem fact31 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ArensSquare) :=
  propLogic28 _ _ _ fact27 fact20 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ArensSquare)))
theorem fact32 : ¬(PerfectlyNormalSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ArensSquare)))
theorem fact33 : ¬(RegularSpace TopologyByExample.ArensSquare) :=
  propLogic8 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact34 : TopologicalSpace.SeparableSpace TopologyByExample.ArensSquare :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ArensSquare)))
theorem fact35 : ¬(SeqCompactSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact36 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic17 _ _ _ fact3 fact33 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ArensSquare)))
theorem fact37 : Finite Bool :=
  have h64 : Finite Bool := inferInstance
  let : Finite Bool := h64
  (by
    let X := Bool
    let h_finite := h64
    exact (inferInstance))
theorem fact38 : CompactSpace Bool :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact39 : CompactSpace (ℕ → Bool) :=
  propLogic10 _ _ fact38 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact40 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact41 : CompletelyNormalSpace (ℕ → Bool) := by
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
    have h67 : CompletelyNormalSpace (ℕ → Bool) := propLogic1 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact40 h68
    exact h67
theorem fact42 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact43 : CompletelyRegularSpace Bool :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact44 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic10 _ _ fact43 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact45 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact46 : ¬(Subsingleton Bool) :=
  have h77 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h77
  (by
    let X := Bool
    let h_nontrivial := h77
    exact (not_subsingleton X))
theorem fact47 : ¬(PreconnectedSpace Bool) :=
  propLogic8 _ _ _ fact45 fact46 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact48 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic9 _ _ fact47 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact49 : CountablyCompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (ℕ → Bool)))
theorem fact50 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic13 _ _ fact46 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact51 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact52 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact53 : FirstCountableTopology Bool :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact54 : FirstCountableTopology (ℕ → Bool) :=
  propLogic10 _ _ fact53 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact55 : TopologyByExample.DoorSpace Bool :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition56 : Nonempty Bool := by
  have h95 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h95
  have h94 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h95
    exact (inferInstance))
  exact h94
theorem fact57 : TopologyByExample.HasClosedPoint Bool :=
  have _h96 : Nonempty Bool := condition56
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (Bool)))
theorem fact58 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic14 _ _ fact57 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact59 : SecondCountableTopology (ℕ → Bool) :=
  propLogic10 _ _ fact52 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact60 : LindelofSpace (ℕ → Bool) :=
  propLogic1 _ _ fact59 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
theorem fact61 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic15 _ _ _ fact47 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact62 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic4 _ _ fact47 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact63 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic16 _ _ _ fact62 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact64 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact65 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic10 _ _ fact64 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact66 : NormalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact67 : ParacompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact68 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic9 _ _ fact62 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact69 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact70 : RegularSpace Bool :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact71 : RegularSpace (ℕ → Bool) :=
  propLogic10 _ _ fact70 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact72 : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact73 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic10 _ _ fact72 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact74 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact75 : SeqCompactSpace Bool :=
  propLogic40 _ _ _ fact38 fact74 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact76 : SeqCompactSpace (ℕ → Bool) :=
  propLogic10 _ _ fact75 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem fact77 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic107 _ _ fact38 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact78 : TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool) :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℕ → Bool)))
theorem fact79 : T0Space Bool :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact80 : T0Space (ℕ → Bool) :=
  propLogic10 _ _ fact79 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact81 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogic40 _ _ _ fact45 fact37 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem fact82 : T1Space Bool :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact83 : T1Space (ℕ → Bool) :=
  propLogic10 _ _ fact82 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact84 : T2Space Bool :=
  propLogic2 _ _ fact64 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact85 : T2Space (ℕ → Bool) :=
  propLogic10 _ _ fact84 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact86 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact87 : TotallyDisconnectedSpace Bool :=
  propLogic87 _ _ _ _ fact38 fact51 fact86 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact88 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic10 _ _ fact87 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact89 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact90 : TotallySeparatedSpace Bool :=
  propLogic108 _ _ _ fact89 fact47 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact91 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic10 _ _ fact90 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact92 : T25Space Bool :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact93 : T25Space (ℕ → Bool) :=
  propLogic10 _ _ fact92 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact94 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic107 _ _ fact38 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact95 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact96 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic10 _ _ fact95 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact97 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact98 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact99 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic9 _ _ fact98 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact100 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic27 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact101 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact102 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact103 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact104 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic9 _ _ fact103 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact105 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic28 _ _ _ fact100 fact104 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition106 : Nonempty TopologyByExample.AttachedDispersionFan := by
  have h191 : Nonempty TopologyByExample.AttachedDispersionFan := ⟨TopologyByExample.PointAttachment.point TopologyByExample.KnasterKuratowski.apexPt⟩
  exact h191
theorem fact107 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h192 : Nonempty TopologyByExample.AttachedDispersionFan := condition106
  propLogic29 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact108 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic3 _ _ fact107 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact109 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic27 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact110 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact111 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact112 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact111 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact113 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic9 _ _ fact112 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact114 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact115 : FirstCountableTopology TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact116 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic10 _ _ fact115 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact117 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasClosedPoint
theorem fact118 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact119 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact120 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic10 _ _ fact119 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact121 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic27 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact122 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic1 _ _ fact121 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact123 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h219 : Nonempty TopologyByExample.AttachedDispersionFan := condition106
  propLogic29 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact124 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact125 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic2 _ _ fact100 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact126 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
theorem fact127 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact128 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic9 _ _ fact127 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact129 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic30 _ _ _ fact125 fact128 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact130 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h231 : Nonempty TopologyByExample.AttachedDispersionFan := condition106
  propLogic29 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact131 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact132 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic9 _ _ fact131 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact133 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic9 _ _ fact97 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact134 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact135 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic10 _ _ fact134 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact136 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h242 : Nonempty TopologyByExample.AttachedDispersionFan := condition106
  propLogic29 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact137 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h245 : Nonempty TopologyByExample.AttachedDispersionFan := condition106
  propLogic29 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact138 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h248 : Nonempty TopologyByExample.AttachedDispersionFan := condition106
  propLogic29 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact139 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic4 _ _ fact123 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact140 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact141 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic9 _ _ fact140 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact142 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h255 : Nonempty TopologyByExample.AttachedDispersionFan := condition106
  propLogic29 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact143 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition144 : Nonempty TopologyByExample.LongRay := by
  have h259 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition145 : Nonempty TopologyByExample.ContinuumCube := by
  have h261 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h261
theorem fact146 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h260 : Nonempty TopologyByExample.LongRay := condition144
  have _h262 : Nonempty TopologyByExample.ContinuumCube := condition145
  propLogic41 _ _ _ fact143 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact147 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ fact146 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact148 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic27 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact149 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact150 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact149 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact151 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact150 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact152 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ fact151 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact153 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic28 _ _ _ fact148 fact152 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition154 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := by
  have h277 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  exact h277
theorem fact155 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h278 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition154
  propLogic29 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact156 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact155 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact157 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic27 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact158 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact159 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact160 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic46 _ _ fact159 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact161 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact162 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact163 : T1Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact162 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact164 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact165 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic36 _ _ fact164 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact166 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic37 _ _ _ _ fact161 fact163 fact165 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact167 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h295 : Nonempty TopologyByExample.LongRay := condition144
  propLogic12 _ _ fact166 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact168 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ fact167 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact169 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact170 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h303 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h302 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact169 h303
    exact h302
theorem fact171 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact172 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h305 : Nonempty TopologyByExample.LongRay := condition144
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact173 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h308 : Nonempty TopologyByExample.ContinuumCube := condition145
  propLogic1 _ _ fact163 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact174 : TopologyByExample.HasClosedPoint (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact172 fact173 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact175 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact176 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable
theorem fact177 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact176 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact178 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h316 : Nonempty TopologyByExample.ContinuumCube := condition145
  propLogic12 _ _ fact177 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact179 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ fact178 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact180 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic27 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact181 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact180 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact182 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h325 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition154
  propLogic29 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact183 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact182 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact184 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact185 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact149 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact186 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ fact185 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact187 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic30 _ _ _ fact184 fact186 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact188 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h337 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition154
  propLogic29 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact189 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact190 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact189 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact191 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact190 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact192 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h345 : Nonempty TopologyByExample.ContinuumCube := condition145
  propLogic12 _ _ fact191 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact193 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ fact192 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact194 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic27 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact195 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact196 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ fact195 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact197 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact198 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h356 : Nonempty TopologyByExample.LongRay := condition144
  have _h357 : Nonempty TopologyByExample.ContinuumCube := condition145
  propLogic41 _ _ _ fact197 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact199 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ fact198 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact200 : T0Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact201 : T0Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact163 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact202 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact200 fact201 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact203 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic46 _ _ fact202 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact204 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h369 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition154
  propLogic29 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact205 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h372 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition154
  propLogic29 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact206 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h375 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition154
  propLogic29 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact207 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact208 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact209 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact161 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact210 : WeaklyLocallyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact208 fact209 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact211 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic46 _ _ fact210 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact212 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h386 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition154
  propLogic29 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact213 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem fact214 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact213 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact215 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic60 _ _ fact214 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact216 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic27 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact217 : ¬(CompletelyNormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_completelyNormalSpace
theorem fact218 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact219 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic60 _ _ fact218 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact220 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ _ fact216 fact219 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition221 : Nonempty TopologyByExample.NovakSpace.Carrier := by
  have h402 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  exact h402
theorem fact222 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h403 : Nonempty TopologyByExample.NovakSpace.Carrier := condition221
  propLogic29 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact223 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic3 _ _ fact222 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact224 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact225 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic46 _ _ fact224 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact226 : ¬(SeqCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_seqCompactSpace
theorem fact227 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic22 _ _ _ fact224 fact226 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact228 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact227 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact229 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact228 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact230 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic60 _ _ fact229 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact231 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact232 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact233 : TopologyByExample.HasClosedPoint TopologyByExample.NovakSpace.Carrier :=
  have _h420 : Nonempty TopologyByExample.NovakSpace.Carrier := condition221
  propLogic1 _ _ fact232 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact234 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact235 : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact236 : RegularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact235 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact237 : ¬(NormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_normalSpace
theorem fact238 : ¬(LindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic28 _ _ _ fact236 fact237 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact239 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic60 _ _ fact238 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact240 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic27 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact241 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic1 _ _ fact240 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact242 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h435 : Nonempty TopologyByExample.NovakSpace.Carrier := condition221
  propLogic29 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact243 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact244 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic2 _ _ fact216 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact245 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact246 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic60 _ _ fact245 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact247 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic30 _ _ _ fact244 fact246 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact248 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h447 : Nonempty TopologyByExample.NovakSpace.Carrier := condition221
  propLogic29 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact249 : ¬(TopologyByExample.CountableSpread TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_countableSpread
theorem fact250 : ¬(HereditarilyLindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact249 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-spread» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact251 : ¬(SecondCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact250 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact252 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic60 _ _ fact251 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact253 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic27 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact254 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic60 _ _ fact226 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact255 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic60 _ _ fact213 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact256 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h462 : Nonempty TopologyByExample.NovakSpace.Carrier := condition221
  propLogic29 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact257 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h465 : Nonempty TopologyByExample.NovakSpace.Carrier := condition221
  propLogic29 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact258 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h468 : Nonempty TopologyByExample.NovakSpace.Carrier := condition221
  propLogic29 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact259 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic4 _ _ fact242 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact260 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact261 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic60 _ _ fact260 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact262 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h475 : Nonempty TopologyByExample.NovakSpace.Carrier := condition221
  propLogic29 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact263 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact264 : CompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact263 fact38 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact265 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact266 : RegularSpace unitInterval :=
  propLogic2 _ _ fact265 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact267 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2 _ _ fact263 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact268 : CompletelyRegularSpace unitInterval :=
  propLogic5 _ _ _ fact266 fact267 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
theorem fact269 : CompletelyRegularSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact268 fact43 («conditional_rule.sum-completely-regular» (X := (unitInterval)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition270 : Nonempty unitInterval := by
  have h488 : Nonempty unitInterval := inferInstance
  exact h488
theorem fact271 : ¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h489 : Nonempty unitInterval := condition270
  have _h490 : Nonempty Bool := condition56
  propLogic29 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact272 : CountablyCompactSpace unitInterval :=
  propLogic2 _ _ fact263 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact273 : CountablyCompactSpace Bool :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact274 : CountablyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact272 fact273 («conditional_rule.sum-countably-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact275 : FirstCountableTopology unitInterval :=
  propLogic1 _ _ fact265 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
theorem fact276 : FirstCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact275 fact53 («conditional_rule.sum-first-countable» (X := (unitInterval)) (Y := (Bool)))
theorem fact277 : TopologyByExample.HasClosedPoint TopologyByExample.IntervalTwoPoints.Space :=
  propLogic119 _ _ _ fact57 («conditional_rule.sum-has-closed-point» (X := (unitInterval)) (Y := (Bool)))
theorem fact278 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact279 : SecondCountableTopology unitInterval :=
  propLogic2 _ _ fact278 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact280 : LindelofSpace unitInterval :=
  propLogic1 _ _ fact279 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (unitInterval)))
theorem fact281 : LindelofSpace Bool :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Bool)))
theorem fact282 : LindelofSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact280 fact281 («conditional_rule.sum-lindelof» (X := (unitInterval)) (Y := (Bool)))
theorem fact283 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact284 : LocallyConnectedSpace unitInterval :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact285 : LocallyConnectedSpace Bool :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact286 : LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact284 fact285 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact287 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact288 : LocallyPathConnectedSpace unitInterval :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact289 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact290 : LocallyPathConnectedSpace Bool :=
  propLogic2 _ _ fact289 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact291 : LocallyPathConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact288 fact290 («conditional_rule.sum-locally-path-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact292 : TopologicalSpace.MetrizableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact265 fact64 («conditional_rule.sum-metrizable» (X := (unitInterval)) (Y := (Bool)))
theorem fact293 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact294 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h531 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h530 : CompletelyNormalSpace unitInterval := propLogic1 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact293 h531
    exact h530
theorem fact295 : NormalSpace unitInterval :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
theorem fact296 : TopologyByExample.FullyT4Space Bool :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact297 : NormalSpace Bool :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact298 : NormalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact295 fact297 («conditional_rule.sum-normal» (X := (unitInterval)) (Y := (Bool)))
theorem fact299 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h539 : Nonempty unitInterval := condition270
  have _h540 : Nonempty Bool := condition56
  propLogic29 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact300 : RegularSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact266 fact70 («conditional_rule.sum-regular» (X := (unitInterval)) (Y := (Bool)))
theorem fact301 : SecondCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact279 fact52 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (Bool)))
theorem fact302 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact303 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic74 _ _ fact302 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact304 : TopologicalSpace.SeparableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact303 fact72 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact305 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h552 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h551 : SeqCompactSpace unitInterval := propLogic7 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) fact293 fact272 h552
    exact h551
theorem fact306 : SeqCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact305 fact75 («conditional_rule.sum-sequentially-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact307 : SigmaCompactSpace unitInterval :=
  propLogic2 _ _ fact263 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact308 : SigmaCompactSpace Bool :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact309 : SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact307 fact308 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact310 : T2Space unitInterval :=
  propLogic2 _ _ fact265 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact311 : T1Space unitInterval :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact312 : T0Space unitInterval :=
  propLogic1 _ _ fact311 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact313 : T0Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact312 fact79 («conditional_rule.sum-t0» (X := (unitInterval)) (Y := (Bool)))
theorem fact314 : T1Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact311 fact82 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (Bool)))
theorem fact315 : T2Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact310 fact84 («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (Bool)))
theorem fact316 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact317 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic4 _ _ fact316 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact318 : ¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic120 _ _ _ fact317 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (Bool)))
theorem fact319 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic4 _ _ fact317 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact320 : ¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic120 _ _ _ fact319 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (Bool)))
theorem fact321 : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic2 _ _ fact265 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)))
theorem fact322 : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogic1 _ _ fact321 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)))
theorem fact323 : T25Space unitInterval :=
  propLogic2 _ _ fact322 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (unitInterval)))
theorem fact324 : T25Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact323 fact92 («conditional_rule.sum-urysohn» (X := (unitInterval)) (Y := (Bool)))
theorem fact325 : WeaklyLocallyCompactSpace Bool :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact326 : WeaklyLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic118 _ _ _ fact267 fact325 («conditional_rule.sum-weakly-locally-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact327 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic26 _ _ _ fact312 fact319 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact328 : ¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic120 _ _ _ fact327 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (Bool)))
theorem fact329 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic27 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact330 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h600 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h599 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic1 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact169 h600
    exact h599
theorem fact331 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic99 _ _ _ _ fact330 fact170 fact208 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact332 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic43 _ _ _ _ fact170 fact208 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact333 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact334 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact333 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact335 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic100 _ _ _ fact143 fact334 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact336 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact329 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact337 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact336 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact338 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic101 _ _ _ fact171 fact177 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
theorem fact339 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  propLogic102 _ _ fact172 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact340 : SigmaCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact329 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact341 : LindelofSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic1 _ _ fact340 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact342 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact343 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h621 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h620 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic7 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact342 fact335 h621
    exact h620
theorem fact344 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact345 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic34 _ _ _ fact335 fact344 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact346 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact347 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic42 _ _ fact346 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact348 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic3 _ _ fact347 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact349 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic43 _ _ _ _ fact170 fact208 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact350 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic43 _ _ _ _ fact170 fact208 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact351 : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic42 _ _ fact191 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)))
theorem fact352 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic60 _ _ fact190 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
theorem fact353 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact354 : SeqCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic14 _ _ fact353 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)))
theorem fact355 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic46 _ _ fact200 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact356 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic46 _ _ fact171 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact357 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic47 _ _ _ fact170 fact208 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact358 : ¬(ContractibleSpace TopologyByExample.LongRay) := TopologyByExample.HomotopyMore.longRay
theorem fact359 : ¬(Subsingleton TopologyByExample.LongRay) :=
  have _h647 : Nonempty TopologyByExample.LongRay := condition144
  propLogic4 _ _ fact358 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.LongRay)))
theorem fact360 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic6 _ _ _ fact334 fact359 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
theorem fact361 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic42 _ _ fact360 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact362 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact360 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact363 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic42 _ _ fact362 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
theorem fact364 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic49 _ _ _ fact170 fact208 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact365 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact329 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact366 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact346 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact367 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic6 _ _ _ fact334 fact366 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact368 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic42 _ _ fact367 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact369 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact370 : ¬(TopologyByExample.ArcConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.OrdinalRayArcs.closedRay.1
theorem fact371 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h667 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h667
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact372 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact373 : CompletelyNormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact372 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact374 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact372 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact375 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact374 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact376 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h679 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h679
  have h680 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h679
    let h_countable_bounded := h680
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact377 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact376 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact378 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact377 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact379 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ _ fact375 fact378 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact380 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact372 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact381 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact380 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact382 : PreconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact383 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact376 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact384 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact385 : ¬(TopologyByExample.CountableDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic121 _ _ _ _ fact384 fact372 fact383 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-hereditarily-connected-implies-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact386 : CountablyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact371 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact387 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact388 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact389 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact369 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition390 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h703 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h704 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h703
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h704
  have h702 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h703
    let h_nonempty := h704
    exact (inferInstance))
  exact h702
theorem fact391 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have _h705 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition390
  propLogic0 _ _ _ fact371 fact384 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact392 : SigmaCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact371 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact393 : LindelofSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact392 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact394 : LocallyPathConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact369 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact395 : LocallyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact394 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact396 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact397 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact396 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact398 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact397 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact399 : NormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact373 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact400 : ¬(R0Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic30 _ _ _ fact384 fact396 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact401 : ¬(PerfectlyNormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact400 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact402 : ¬(RegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact400 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact403 : SeqCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ _ fact371 fact380 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact404 : ¬(TotallyDisconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact396 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact405 : ¬(TotallySeparatedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact397 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact406 : ¬(T25Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact397 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact407 : WeaklyLocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact371 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact408 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact385 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact409 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact410 : ¬(Finite ℕ) :=
  have h746 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h746
  (by
    let X := ℕ
    let h_infinite := h746
    exact (Infinite.not_finite))
theorem fact411 : ¬(CompactSpace ℕ) :=
  propLogic8 _ _ _ fact409 fact410 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition412 : Nonempty ℕ := by
  have h749 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h749
  have h748 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h749
    exact (inferInstance))
  exact h748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition413 : Nonempty (WithTopology (ℝ) ⊤) := by
  have h752 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h752
  have h751 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h752
    exact (inferInstance))
  exact h751
theorem fact414 : ¬(CompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h750 : Nonempty ℕ := condition412
  have _h753 : Nonempty (WithTopology (ℝ) ⊤) := condition413
  propLogic72 _ _ _ fact411 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact415 : ¬(CompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic9 _ _ fact414 («conditional_rule.countable-power-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact416 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact417 : CompletelyRegularSpace ℕ :=
  propLogic2 _ _ fact416 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact418 : RegularSpace ℕ :=
  propLogic2 _ _ fact417 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact419 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact420 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact419 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact421 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact420 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact422 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact423 : RegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact418 fact422 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact424 : RegularSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic10 _ _ fact423 («conditional_rule.countable-power-regular» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact425 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact426 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact425 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact427 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact428 : SecondCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact426 fact427 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact429 : SecondCountableTopology (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic10 _ _ fact428 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact430 : HereditarilyLindelofSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic1 _ _ fact429 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact431 : PerfectlyNormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic19 _ _ _ fact424 fact430 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact432 : CompletelyNormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic1 _ _ fact431 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact433 : CompletelyRegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact417 fact421 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact434 : CompletelyRegularSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic10 _ _ fact433 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact435 : Countable ℕ :=
  have h793 : Countable ℕ := inferInstance
  let : Countable ℕ := h793
  (by
    let X := ℕ
    let h_countable := h793
    exact (inferInstance))
theorem fact436 : LindelofSpace ℕ :=
  propLogic2 _ _ fact435 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact437 : ¬(CountablyCompactSpace ℕ) :=
  propLogic11 _ _ _ fact436 fact411 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact438 : ¬(CountablyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h796 : Nonempty (WithTopology (ℝ) ⊤) := condition413
  propLogic42 _ _ fact437 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact439 : ¬(CountablyCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic12 _ _ fact438 («conditional_rule.countable-power-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact440 : FirstCountableTopology ℕ :=
  propLogic1 _ _ fact426 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact441 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact427 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact442 : FirstCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact440 fact441 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact443 : FirstCountableTopology (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic10 _ _ fact442 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact444 : LindelofSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic1 _ _ fact429 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact445 : ¬(Subsingleton ℕ) :=
  propLogic4 _ _ fact410 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact446 : ¬(PreconnectedSpace ℕ) :=
  propLogic8 _ _ _ fact409 fact445 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact447 : ¬(PreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h815 : Nonempty ℕ := condition412
  have _h816 : Nonempty (WithTopology (ℝ) ⊤) := condition413
  propLogic72 _ _ _ fact446 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact448 : ¬(LocallyConnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic15 _ _ _ fact447 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact449 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic4 _ _ fact446 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact450 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h823 : Nonempty ℕ := condition412
  have _h824 : Nonempty (WithTopology (ℝ) ⊤) := condition413
  propLogic72 _ _ _ fact449 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact451 : ¬(LocallyPathConnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic16 _ _ _ fact450 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact452 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact419 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact453 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h834 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h834
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h834
    exact (not_subsingleton X))
theorem fact454 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact452 fact453 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact455 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic3 _ _ fact454 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact456 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h837 : Nonempty ℕ := condition412
  have _h838 : Nonempty (WithTopology (ℝ) ⊤) := condition413
  propLogic71 _ _ _ fact455 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact457 : ¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic9 _ _ fact456 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact458 : NormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic19 _ _ _ fact424 fact444 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact459 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact435 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact460 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact427 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact461 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact459 fact460 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact462 : TopologicalSpace.SeparableSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic10 _ _ fact461 («conditional_rule.countable-power-separable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact463 : ¬(SeqCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  propLogic4 _ _ fact438 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact464 : ¬(SeqCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic9 _ _ fact463 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact465 : ¬(SigmaCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic18 _ _ fact414 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact466 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact419 fact453 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact467 : ¬(T0Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h861 : Nonempty ℕ := condition412
  have _h862 : Nonempty (WithTopology (ℝ) ⊤) := condition413
  propLogic71 _ _ _ fact466 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact468 : ¬(T0Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic9 _ _ fact467 («conditional_rule.countable-power-t0» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact469 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact466 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact470 : ¬(T1Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h869 : Nonempty ℕ := condition412
  have _h870 : Nonempty (WithTopology (ℝ) ⊤) := condition413
  propLogic71 _ _ _ fact469 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact471 : ¬(T1Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic9 _ _ fact470 («conditional_rule.countable-power-t1» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact472 : ¬(T2Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h875 : Nonempty ℕ := condition412
  have _h876 : Nonempty (WithTopology (ℝ) ⊤) := condition413
  propLogic71 _ _ _ fact454 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact473 : ¬(T2Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic9 _ _ fact472 («conditional_rule.countable-power-t2» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact474 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact419 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact475 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic30 _ _ _ fact419 fact453 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact476 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact474 fact475 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact477 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h887 : Nonempty ℕ := condition412
  have _h888 : Nonempty (WithTopology (ℝ) ⊤) := condition413
  propLogic71 _ _ _ fact476 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact478 : ¬(TotallyDisconnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic9 _ _ fact477 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact479 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact480 : ¬(TotallySeparatedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h895 : Nonempty ℕ := condition412
  have _h896 : Nonempty (WithTopology (ℝ) ⊤) := condition413
  propLogic71 _ _ _ fact479 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact481 : ¬(TotallySeparatedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic9 _ _ fact480 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact482 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact483 : ¬(T25Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h903 : Nonempty ℕ := condition412
  have _h904 : Nonempty (WithTopology (ℝ) ⊤) := condition413
  propLogic71 _ _ _ fact482 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact484 : ¬(T25Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic9 _ _ fact483 («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact485 : ¬(WeaklyLocallyCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic18 _ _ fact414 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact486 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact487 : ZeroDimensionalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact486 fact420 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact488 : ZeroDimensionalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic10 _ _ fact487 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact489 : ∃ s : Set TopologyByExample.DeletedDiameter, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.DeletedDiameter.exists_closed_discrete_continuum_le
theorem fact490 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedDiameter) := TopologyByExample.DeletedDiameter.not_pseudocompactSpace
theorem fact491 : ¬(CountablyCompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic3 _ _ fact490 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.DeletedDiameter)))
theorem fact492 : ¬(CompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic3 _ _ fact491 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DeletedDiameter)))
theorem fact493 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.separableSpace
theorem fact494 : ¬(NormalSpace TopologyByExample.DeletedDiameter) :=
  propLogic38 _ _ _ fact493 fact489 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.DeletedDiameter)) (h2 := h2))
theorem fact495 : ¬(CompletelyNormalSpace TopologyByExample.DeletedDiameter) :=
  propLogic3 _ _ fact494 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedDiameter)))
theorem fact496 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedDiameter) := TopologyByExample.DeletedDiameter.not_semiregularSpace
theorem fact497 : ¬(RegularSpace TopologyByExample.DeletedDiameter) :=
  propLogic3 _ _ fact496 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact498 : ¬(CompletelyRegularSpace TopologyByExample.DeletedDiameter) :=
  propLogic3 _ _ fact497 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact499 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.pathPreconnectedSpace
theorem fact500 : PreconnectedSpace TopologyByExample.DeletedDiameter :=
  propLogic1 _ _ fact499 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact501 : ¬(∀ s : Set TopologyByExample.DeletedDiameter, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic21 _ _ fact489 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.DeletedDiameter)) (h1 := h1))
theorem fact502 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic38 _ _ _ fact493 fact489 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.DeletedDiameter)) (h2 := h2))
theorem fact503 : ¬(TopologyByExample.Develop.Developable TopologyByExample.DeletedDiameter) := TopologyByExample.Develop.diameter_not_dev
theorem fact504 : FirstCountableTopology TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.firstCountableTopology
theorem fact505 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DeletedDiameter) := TopologyByExample.DeletedDiameter.not_fixedPointProperty
theorem fact506 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.submetrizableSpace
theorem fact507 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedDiameter :=
  propLogic1 _ _ fact506 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedDiameter)))
theorem fact508 : ¬(LindelofSpace TopologyByExample.DeletedDiameter) :=
  propLogic4 _ _ fact501 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.DeletedDiameter)))
theorem fact509 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.locallyArcConnectedSpace
theorem fact510 : LocallyPathConnectedSpace TopologyByExample.DeletedDiameter :=
  propLogic2 _ _ fact509 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact511 : LocallyConnectedSpace TopologyByExample.DeletedDiameter :=
  propLogic1 _ _ fact510 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact512 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedDiameter) :=
  propLogic4 _ _ fact503 (fun _ ↦ «conditional_rule.metrizable-implies-developable» (X := (TopologyByExample.DeletedDiameter)))
theorem fact513 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedDiameter) :=
  propLogic4 _ _ fact502 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.DeletedDiameter)))
theorem fact514 : ¬(SecondCountableTopology TopologyByExample.DeletedDiameter) :=
  propLogic4 _ _ fact508 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DeletedDiameter)))
theorem fact515 : TopologyByExample.Develop.Semi TopologyByExample.DeletedDiameter := TopologyByExample.Develop.diameter
theorem fact516 : ¬(SigmaCompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic4 _ _ fact508 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DeletedDiameter)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition517 : Nonempty TopologyByExample.DeletedDiameter := by
  have h950 : Nonempty TopologyByExample.DeletedDiameter := inferInstance
  exact h950
theorem fact518 : ¬(Subsingleton TopologyByExample.DeletedDiameter) :=
  have _h951 : Nonempty TopologyByExample.DeletedDiameter := condition517
  propLogic4 _ _ fact505 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.DeletedDiameter)))
theorem fact519 : TopologyByExample.Develop.Symmetrizable TopologyByExample.DeletedDiameter :=
  propLogic2 _ _ fact515 (fun _ ↦ «conditional_rule.semimetrizable-implies-symmetrizable» (X := (TopologyByExample.DeletedDiameter)))
theorem fact520 : T1Space TopologyByExample.DeletedDiameter :=
  propLogic2 _ _ fact519 (fun _ ↦ «conditional_rule.symmetrizable-implies-t1» (X := (TopologyByExample.DeletedDiameter)))
theorem fact521 : T0Space TopologyByExample.DeletedDiameter :=
  propLogic1 _ _ fact520 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedDiameter)))
theorem fact522 : T25Space TopologyByExample.DeletedDiameter :=
  propLogic2 _ _ fact507 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedDiameter)))
theorem fact523 : T2Space TopologyByExample.DeletedDiameter :=
  propLogic1 _ _ fact522 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedDiameter)))
theorem fact524 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedDiameter) :=
  propLogic6 _ _ _ fact500 fact518 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.DeletedDiameter)))
theorem fact525 : ¬(TotallySeparatedSpace TopologyByExample.DeletedDiameter) :=
  propLogic4 _ _ fact524 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact526 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic17 _ _ _ fact523 fact497 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact527 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedDiameter) :=
  propLogic4 _ _ fact498 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact528 : T2Space TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact529 : ¬(NormalSpace TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_normalSpace
theorem fact530 : ¬(CompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic20 _ _ _ fact528 fact529 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact531 : ¬(CompletelyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic3 _ _ fact529 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact532 : TopologyByExample.ScatteredSpace TopologyByExample.DeletedOrdinalSquare := TopologyByExample.DeletedOrdinalSquare.scatteredSpace
theorem fact533 : T1Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic1 _ _ fact528 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact534 : TotallyDisconnectedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic40 _ _ _ fact532 fact533 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact535 : ¬(FirstCountableTopology TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_firstCountableTopology
theorem fact536 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact535 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact537 : ¬(DiscreteTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic3 _ _ fact536 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact538 : ¬(PreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic20 _ _ _ fact534 fact537 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact539 : ¬(∀ S : Set (Set TopologyByExample.DeletedOrdinalSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.DeletedOrdinalSquare.not_countableChainCondition
theorem fact540 : WeaklyLocallyCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact541 : RegularSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic5 _ _ _ fact528 fact540 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact542 : ¬(LindelofSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic28 _ _ _ fact541 fact529 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact543 : ZeroDimensionalSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact544 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic11 _ _ _ fact540 fact535 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact545 : ¬(LocallyConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic20 _ _ _ fact543 fact544 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact546 : ¬(LocallyPathConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact545 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact547 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact538 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact548 : ¬(SecondCountableTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact535 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact549 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact539 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact550 : SeqCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact551 : ¬(SigmaCompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic4 _ _ fact542 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact552 : T0Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic2 _ _ fact532 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact553 : TotallySeparatedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic19 _ _ _ fact543 fact552 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact554 : T25Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic7 _ _ _ fact552 fact541 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DeletedOrdinalSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact555 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1011 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h1010 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic2 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact409 h1011
    exact h1010
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact556 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h1012 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h1009 : CompletelyNormalSpace ℕ := propLogic1 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact555 h1012
    exact h1009
theorem fact557 : TopologyByExample.FullyT4Space ℕ :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact558 : TopologyByExample.CountablyParacompactSpace ℕ :=
  propLogic1 _ _ fact557 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (ℕ)))
theorem fact559 : TopologyByExample.DoorSpace ℕ :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (ℕ)))
theorem fact560 : TopologyByExample.HasClosedPoint ℕ :=
  have _h1020 : Nonempty ℕ := condition412
  propLogic2 _ _ fact559 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (ℕ)))
theorem fact561 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact562 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact563 : LocallyPathConnectedSpace ℕ :=
  propLogic2 _ _ fact561 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact564 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact565 : NormalSpace ℕ :=
  propLogic2 _ _ fact557 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact566 : TopologyByExample.PSpace ℕ :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (ℕ)))
theorem fact567 : ParacompactSpace ℕ :=
  propLogic2 _ _ fact564 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact568 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact569 : ¬(SeqCompactSpace ℕ) :=
  propLogic17 _ _ _ fact564 fact411 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact570 : SigmaCompactSpace ℕ :=
  propLogic2 _ _ fact435 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact571 : TopologyByExample.SigmaLocallyFiniteBase ℕ :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (ℕ)))
theorem fact572 : T0Space ℕ :=
  propLogic2 _ _ fact568 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact573 : T2Space ℕ :=
  propLogic2 _ _ fact564 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact574 : T1Space ℕ :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact575 : TotallySeparatedSpace ℕ :=
  propLogic19 _ _ _ fact486 fact572 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact576 : TotallyDisconnectedSpace ℕ :=
  propLogic1 _ _ fact575 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact577 : T25Space ℕ :=
  propLogic7 _ _ _ fact572 fact418 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact578 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact579 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
theorem fact580 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h1061 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1061
  have h1062 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1061
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1062
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1061
    let h_infinite := h1062
    exact (Infinite.not_finite))
theorem fact581 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic8 _ _ _ fact579 fact580 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact582 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact579 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact583 : CompletelyRegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact582 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact584 : ¬(Subsingleton TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic4 _ _ fact580 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact585 : ¬(PreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic8 _ _ _ fact579 fact584 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact586 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h1073 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1073
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1073
    exact (not_countable))
theorem fact587 : ¬(∀ S : Set (Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic25 _ _ _ fact579 fact586 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h1 := h1))
theorem fact588 : ¬(∀ s : Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic11 _ _ _ fact579 fact586 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h2 := h2))
theorem fact589 : TopologyByExample.FullyT4Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact579 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact590 : ¬(CountablyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic25 _ _ _ fact589 fact581 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact591 : TopologyByExample.DoorSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact579 (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact592 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact579 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact593 : FirstCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact592 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition594 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h1090 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1090
  have h1091 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1090
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1091
  have h1089 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1090
    let h_infinite := h1091
    exact (inferInstance))
  exact h1089
theorem fact595 : TopologyByExample.HasClosedPoint TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  have _h1092 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition594
  propLogic2 _ _ fact591 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact596 : ¬(LindelofSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic4 _ _ fact588 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact597 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact579 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact598 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact579 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact599 : LocallyPathConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact597 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact600 : NormalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact589 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact601 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic4 _ _ fact585 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact602 : RegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact592 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact603 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact579 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact604 : ¬(SecondCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic23 _ _ _ fact603 fact586 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact605 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic4 _ _ fact587 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact606 : ¬(SeqCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic17 _ _ _ fact592 fact581 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact607 : ¬(SigmaCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic4 _ _ fact596 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact608 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact603 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact609 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact592 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact610 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact609 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact611 : TotallySeparatedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic19 _ _ _ fact582 fact608 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact612 : TotallyDisconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact611 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact613 : T25Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic7 _ _ _ fact608 fact602 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact614 : WeaklyLocallyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact579 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact615 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact616 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact617 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1135 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1135
  have h1136 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1135
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1136
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1135
    let h_infinite := h1136
    exact (Infinite.not_finite))
theorem fact618 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ _ fact616 fact617 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact619 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact615 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact620 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact617 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact621 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ _ fact616 fact620 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact622 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1145 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1145
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1145
    exact (not_countable))
theorem fact623 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic25 _ _ _ fact616 fact622 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact624 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic11 _ _ _ fact616 fact622 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
theorem fact625 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact616 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
theorem fact626 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic25 _ _ _ fact625 fact618 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact627 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact616 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact628 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact627 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact629 : ¬(∀ s : Set (WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ fact624 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact630 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact624 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (WithDiscreteTopology ℝ)))
theorem fact631 : TopologyByExample.LocallyArcConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact616 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact632 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact616 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact633 : LocallyPathConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact631 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact634 : ParacompactSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact627 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (WithDiscreteTopology ℝ)))
theorem fact635 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact621 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact636 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact619 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact637 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact616 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact638 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact637 fact622 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact639 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact623 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact640 : ¬(SeqCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact627 fact618 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact641 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact630 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (WithDiscreteTopology ℝ)))
theorem fact642 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact637 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact643 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact627 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact644 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact643 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact645 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact616 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact646 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic19 _ _ _ fact645 fact642 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact647 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact646 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact648 : ¬(TopologyByExample.UltraconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact629 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact649 : T25Space (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ _ fact642 fact636 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (WithDiscreteTopology ℝ)))
theorem fact650 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact616 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact651 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DoubleOriginPlane) := TopologyByExample.DoubleOriginPlane.not_pseudocompactSpace
theorem fact652 : ¬(CountablyCompactSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic3 _ _ fact651 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact653 : ¬(CompactSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic3 _ _ fact652 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact654 : T2Space TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.t2Space
theorem fact655 : T1Space TopologyByExample.DoubleOriginPlane :=
  propLogic1 _ _ fact654 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact656 : R0Space TopologyByExample.DoubleOriginPlane :=
  propLogic1 _ _ fact655 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact657 : T0Space TopologyByExample.DoubleOriginPlane :=
  propLogic1 _ _ fact655 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact658 : ¬(T25Space TopologyByExample.DoubleOriginPlane) := TopologyByExample.DoubleOriginPlane.not_t25Space
theorem fact659 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic3 _ _ fact658 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact660 : ¬(CompletelyRegularSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic20 _ _ _ fact657 fact659 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact661 : ¬(NormalSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic25 _ _ _ fact656 fact660 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact662 : ¬(CompletelyNormalSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic3 _ _ fact661 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact663 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.pathPreconnectedSpace
theorem fact664 : PreconnectedSpace TopologyByExample.DoubleOriginPlane :=
  propLogic1 _ _ fact663 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact665 : SecondCountableTopology TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.secondCountableTopology
theorem fact666 : FirstCountableTopology TopologyByExample.DoubleOriginPlane :=
  propLogic1 _ _ fact665 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact667 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DoubleOriginPlane) := TopologyByExample.DoubleOriginPlane.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition668 : Nonempty TopologyByExample.DoubleOriginPlane := by
  have h1225 : Nonempty TopologyByExample.DoubleOriginPlane := inferInstance
  exact h1225
theorem fact669 : TopologyByExample.HasClosedPoint TopologyByExample.DoubleOriginPlane :=
  have _h1226 : Nonempty TopologyByExample.DoubleOriginPlane := condition668
  propLogic1 _ _ fact655 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact670 : LindelofSpace TopologyByExample.DoubleOriginPlane :=
  propLogic1 _ _ fact665 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact671 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.locallyArcConnectedSpace
theorem fact672 : LocallyPathConnectedSpace TopologyByExample.DoubleOriginPlane :=
  propLogic2 _ _ fact671 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact673 : LocallyConnectedSpace TopologyByExample.DoubleOriginPlane :=
  propLogic1 _ _ fact672 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact674 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic4 _ _ fact659 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact675 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic3 _ _ fact674 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact676 : ¬(PerfectlyNormalSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic4 _ _ fact662 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact677 : ¬(RegularSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic8 _ _ _ fact657 fact658 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact678 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleOriginPlane :=
  propLogic2 _ _ fact665 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact679 : ¬(SeqCompactSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic4 _ _ fact652 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact680 : SigmaCompactSpace TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.sigmaCompactSpace
theorem fact681 : ¬(Subsingleton TopologyByExample.DoubleOriginPlane) :=
  have _h1247 : Nonempty TopologyByExample.DoubleOriginPlane := condition668
  propLogic4 _ _ fact667 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact682 : ¬(TotallyDisconnectedSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic6 _ _ _ fact664 fact681 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact683 : ¬(TotallySeparatedSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic3 _ _ fact658 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact684 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic17 _ _ _ fact654 fact677 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact685 : ¬(ZeroDimensionalSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic26 _ _ _ fact657 fact683 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DoubleOriginPlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition686 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1259 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1259
  have h1260 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1259
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1260
  have h1258 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1259
    let h_infinite := h1260
    exact (inferInstance))
  exact h1258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition687 : Nonempty (WithTopology Bool ⊤) := by
  have h1263 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1263
  have h1262 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1263
    exact (inferInstance))
  exact h1262
theorem fact688 : ¬(CompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1261 : Nonempty (WithDiscreteTopology ℝ) := condition686
  have _h1264 : Nonempty (WithTopology Bool ⊤) := condition687
  propLogic54 _ _ _ fact618 («conditional_rule.product-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact689 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact690 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact689 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact691 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact690 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact692 : CompletelyRegularSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic5 _ _ _ fact619 fact691 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact693 : ¬(PreconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1274 : Nonempty (WithDiscreteTopology ℝ) := condition686
  have _h1275 : Nonempty (WithTopology Bool ⊤) := condition687
  propLogic54 _ _ _ fact621 («conditional_rule.product-connected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact694 : ¬(CountablyCompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1278 : Nonempty (WithTopology Bool ⊤) := condition687
  propLogic42 _ _ fact626 («conditional_rule.product-countably-compact-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact695 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact696 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact695 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact697 : FirstCountableTopology TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic5 _ _ _ fact628 fact696 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact698 : ¬(LindelofSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1286 : Nonempty (WithTopology Bool ⊤) := condition687
  propLogic42 _ _ fact630 («conditional_rule.product-lindelof-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact699 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact689 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact700 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact699 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact701 : LocallyConnectedSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic5 _ _ _ fact632 fact700 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact702 : LocallyPathConnectedSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic5 _ _ _ fact633 fact699 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact703 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact689 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact704 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact705 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1303 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1303
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1303
    exact (not_subsingleton X))
theorem fact706 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact704 fact705 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact707 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic23 _ _ _ fact703 fact706 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact708 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact707 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact709 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1307 : Nonempty (WithDiscreteTopology ℝ) := condition686
  have _h1308 : Nonempty (WithTopology Bool ⊤) := condition687
  propLogic56 _ _ _ fact708 («conditional_rule.product-metrizable» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact710 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact711 : ParacompactSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic48 _ _ _ fact634 fact710 («conditional_rule.product-paracompact-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact712 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1314 : Nonempty (WithDiscreteTopology ℝ) := condition686
  have _h1315 : Nonempty (WithTopology Bool ⊤) := condition687
  propLogic54 _ _ _ fact635 («conditional_rule.product-path-connected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact713 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact691 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact714 : RegularSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic5 _ _ _ fact636 fact713 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact715 : ¬(SecondCountableTopology TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1322 : Nonempty (WithTopology Bool ⊤) := condition687
  propLogic42 _ _ fact638 («conditional_rule.product-second-countable-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact716 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1325 : Nonempty (WithTopology Bool ⊤) := condition687
  propLogic42 _ _ fact639 («conditional_rule.product-separable-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact717 : ¬(SigmaCompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1328 : Nonempty (WithDiscreteTopology ℝ) := condition686
  have _h1329 : Nonempty (WithTopology Bool ⊤) := condition687
  propLogic54 _ _ _ fact641 («conditional_rule.product-sigma-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact718 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact689 fact705 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact719 : ¬(T0Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1334 : Nonempty (WithDiscreteTopology ℝ) := condition686
  have _h1335 : Nonempty (WithTopology Bool ⊤) := condition687
  propLogic56 _ _ _ fact718 («conditional_rule.product-t0» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact720 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact718 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact721 : ¬(T1Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1340 : Nonempty (WithDiscreteTopology ℝ) := condition686
  have _h1341 : Nonempty (WithTopology Bool ⊤) := condition687
  propLogic56 _ _ _ fact720 («conditional_rule.product-t1» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact722 : ¬(T2Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1344 : Nonempty (WithDiscreteTopology ℝ) := condition686
  have _h1345 : Nonempty (WithTopology Bool ⊤) := condition687
  propLogic56 _ _ _ fact707 («conditional_rule.product-t2» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact723 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact689 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact724 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic30 _ _ _ fact689 fact705 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact725 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact723 fact724 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact726 : ¬(TotallyDisconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1354 : Nonempty (WithDiscreteTopology ℝ) := condition686
  have _h1355 : Nonempty (WithTopology Bool ⊤) := condition687
  propLogic56 _ _ _ fact725 («conditional_rule.product-totally-disconnected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact727 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact707 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact728 : ¬(TotallySeparatedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1360 : Nonempty (WithDiscreteTopology ℝ) := condition686
  have _h1361 : Nonempty (WithTopology Bool ⊤) := condition687
  propLogic56 _ _ _ fact727 («conditional_rule.product-totally-separated» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact729 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact707 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact730 : ¬(T25Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1366 : Nonempty (WithDiscreteTopology ℝ) := condition686
  have _h1367 : Nonempty (WithTopology Bool ⊤) := condition687
  propLogic56 _ _ _ fact729 («conditional_rule.product-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact731 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact710 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact732 : WeaklyLocallyCompactSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic5 _ _ _ fact650 fact731 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact733 : ZeroDimensionalSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic5 _ _ _ fact645 fact690 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact734 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1377 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h1376 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic2 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact45 h1377
    exact h1376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact735 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h1378 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h1375 : CompletelyNormalSpace Bool := propLogic1 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact734 h1378
    exact h1375
theorem fact736 : PerfectlyNormalSpace Bool :=
  propLogic2 _ _ fact64 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
theorem fact737 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact738 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact739 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact740 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact739 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact741 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact742 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact741 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact743 : CompletelyRegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ _ fact740 fact742 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact744 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact737 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact745 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact744 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact746 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact747 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact748 : FirstCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact739 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact749 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact750 : TopologyByExample.SubmetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact739 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact751 : TopologyByExample.FunctionallyHausdorffSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact750 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact752 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact739 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact753 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact752 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition754 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h1402 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h1402
theorem fact755 : TopologyByExample.HasClosedPoint (Set.Ico (0 : ℝ) 1) :=
  have _h1403 : Nonempty (Set.Ico (0 : ℝ) 1) := condition754
  propLogic1 _ _ fact753 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact756 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact738 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact757 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact758 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact746 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact759 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact757 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact760 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact747 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact761 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact760 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact762 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact741 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact763 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact739 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact764 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h1420 : Nonempty (Set.Ico (0 : ℝ) 1) := condition754
  propLogic4 _ _ fact749 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact765 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact753 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact766 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic26 _ _ _ fact744 fact764 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact767 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ fact766 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact768 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact767 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact769 : T25Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact751 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact770 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ _ fact745 fact756 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact771 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact772 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact773 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic1 _ _ fact772 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact774 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact775 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic3 _ _ fact774 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact776 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic23 _ _ _ fact773 fact775 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact777 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic30 _ _ _ fact771 fact776 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact778 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic3 _ _ fact777 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact779 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic28 _ _ _ fact771 fact775 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact780 : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
theorem fact781 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic8 _ _ _ fact771 fact780 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact782 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact783 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic1 _ _ fact782 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition784 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h1451 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h1451
theorem fact785 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h1452 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition784
  propLogic1 _ _ fact783 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact786 : ¬(LindelofSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic28 _ _ _ fact772 fact777 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact787 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact788 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact781 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact789 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic3 _ _ fact788 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact790 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact791 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact778 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact792 : ¬(SecondCountableTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic122 _ _ _ _ fact772 fact782 fact789 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact793 : T0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic1 _ _ fact783 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact794 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic26 _ _ _ fact790 fact780 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact795 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic3 _ _ fact794 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact796 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact781 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact797 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic17 _ _ _ fact772 fact779 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact798 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic6 _ _ _ fact787 fact774 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact799 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact800 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h1484 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1484
  (by
    let X := ℕ
    let h_infinite := h1484
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact801 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact800 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact802 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1488 : Countable ℕ := inferInstance
  let : Countable ℕ := h1488
  have h1489 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1489
  (by
    let X := ℕ
    let h_countable := h1488
    let h_infinite := h1489
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact803 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact802 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact804 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic30 _ _ _ fact801 fact803 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact805 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact804 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact806 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic9 _ _ fact805 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact807 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic52 _ _ _ fact799 fact806 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition808 : Nonempty (CofiniteTopology ℕ) := by
  have h1498 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1498
  have h1497 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1498
    exact (inferInstance))
  exact h1497
theorem fact809 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1499 : Nonempty (CofiniteTopology ℕ) := condition808
  propLogic29 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact810 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic52 _ _ _ fact799 fact809 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact811 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact812 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic51 _ _ _ fact799 fact811 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact813 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h1510 : Countable ℕ := inferInstance
  let : Countable ℕ := h1510
  (by
    let X := ℕ
    let h_countable := h1510
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact814 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact813 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact815 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact814 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact816 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic51 _ _ _ fact799 fact815 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact817 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact818 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact817 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact819 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic53 _ _ _ fact799 fact818 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact820 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h1523 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1523
  (by
    let X := ℕ
    let h_infinite := h1523
    exact (inferInstance))
theorem fact821 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic34 _ _ _ fact820 fact802 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact822 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic9 _ _ fact821 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact823 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic55 _ _ _ fact799 fact822 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact824 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1530 : Nonempty (CofiniteTopology ℕ) := condition808
  propLogic29 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℕ)))
theorem fact825 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic55 _ _ _ fact799 fact824 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact826 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic3 _ _ fact825 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact827 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact828 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic53 _ _ _ fact799 fact827 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact829 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1540 : Nonempty (CofiniteTopology ℕ) := condition808
  propLogic29 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem fact830 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic55 _ _ _ fact799 fact829 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact831 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact832 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact831 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact833 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic53 _ _ _ fact799 fact832 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact834 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact835 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic53 _ _ _ fact799 fact834 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact836 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic57 _ _ fact799 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact837 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic4 _ _ fact836 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact838 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact839 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic53 _ _ _ fact799 fact838 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact840 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic25 _ _ _ fact839 fact825 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact841 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic4 _ _ fact840 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact842 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact843 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact844 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic51 _ _ _ fact842 fact843 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact845 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact846 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact845 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact847 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact846 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact848 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact849 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact848 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact850 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact847 fact849 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact851 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic10 _ _ fact850 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact852 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic51 _ _ _ fact842 fact851 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition853 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h1585 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h1585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition854 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := by
  have h1586 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition853
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h1586
  have h1584 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := inferInstance
  exact h1584
theorem fact855 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h1587 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition854
  propLogic29 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact856 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic52 _ _ _ fact842 fact855 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact857 : CountablyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact858 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic51 _ _ _ fact842 fact857 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact859 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact860 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic56 _ _ _ fact859 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact861 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic9 _ _ fact860 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact862 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic52 _ _ _ fact842 fact861 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact863 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact864 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic53 _ _ _ fact842 fact863 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact865 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact866 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact867 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact866 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact868 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact865 fact867 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact869 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic10 _ _ fact868 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact870 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic53 _ _ _ fact842 fact869 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact871 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact872 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact873 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact874 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact872 fact873 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact875 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact874 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact876 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ _ fact871 fact875 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact877 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic54 _ _ _ fact876 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact878 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic9 _ _ fact877 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact879 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic55 _ _ _ fact842 fact878 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact880 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h1627 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition854
  propLogic29 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact881 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic55 _ _ _ fact842 fact880 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact882 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic3 _ _ fact881 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact883 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact884 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic53 _ _ _ fact842 fact883 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact885 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h1637 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition854
  propLogic29 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact886 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic55 _ _ _ fact842 fact885 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact887 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact859 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact888 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic56 _ _ _ fact887 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact889 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic9 _ _ fact888 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact890 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic55 _ _ _ fact842 fact889 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact891 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact872 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact892 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact893 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact891 fact892 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact894 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic10 _ _ fact893 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact895 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic53 _ _ _ fact842 fact894 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact896 : SeqCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact897 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic53 _ _ _ fact842 fact896 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact898 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic27 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact899 : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic53 _ _ _ fact842 fact898 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact900 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic57 _ _ fact842 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact901 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic4 _ _ fact900 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact902 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact903 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic53 _ _ _ fact842 fact902 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact904 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic25 _ _ _ fact903 fact881 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact905 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic57 _ _ fact842 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact906 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic3 _ _ fact905 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact907 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic4 _ _ fact904 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact908 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic4 _ _ fact904 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact909 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic57 _ _ fact842 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact910 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact911 : T1Space TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact910 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition912 : Nonempty TopologyByExample.Helly.Space := by
  have h1689 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1689
theorem fact913 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h1690 : Nonempty TopologyByExample.Helly.Space := condition912
  propLogic1 _ _ fact911 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact914 : TopologyByExample.HasClosedPoint ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic66 _ _ _ fact913 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact915 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact916 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact915 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact917 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact916 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact918 : ¬(CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact917 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact919 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic94 _ _ _ fact914 fact918 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact920 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact921 : ¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact920 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact922 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic94 _ _ _ fact914 fact921 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact923 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact924 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact925 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic30 _ _ _ fact923 fact924 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact926 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact925 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact927 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact926 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact928 : ¬(CompletelyRegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact927 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact929 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic94 _ _ _ fact914 fact928 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact930 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact931 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact930 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact932 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact933 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact932 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact934 : CountablyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact931 fact933 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact935 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic95 _ _ _ fact914 fact934 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact936 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic2 _ _ fact935 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact937 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact938 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact939 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact937 fact938 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact940 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic95 _ _ _ fact914 fact939 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact941 : ¬(LindelofSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact915 («conditional_rule.sum-lindelof» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact942 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic96 _ _ _ fact914 fact941 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact943 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact944 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact943 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact945 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact944 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact946 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact947 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact946 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact948 : LocallyConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact945 fact947 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact949 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic97 _ _ _ fact914 fact948 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact950 : LocallyPathConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact944 fact946 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact951 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic97 _ _ _ fact914 fact950 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact952 : ¬(RegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact926 («conditional_rule.sum-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact953 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic96 _ _ _ fact914 fact952 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact954 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic3 _ _ fact953 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact955 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ _ fact930 fact910 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact956 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact957 : NormalSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact956 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact958 : NormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact955 fact957 («conditional_rule.sum-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact959 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic97 _ _ _ fact914 fact958 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact960 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact920 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact961 : ¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact960 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact962 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic96 _ _ _ fact914 fact961 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact963 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact964 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact963 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact965 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact964 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact966 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic96 _ _ _ fact914 fact965 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact967 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact968 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact969 : TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact967 fact968 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact970 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic97 _ _ _ fact914 fact969 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact971 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact937 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact972 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact971 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact973 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic7 _ _ _ fact972 fact931 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact974 : SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact973 fact932 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact975 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic97 _ _ _ fact914 fact974 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact976 : ¬(SigmaCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact916 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact977 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic96 _ _ _ fact914 fact976 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact978 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic57 _ _ fact914 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact979 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic4 _ _ fact978 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact980 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact930 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact981 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact982 : WeaklyLocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact980 fact981 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact983 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic97 _ _ _ fact914 fact982 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact984 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic25 _ _ _ fact983 fact953 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact985 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic4 _ _ fact984 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact986 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition987 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := by
  have h1806 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
  exact h1806
theorem fact988 : TopologyByExample.HasClosedPoint (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  have _h1807 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := condition987
  propLogic1 _ _ fact986 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact989 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact990 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact991 : CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact990 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact992 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem fact993 : ¬(PerfectlyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic6 _ _ _ fact991 fact992 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact994 : ¬(NormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic75 _ _ _ _ fact989 fact986 fact993 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact995 : ¬(CompletelyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic3 _ _ fact994 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact996 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic52 _ _ _ fact988 fact995 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact997 : T0Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic1 _ _ fact986 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact998 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact999 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact998 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1000 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact1001 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic4 _ _ fact1000 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1002 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic8 _ _ _ fact999 fact1001 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1003 : ¬(CompletelyRegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic20 _ _ _ fact997 fact1002 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1004 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic52 _ _ _ fact988 fact1003 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1005 : PreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic1 _ _ fact999 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1006 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic51 _ _ _ fact988 fact1005 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1007 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic51 _ _ _ fact988 fact991 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1008 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic52 _ _ _ fact988 fact992 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1009 : LocallyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact998 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1010 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic53 _ _ _ fact988 fact1009 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1011 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic40 _ _ _ fact989 fact986 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1012 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic28 _ _ _ fact1011 fact1001 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1013 : ¬(LocallyPathConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic34 _ _ _ fact1005 fact1012 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1014 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic55 _ _ _ fact988 fact1013 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1015 : HereditarilyLindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact989 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1016 : ¬(RegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic26 _ _ _ fact1015 fact993 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1017 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic55 _ _ _ fact988 fact1016 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1018 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic3 _ _ fact1017 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1019 : ¬(NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic55 _ _ _ fact988 fact994 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1020 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic55 _ _ _ fact988 fact1012 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1021 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic55 _ _ _ fact988 fact993 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1022 : ¬(SecondCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic4 _ _ fact992 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1023 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic55 _ _ _ fact988 fact1022 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1024 : TopologicalSpace.SeparableSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact989 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1025 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic53 _ _ _ fact988 fact1024 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1026 : SeqCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic40 _ _ _ fact990 fact989 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1027 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic53 _ _ _ fact988 fact1026 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1028 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic57 _ _ fact988 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1029 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic4 _ _ fact1028 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1030 : WeaklyLocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact990 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1031 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic53 _ _ _ fact988 fact1030 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1032 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic25 _ _ _ fact1031 fact1017 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1033 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic57 _ _ fact988 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1034 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic3 _ _ fact1033 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1035 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic4 _ _ fact1032 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1036 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic4 _ _ fact1032 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1037 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic57 _ _ fact988 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1038 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
theorem fact1039 : ¬(CompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic3 _ _ fact1038 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1040 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
theorem fact1041 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact1040 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1042 : PerfectlyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact1041 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1043 : CompletelyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact1042 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1044 : PreconnectedSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.preconnectedSpace
theorem fact1045 : SigmaCompactSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.sigmaCompactSpace
theorem fact1046 : LindelofSpace TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact1045 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1047 : ¬(CountablyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic11 _ _ _ fact1046 fact1039 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1048 : TopologyByExample.EuclideanEmbeddable TopologyByExample.InfiniteBroom := TopologyByExample.EuclideanEmbeddable.planar
theorem fact1049 : SecondCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact1048 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1050 : FirstCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact1049 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1051 : T2Space TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact1041 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1052 : T1Space TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact1051 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1053 : Nonempty TopologyByExample.InfiniteBroom := by
  have h1917 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  exact h1917
theorem fact1054 : TopologyByExample.HasClosedPoint TopologyByExample.InfiniteBroom :=
  have _h1918 : Nonempty TopologyByExample.InfiniteBroom := condition1053
  propLogic1 _ _ fact1052 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1055 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
theorem fact1056 : ¬(IndiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic3 _ _ fact1055 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1057 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
theorem fact1058 : ¬(LocallyPathConnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic4 _ _ fact1057 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1059 : ParacompactSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact1041 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1060 : NormalSpace TopologyByExample.InfiniteBroom :=
  propLogic5 _ _ _ fact1059 fact1051 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1061 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact1049 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1062 : ¬(SeqCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic17 _ _ _ fact1041 fact1039 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1063 : T0Space TopologyByExample.InfiniteBroom :=
  propLogic1 _ _ fact1052 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1064 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
theorem fact1065 : ¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic3 _ _ fact1064 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1066 : ¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom) :=
  propLogic4 _ _ fact1065 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1067 : ¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ _ fact1044 fact1056 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.InfiniteBroom)))
theorem fact1068 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact1069 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
theorem fact1070 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic3 _ _ fact1069 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1071 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact1072 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact1071 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1073 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact1072 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1074 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact1073 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1075 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact1071 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1076 : CompletelyRegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact1075 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1077 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact1068 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1078 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact1077 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1079 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact1080 : LindelofSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact1079 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1081 : ¬(CountablyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic11 _ _ _ fact1080 fact1070 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1082 : FirstCountableTopology TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact1079 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1083 : TopologyByExample.SubmetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact1072 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1084 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact1083 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1085 : T2Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact1072 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1086 : T1Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact1085 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1087 : Nonempty TopologyByExample.IrrationalCoordinatePlane := by
  have h1971 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  exact h1971
theorem fact1088 : TopologyByExample.HasClosedPoint TopologyByExample.IrrationalCoordinatePlane :=
  have _h1972 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition1087
  propLogic1 _ _ fact1086 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1089 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
theorem fact1090 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic4 _ _ fact1070 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1091 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact1092 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact1091 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1093 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact1092 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1094 : ParacompactSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact1072 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1095 : NormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic5 _ _ _ fact1094 fact1085 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1096 : RegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact1072 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1097 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact1079 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1098 : ¬(SeqCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic17 _ _ _ fact1072 fact1070 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1099 : T0Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact1086 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1100 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic4 _ _ fact1089 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1101 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic4 _ _ fact1100 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1102 : T25Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact1084 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1103 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
theorem fact1104 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ _ fact1078 fact1090 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1105 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MichaelLine) := TopologyByExample.MichaelLine.not_weaklyLocallyCompactSpace
theorem fact1106 : ¬(CompactSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact1105 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
theorem fact1107 : CompletelyNormalSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instCompletelyNormalSpace
theorem fact1108 : ZeroDimensionalSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instZeroDimensionalSpace
theorem fact1109 : CompletelyRegularSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1108 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MichaelLine)))
theorem fact1110 : TotallySeparatedSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instTotallySeparatedSpace
theorem fact1111 : TotallyDisconnectedSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1110 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.MichaelLine)))
theorem fact1112 : ¬(DiscreteTopology TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact1105 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
theorem fact1113 : ¬(PreconnectedSpace TopologyByExample.MichaelLine) :=
  propLogic20 _ _ _ fact1111 fact1112 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.MichaelLine)))
theorem fact1114 : ¬(∀ s : Set TopologyByExample.MichaelLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.MichaelLine.not_countableExtent
theorem fact1115 : ¬(∀ s : Set TopologyByExample.MichaelLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ fact1114 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.MichaelLine)) (h1 := h1))
theorem fact1116 : ¬(CountablyCompactSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact1115 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.MichaelLine)))
theorem fact1117 : FirstCountableTopology TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instFirstCountableTopology
theorem fact1118 : ¬(LindelofSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact1114 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.MichaelLine)))
theorem fact1119 : ¬(PerfectlyNormalSpace TopologyByExample.MichaelLine) := TopologyByExample.MichaelLine.not_perfectlyNormalSpace
theorem fact1120 : ¬(LocallyConnectedSpace TopologyByExample.MichaelLine) :=
  propLogic20 _ _ _ fact1108 fact1119 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MichaelLine)))
theorem fact1121 : ¬(LocallyPathConnectedSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact1120 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MichaelLine)))
theorem fact1122 : ParacompactSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instParacompactSpace
theorem fact1123 : TopologyByExample.MetacompactSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1122 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.MichaelLine)))
theorem fact1124 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact1119 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MichaelLine)))
theorem fact1125 : NormalSpace TopologyByExample.MichaelLine :=
  propLogic2 _ _ fact1107 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MichaelLine)))
theorem fact1126 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact1113 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MichaelLine)))
theorem fact1127 : RegularSpace TopologyByExample.MichaelLine :=
  propLogic2 _ _ fact1109 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.MichaelLine)))
theorem fact1128 : ¬(SecondCountableTopology TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact1118 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
theorem fact1129 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MichaelLine) :=
  propLogic23 _ _ _ fact1123 fact1118 (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
theorem fact1130 : ¬(SeqCompactSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact1116 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.MichaelLine)))
theorem fact1131 : ¬(SigmaCompactSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact1118 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
theorem fact1132 : T2Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1110 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MichaelLine)))
theorem fact1133 : T1Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1132 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MichaelLine)))
theorem fact1134 : T0Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1133 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.MichaelLine)))
theorem fact1135 : T25Space TopologyByExample.MichaelLine :=
  propLogic2 _ _ fact1110 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MichaelLine)))
theorem fact1136 : ¬(DiscreteTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact260 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1137 : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.extremallyDisconnected
theorem fact1138 : TotallySeparatedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic40 _ _ _ fact1137 fact231 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1139 : TotallyDisconnectedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic1 _ _ fact1138 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1140 : ¬(LocallyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic25 _ _ _ fact1139 fact1136 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1141 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ _ fact1137 fact231 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1142 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact1141 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1143 : ¬(LocallyPathConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic11 _ _ _ fact1142 fact1136 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1144 : TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact236 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1145 : TopologicalSpace.SeparableSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.separableSpace
theorem fact1146 : T0Space TopologyByExample.NovakSpace.Carrier :=
  propLogic1 _ _ fact232 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1147 : T25Space TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact1138 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1148 : ZeroDimensionalSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic40 _ _ _ fact1137 fact1144 (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1149 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1150 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := TopologyByExample.omegaOne_not_finitelyManyOrbits
theorem fact1151 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1150 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OmegaOne)))
theorem fact1152 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic30 _ _ _ fact1149 fact1151 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact1153 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1154 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1155 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2073 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h2072 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic1 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact1154 h2073
    exact h2072
theorem fact1156 : TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne := TopologyByExample.PointGames.omegaOne.2
theorem fact1157 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1156 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1158 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1159 : ¬(IndiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1158 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1160 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic26 _ _ _ fact1157 fact1159 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOne)))
theorem fact1161 : ¬(PreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic35 _ _ _ _ fact1155 fact1149 fact1160 (fun _ _ _ ↦ «conditional_rule.completely-normal-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1162 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact1163 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1164 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1163 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact1165 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1164 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1166 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1158 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1167 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1166 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact1168 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact1169 : T0Space TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1149 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1170 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ _ fact1157 fact1169 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1171 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2097 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h2096 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1154 h2097
    exact h2096
theorem fact1172 : T1Space TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1171 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1173 : Nonempty TopologyByExample.OmegaOne := by
  have h2099 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h2099
theorem fact1174 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h2100 : Nonempty TopologyByExample.OmegaOne := condition1173
  propLogic1 _ _ fact1172 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1175 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OmegaOne.bddAbove_of_countable
theorem fact1176 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1175 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1177 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic25 _ _ _ fact1149 fact1167 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact1178 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic40 _ _ _ fact1149 fact1172 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1179 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic25 _ _ _ fact1178 fact1167 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact1180 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact1171 fact1177 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1181 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1155 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1182 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact1171 fact1152 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1183 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1157 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1184 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1162 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact1185 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1184 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1186 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2123 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h2122 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic7 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact1154 fact1164 h2123
    exact h2122
theorem fact1187 : ¬(SigmaCompactSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1176 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1188 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1189 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic45 _ _ _ _ fact1171 fact1178 fact1188 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1190 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic19 _ _ _ fact1189 fact1169 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1191 : T25Space TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1170 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1192 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2133 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition853
  propLogic61 _ _ fact871 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1193 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1194 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact847 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1195 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2140 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition853
  propLogic29 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1196 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1197 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1198 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact872 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1199 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact1198 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1200 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1201 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1202 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact865 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1203 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic9 _ _ fact876 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1204 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2159 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition853
  propLogic29 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1205 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1206 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1207 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2166 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition853
  propLogic29 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1208 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2169 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition853
  propLogic29 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1209 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact872 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1210 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact891 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1211 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1212 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1213 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact871 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1214 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1213 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1215 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact1214 («conditional_rule.open-extension-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1216 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2186 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition853
  propLogic29 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1217 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2189 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition853
  propLogic29 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1218 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2192 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition853
  propLogic29 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1219 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2195 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition853
  propLogic29 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1220 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2198 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition853
  propLogic29 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1221 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1222 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h2203 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition853
  propLogic29 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1223 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1224 : PerfectlyNormalSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1225 : CompletelyNormalSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1224 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1226 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic46 _ _ fact1225 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.RadialInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1227 : Nonempty TopologyByExample.RadialInterval := by
  have h2212 : Nonempty TopologyByExample.RadialInterval := inferInstance
  exact h2212
theorem fact1228 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2213 : Nonempty TopologyByExample.RadialInterval := condition1227
  propLogic29 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1229 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1230 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1231 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) := TopologyByExample.RadialInterval.not_firstCountableTopology
theorem fact1232 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic60 _ _ fact1231 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1233 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1234 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1235 : TopologyByExample.CWComplexSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.cwComplex
theorem fact1236 : LocallyConnectedSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1235 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1237 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic46 _ _ fact1236 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1238 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.locallyArcConnectedSpace
theorem fact1239 : LocallyPathConnectedSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1238 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1240 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic46 _ _ fact1239 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1241 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2234 : Nonempty TopologyByExample.RadialInterval := condition1227
  propLogic29 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RadialInterval)))
theorem fact1242 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1243 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1244 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2241 : Nonempty TopologyByExample.RadialInterval := condition1227
  propLogic29 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1245 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2244 : Nonempty TopologyByExample.RadialInterval := condition1227
  propLogic29 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1246 : ¬(SecondCountableTopology TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1231 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1247 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic60 _ _ fact1246 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1248 : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
theorem fact1249 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1224 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialInterval)))
theorem fact1250 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialInterval) :=
  propLogic104 _ _ _ fact1248 fact1249 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RadialInterval)) (h2 := h2))
theorem fact1251 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic60 _ _ fact1250 («conditional_rule.open-extension-separable» (X := (TopologyByExample.RadialInterval)))
theorem fact1252 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1253 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1254 : T1Space TopologyByExample.RadialInterval := inferInstance
theorem fact1255 : T0Space TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1254 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1256 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic46 _ _ fact1255 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1257 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2265 : Nonempty TopologyByExample.RadialInterval := condition1227
  propLogic29 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RadialInterval)))
theorem fact1258 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2268 : Nonempty TopologyByExample.RadialInterval := condition1227
  propLogic29 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1259 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2271 : Nonempty TopologyByExample.RadialInterval := condition1227
  propLogic29 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.RadialInterval)))
theorem fact1260 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2274 : Nonempty TopologyByExample.RadialInterval := condition1227
  propLogic29 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.RadialInterval)))
theorem fact1261 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2277 : Nonempty TopologyByExample.RadialInterval := condition1227
  propLogic29 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1262 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1263 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2282 : Nonempty TopologyByExample.RadialInterval := condition1227
  propLogic29 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RadialInterval)))
theorem fact1264 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact1265 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact1266 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic19 _ _ _ fact1264 fact1265 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact1267 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact1266 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact1268 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic50 _ _ _ fact847 fact1267 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1269 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic10 _ _ fact1268 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1270 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := by
  have h2294 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition853
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h2294
  have h2293 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  exact h2293
theorem fact1271 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h2295 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition1270
  propLogic29 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1272 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact1273 : FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic50 _ _ _ fact1198 fact1272 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1274 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic10 _ _ fact1273 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1275 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1276 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1277 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact1278 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic2 _ _ fact1277 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact1279 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact1278 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact1280 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic50 _ _ _ fact865 fact1279 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1281 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic10 _ _ fact1280 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1282 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic54 _ _ _ fact876 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1283 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic9 _ _ fact1282 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1284 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1285 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h2320 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition1270
  propLogic29 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1286 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h2323 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition1270
  propLogic29 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1287 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact1288 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic56 _ _ _ fact1287 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1289 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic9 _ _ fact1288 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1290 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact1291 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic50 _ _ _ fact891 fact1290 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1292 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic10 _ _ fact1291 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1293 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic27 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1294 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1295 : PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1296 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1297 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1298 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact1299 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact1300 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1299 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1301 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic30 _ _ _ fact1298 fact1300 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1302 : TopologyByExample.ArtinianSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.artinian
theorem fact1303 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1304 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1305 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1306 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1305 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1307 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1304 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1308 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic26 _ _ _ fact1306 fact1307 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1309 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact1308 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1310 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1311 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1310 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1312 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact1311 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1313 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1303 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1314 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1313 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1315 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact1316 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1297 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1317 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1298 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1318 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2366 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2366
theorem fact1319 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h2367 : Nonempty TopologyByExample.PosetTwoZeros := condition1318
  propLogic0 _ _ _ fact1303 fact1317 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1320 : LindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1305 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1321 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1310 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1322 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1297 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1323 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact1307 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1324 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1325 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic40 _ _ _ fact1324 fact1311 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1326 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact1325 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1327 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic40 _ _ _ fact1305 fact1316 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1328 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1305 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1329 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic40 _ _ _ fact1303 fact1298 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1330 : SigmaCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1303 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1331 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ _ fact1302 fact1315 (fun _ _ ↦ «conditional_rule.artinian-t1-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1332 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1331 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1333 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1332 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1334 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1303 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1335 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ _ fact1321 fact1307 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1336 : TopologyByExample.AnticompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.anticompactSpace
theorem fact1337 : ¬(Countable TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_countable
theorem fact1338 : ¬(SigmaCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic6 _ _ _ fact1336 fact1337 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1339 : ¬(CompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1338 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1340 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h2404 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h2404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1341 : Nonempty TopologyByExample.FortissimoSierpinski := by
  have h2406 : Nonempty TopologyByExample.FortissimoSierpinski := inferInstance
  exact h2406
theorem fact1342 : ¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2405 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1340
  have _h2407 : Nonempty TopologyByExample.FortissimoSierpinski := condition1341
  propLogic71 _ _ _ fact1339 («conditional_rule.product-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1343 : ¬(R0Space TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_r0Space
theorem fact1344 : ¬(PerfectlyNormalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1343 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1345 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1346 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact1345 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1347 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact1348 : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact1347 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1349 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact1350 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic3 _ _ fact1349 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1351 : ¬(CompletelyNormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic123 _ _ _ _ _ _ _ _ _ fact1344 fact1346 fact1348 fact1350 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1352 : ¬(RegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact1343 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1353 : ¬(CompletelyRegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1352 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1354 : ¬(CompletelyRegularSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2424 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1340
  have _h2425 : Nonempty TopologyByExample.FortissimoSierpinski := condition1341
  propLogic71 _ _ _ fact1353 («conditional_rule.product-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1355 : ¬(∀ s : Set TopologyByExample.FortissimoSierpinski, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.FortissimoSierpinski.not_limitPointCompact
theorem fact1356 : ¬(CountablyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1355 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1357 : ¬(CountablyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2430 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1340
  propLogic42 _ _ fact1356 («conditional_rule.product-countably-compact-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1358 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1359 : ParacompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.paracompactSpace
theorem fact1360 : ParacompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic124 _ _ _ fact1358 fact1359 («conditional_rule.product-compact-paracompact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1361 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic1 _ _ fact1360 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1362 : ¬(SequentialSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_sequentialSpace
theorem fact1363 : ¬(FrechetUrysohnSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1362 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1364 : ¬(FirstCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1363 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1365 : ¬(FirstCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2441 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1340
  propLogic42 _ _ fact1364 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1366 : LindelofSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.lindelofSpace
theorem fact1367 : LindelofSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic125 _ _ _ _ _ fact1358 fact1366 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1368 : ¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2446 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1340
  have _h2447 : Nonempty TopologyByExample.FortissimoSierpinski := condition1341
  propLogic72 _ _ _ fact1349 («conditional_rule.product-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1369 : ¬(LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic4 _ _ fact1349 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1370 : ¬(LocallyPathConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2452 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1340
  have _h2453 : Nonempty TopologyByExample.FortissimoSierpinski := condition1341
  propLogic72 _ _ _ fact1369 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1371 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1352 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1372 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2458 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1340
  have _h2459 : Nonempty TopologyByExample.FortissimoSierpinski := condition1341
  propLogic71 _ _ _ fact1371 («conditional_rule.product-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1373 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1374 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact1373 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1375 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.almostDiscreteSpace
theorem fact1376 : CompletelyNormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact1375 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1377 : NormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact1376 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1378 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FortissimoSierpinski :=
  propLogic1 _ _ fact1359 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1379 : NormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic126 _ _ _ _ _ _ _ _ _ _ _ fact1358 fact1374 fact1347 fact1377 fact1378 («conditional_rule.product-normal-compact-regular-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1380 : ¬(PerfectlyNormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2472 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1340
  propLogic42 _ _ fact1344 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1381 : ¬(RegularSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2475 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1340
  have _h2476 : Nonempty TopologyByExample.FortissimoSierpinski := condition1341
  propLogic71 _ _ _ fact1352 («conditional_rule.product-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1382 : TopologyByExample.ScatteredSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact1375 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1383 : ¬(SecondCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic22 _ _ _ fact1382 fact1338 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1384 : ¬(SecondCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2483 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1340
  propLogic42 _ _ fact1383 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1385 : ¬(∀ S : Set (Set TopologyByExample.FortissimoSierpinski), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6 _ _ _ fact1375 fact1337 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)) (h2 := h2))
theorem fact1386 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact1385 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1387 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2490 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1340
  propLogic42 _ _ fact1386 («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1388 : ¬(SeqCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic4 _ _ fact1357 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1389 : ¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2495 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1340
  have _h2496 : Nonempty TopologyByExample.FortissimoSierpinski := condition1341
  propLogic71 _ _ _ fact1338 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1390 : T0Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact1346 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1391 : T0Space TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact1382 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1392 : T0Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic62 _ _ _ fact1390 fact1391 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1393 : ¬(T1Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact1343 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1394 : ¬(T1Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2507 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1340
  have _h2508 : Nonempty TopologyByExample.FortissimoSierpinski := condition1341
  propLogic71 _ _ _ fact1393 («conditional_rule.product-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1395 : ¬(T2Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact1393 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1396 : ¬(T2Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2513 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1340
  have _h2514 : Nonempty TopologyByExample.FortissimoSierpinski := condition1341
  propLogic71 _ _ _ fact1395 («conditional_rule.product-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1397 : ¬(T25Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact1395 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1398 : ¬(T25Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2519 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1340
  have _h2520 : Nonempty TopologyByExample.FortissimoSierpinski := condition1341
  propLogic71 _ _ _ fact1397 («conditional_rule.product-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1399 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact1153 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1400 : Nonempty (WithTopology (ℕ) ⊤) := by
  have h2526 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2526
  have h2525 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2526
    exact (inferInstance))
  exact h2525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1401 : Nonempty (ℕ → TopologyByExample.OmegaOne) := by
  have h2528 : Nonempty (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h2528
theorem fact1402 : ¬(CompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2527 : Nonempty (WithTopology (ℕ) ⊤) := condition1400
  have _h2529 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1401
  propLogic56 _ _ _ fact1399 («conditional_rule.product-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1403 : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePower.not_completelyNormalSpace
theorem fact1404 : ¬(CompletelyNormalSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2532 : Nonempty (WithTopology (ℕ) ⊤) := condition1400
  propLogic42 _ _ fact1403 («conditional_rule.product-completely-normal-second-factor» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1405 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1406 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1405 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact1407 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact1406 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1408 : CompletelyRegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1157 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1409 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ _ fact1407 fact1408 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1410 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1411 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1186 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1412 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1411 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1413 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic127 _ _ _ _ _ fact1410 fact1412 («conditional_rule.product-countably-compact-compact-factor» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1414 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic12 _ _ fact1176 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1415 : ¬(LindelofSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2553 : Nonempty (WithTopology (ℕ) ⊤) := condition1400
  propLogic42 _ _ fact1414 («conditional_rule.product-lindelof-second-factor» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1416 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1407 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1417 : SecondCountableTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1418 : NormalSpace (ℕ → TopologyByExample.OmegaOne) := TopologyByExample.OmegaOnePower.instNormalSpace
theorem fact1419 : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact1412 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1420 : NormalSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic128 _ _ _ _ _ _ _ _ _ _ _ fact1410 fact1416 fact1417 fact1418 fact1419 («conditional_rule.product-normal-compact-regular-second-countable» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1421 : RegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1183 («conditional_rule.countable-power-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1422 : RegularSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ _ fact1416 fact1421 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1423 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact1424 : SeqCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic40 _ _ _ fact1410 fact1423 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1425 : SeqCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ _ fact1424 fact1411 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1426 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact1153 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1427 : ¬(SigmaCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2573 : Nonempty (WithTopology (ℕ) ⊤) := condition1400
  have _h2574 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1401
  propLogic56 _ _ _ fact1426 («conditional_rule.product-sigma-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1428 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h2579 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2579
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2579
    exact (not_subsingleton X))
theorem fact1429 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact1405 fact1428 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1430 : ¬(T0Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2581 : Nonempty (WithTopology (ℕ) ⊤) := condition1400
  have _h2582 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1401
  propLogic54 _ _ _ fact1429 («conditional_rule.product-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1431 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact1429 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact1432 : ¬(T1Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2587 : Nonempty (WithTopology (ℕ) ⊤) := condition1400
  have _h2588 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1401
  propLogic54 _ _ _ fact1431 («conditional_rule.product-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1433 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1405 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1434 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic8 _ _ _ fact1423 fact1428 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1435 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic23 _ _ _ fact1433 fact1434 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1436 : ¬(T2Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2597 : Nonempty (WithTopology (ℕ) ⊤) := condition1400
  have _h2598 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1401
  propLogic54 _ _ _ fact1435 («conditional_rule.product-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1437 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact1405 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1438 : ¬(Finite (WithTopology (ℕ) ⊤)) := TopologyByExample.IndiscreteCardinality.nat_not_finite
theorem fact1439 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic22 _ _ _ fact1410 fact1438 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithTopology (ℕ) ⊤)))
theorem fact1440 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact1437 fact1439 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1441 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2607 : Nonempty (WithTopology (ℕ) ⊤) := condition1400
  have _h2608 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1401
  propLogic54 _ _ _ fact1440 («conditional_rule.product-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1442 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact1435 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1443 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2613 : Nonempty (WithTopology (ℕ) ⊤) := condition1400
  have _h2614 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1401
  propLogic54 _ _ _ fact1442 («conditional_rule.product-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1444 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact1435 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1445 : ¬(T25Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2619 : Nonempty (WithTopology (ℕ) ⊤) := condition1400
  have _h2620 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1401
  propLogic54 _ _ _ fact1444 («conditional_rule.product-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1446 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact1153 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1447 : ¬(WeaklyLocallyCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2625 : Nonempty (WithTopology (ℕ) ⊤) := condition1400
  have _h2626 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1401
  propLogic56 _ _ _ fact1446 («conditional_rule.product-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1448 : ZeroDimensionalSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1189 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1449 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ _ fact1406 fact1448 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1450 : Nonempty TopologyByExample.LeftRay := by
  have h2633 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  exact h2633
theorem fact1451 : ¬(CompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2634 : Nonempty TopologyByExample.LeftRay := condition1450
  have _h2635 : Nonempty TopologyByExample.PosetTwoZeros := condition1318
  propLogic54 _ _ _ fact917 («conditional_rule.product-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1452 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2638 : Nonempty TopologyByExample.LeftRay := condition1450
  propLogic42 _ _ fact1304 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1453 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2641 : Nonempty TopologyByExample.LeftRay := condition1450
  have _h2642 : Nonempty TopologyByExample.PosetTwoZeros := condition1318
  propLogic54 _ _ _ fact927 («conditional_rule.product-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1454 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instPathPreconnectedSpace
theorem fact1455 : PreconnectedSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1454 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1456 : PreconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic5 _ _ _ fact1455 fact1312 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1457 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace
theorem fact1458 : PreirreducibleSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic5 _ _ _ fact1457 fact1310 (fun _ _ ↦ «conditional_rule.product-hyperconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1459 : ¬(LindelofSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2651 : Nonempty TopologyByExample.PosetTwoZeros := condition1318
  propLogic42 _ _ fact915 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1460 : LocallyConnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic5 _ _ _ fact947 fact1321 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1461 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact924 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1462 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1461 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1463 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2660 : Nonempty TopologyByExample.LeftRay := condition1450
  have _h2661 : Nonempty TopologyByExample.PosetTwoZeros := condition1318
  propLogic54 _ _ _ fact1462 («conditional_rule.product-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1464 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact925 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1465 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2666 : Nonempty TopologyByExample.PosetTwoZeros := condition1318
  propLogic42 _ _ fact1464 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1466 : ¬(RegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2669 : Nonempty TopologyByExample.LeftRay := condition1450
  have _h2670 : Nonempty TopologyByExample.PosetTwoZeros := condition1318
  propLogic54 _ _ _ fact926 («conditional_rule.product-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1467 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact915 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1468 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2675 : Nonempty TopologyByExample.PosetTwoZeros := condition1318
  propLogic42 _ _ fact1467 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1469 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic5 _ _ _ fact968 fact1328 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1470 : SeqCompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic5 _ _ _ fact932 fact1329 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1471 : T0Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic5 _ _ _ fact923 fact1317 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1472 : ¬(T1Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2684 : Nonempty TopologyByExample.LeftRay := condition1450
  have _h2685 : Nonempty TopologyByExample.PosetTwoZeros := condition1318
  propLogic54 _ _ _ fact924 («conditional_rule.product-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1473 : ¬(T2Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2688 : Nonempty TopologyByExample.LeftRay := condition1450
  have _h2689 : Nonempty TopologyByExample.PosetTwoZeros := condition1318
  propLogic54 _ _ _ fact1461 («conditional_rule.product-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1474 : ¬(TotallyDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact924 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1475 : ¬(TotallyDisconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2694 : Nonempty TopologyByExample.LeftRay := condition1450
  have _h2695 : Nonempty TopologyByExample.PosetTwoZeros := condition1318
  propLogic54 _ _ _ fact1474 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1476 : ¬(TotallySeparatedSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1461 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1477 : ¬(TotallySeparatedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2700 : Nonempty TopologyByExample.LeftRay := condition1450
  have _h2701 : Nonempty TopologyByExample.PosetTwoZeros := condition1318
  propLogic54 _ _ _ fact1476 («conditional_rule.product-totally-separated» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1478 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact1457 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1479 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay :=
  propLogic40 _ _ _ fact957 fact1478 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LeftRay)))
theorem fact1480 : TopologyByExample.UltraconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic5 _ _ _ fact1479 fact1325 (fun _ _ ↦ «conditional_rule.product-ultraconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1481 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1461 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1482 : ¬(T25Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2712 : Nonempty TopologyByExample.LeftRay := condition1450
  have _h2713 : Nonempty TopologyByExample.PosetTwoZeros := condition1318
  propLogic54 _ _ _ fact1481 («conditional_rule.product-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1483 : ¬(ZeroDimensionalSpace TopologyByExample.LeftRay) :=
  propLogic26 _ _ _ fact923 fact1476 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LeftRay)))
theorem fact1484 : ¬(ZeroDimensionalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h2718 : Nonempty TopologyByExample.LeftRay := condition1450
  have _h2719 : Nonempty TopologyByExample.PosetTwoZeros := condition1318
  propLogic54 _ _ _ fact1483 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1485 : ∃ s : Set TopologyByExample.RadialMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialMetric.exists_closed_discrete_continuum_le
theorem fact1486 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialMetric) := TopologyByExample.RadialMetric.not_weaklyLocallyCompactSpace
theorem fact1487 : ¬(CompactSpace TopologyByExample.RadialMetric) :=
  propLogic3 _ _ fact1486 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RadialMetric)))
theorem fact1488 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialMetric := inferInstance
theorem fact1489 : TopologicalSpace.MetrizableSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1488 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RadialMetric)))
theorem fact1490 : PerfectlyNormalSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1489 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RadialMetric)))
theorem fact1491 : CompletelyNormalSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1490 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialMetric)))
theorem fact1492 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1488 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.RadialMetric)))
theorem fact1493 : CompletelyRegularSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1492 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.RadialMetric)))
theorem fact1494 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialMetric := inferInstance
theorem fact1495 : PreconnectedSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1494 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialMetric)))
theorem fact1496 : ParacompactSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1489 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RadialMetric)))
theorem fact1497 : ¬(∀ s : Set TopologyByExample.RadialMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic21 _ _ fact1485 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialMetric)) (h1 := h1))
theorem fact1498 : ¬(LindelofSpace TopologyByExample.RadialMetric) :=
  propLogic4 _ _ fact1497 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialMetric)))
theorem fact1499 : ¬(∀ S : Set (Set TopologyByExample.RadialMetric), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic28 _ _ _ fact1496 fact1498 (fun _ h2 ↦ «conditional_rule.paracompact-countable-chain-condition-implies-lindelof» (X := (TopologyByExample.RadialMetric)) (h2 := h2))
theorem fact1500 : ¬(∀ s : Set TopologyByExample.RadialMetric, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ fact1497 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.RadialMetric)) (h1 := h1))
theorem fact1501 : ¬(CountablyCompactSpace TopologyByExample.RadialMetric) :=
  propLogic3 _ _ fact1500 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.RadialMetric)))
theorem fact1502 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1490 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialMetric)))
theorem fact1503 : FirstCountableTopology TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1489 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RadialMetric)))
theorem fact1504 : TopologyByExample.SeparableCompression TopologyByExample.RadialMetric := TopologyByExample.SeparableCompression.radial
theorem fact1505 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1504 (fun _ ↦ «conditional_rule.separable-compression-implies-submetrizable» (X := (TopologyByExample.RadialMetric)))
theorem fact1506 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1505 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialMetric)))
theorem fact1507 : T2Space TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1489 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RadialMetric)))
theorem fact1508 : T1Space TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1507 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RadialMetric)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1509 : Nonempty TopologyByExample.RadialMetric := by
  have h2760 : Nonempty TopologyByExample.RadialMetric := inferInstance
  exact h2760
theorem fact1510 : TopologyByExample.HasClosedPoint TopologyByExample.RadialMetric :=
  have _h2761 : Nonempty TopologyByExample.RadialMetric := condition1509
  propLogic1 _ _ fact1508 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialMetric)))
theorem fact1511 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialMetric := TopologyByExample.RadialMetric.locallyArcConnectedSpace
theorem fact1512 : LocallyPathConnectedSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1511 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialMetric)))
theorem fact1513 : LocallyConnectedSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1512 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialMetric)))
theorem fact1514 : NormalSpace TopologyByExample.RadialMetric :=
  propLogic5 _ _ _ fact1496 fact1507 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RadialMetric)))
theorem fact1515 : RegularSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1489 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RadialMetric)))
theorem fact1516 : ¬(SecondCountableTopology TopologyByExample.RadialMetric) :=
  propLogic4 _ _ fact1498 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RadialMetric)))
theorem fact1517 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialMetric) :=
  propLogic4 _ _ fact1499 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RadialMetric)))
theorem fact1518 : ¬(SeqCompactSpace TopologyByExample.RadialMetric) :=
  propLogic17 _ _ _ fact1489 fact1487 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.RadialMetric)))
theorem fact1519 : ¬(SigmaCompactSpace TopologyByExample.RadialMetric) :=
  propLogic4 _ _ fact1498 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialMetric)))
theorem fact1520 : T0Space TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1508 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialMetric)))
theorem fact1521 : T25Space TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1506 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialMetric)))
theorem fact1522 : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1523 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem fact1524 : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic20 _ _ _ fact1522 fact1523 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1525 : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem fact1526 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1527 : T1Space TopologyByExample.RudinDowker.Space :=
  propLogic1 _ _ fact1522 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1528 : R0Space TopologyByExample.RudinDowker.Space :=
  propLogic1 _ _ fact1527 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1529 : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic5 _ _ _ fact1526 fact1528 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1530 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
theorem fact1531 : ¬(CountablyCompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic3 _ _ fact1530 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1532 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_scatteredSpace
theorem fact1533 : ¬(DiscreteTopology TopologyByExample.RudinDowker.Space) :=
  propLogic3 _ _ fact1532 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1534 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1535 : ¬(FirstCountableTopology TopologyByExample.RudinDowker.Space) :=
  propLogic129 _ _ _ _ fact1534 fact1527 fact1533 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1536 : TopologyByExample.PseudonormalSpace TopologyByExample.RudinDowker.Space :=
  propLogic2 _ _ fact1526 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1537 : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic19 _ _ _ fact1527 fact1536 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1538 : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogic40 _ _ _ fact1534 fact1537 (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1539 : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogic4 _ _ fact1525 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1540 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic20 _ _ _ fact1538 fact1539 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1541 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ _ fact1534 fact1527 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1542 : T0Space TopologyByExample.RudinDowker.Space :=
  propLogic1 _ _ fact1527 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1543 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic2 _ _ fact1541 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1544 : T25Space TopologyByExample.RudinDowker.Space :=
  propLogic7 _ _ _ fact1542 fact1537 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1545 : Finite Prop := inferInstance
theorem fact1546 : AlexandrovDiscrete Prop :=
  propLogic1 _ _ fact1545 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
theorem fact1547 : TopologyByExample.AlmostDiscreteSpace Prop := TopologyByExample.sierpinski_almost
theorem fact1548 : CompactSpace Prop :=
  propLogic1 _ _ fact1545 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact1549 : CompletelyNormalSpace Prop := inferInstance
theorem fact1550 : T0Space Prop := inferInstance
theorem fact1551 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact1552 : ¬(R0Space Prop) :=
  propLogic30 _ _ _ fact1550 fact1551 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact1553 : ¬(RegularSpace Prop) :=
  propLogic4 _ _ fact1552 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact1554 : ¬(CompletelyRegularSpace Prop) :=
  propLogic3 _ _ fact1553 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact1555 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact1556 : PreconnectedSpace Prop :=
  propLogic1 _ _ fact1555 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact1557 : CountablyCompactSpace Prop :=
  propLogic2 _ _ fact1548 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Prop)))
theorem fact1558 : TopologyByExample.CountablyParacompactSpace Prop :=
  propLogic2 _ _ fact1557 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Prop)))
theorem fact1559 : SecondCountableTopology Prop :=
  propLogic2 _ _ fact1545 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact1560 : FirstCountableTopology Prop :=
  propLogic1 _ _ fact1559 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
theorem fact1561 : LindelofSpace Prop :=
  propLogic1 _ _ fact1559 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Prop)))
theorem fact1562 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact1563 : LocallyConnectedSpace Prop :=
  propLogic1 _ _ fact1562 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact1564 : ¬(T2Space Prop) :=
  propLogic4 _ _ fact1551 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact1565 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic3 _ _ fact1564 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact1566 : NormalSpace Prop :=
  propLogic2 _ _ fact1549 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact1567 : TopologyByExample.PSpace Prop :=
  propLogic2 _ _ fact1546 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (Prop)))
theorem fact1568 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic3 _ _ fact1552 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact1569 : TopologyByExample.ScatteredSpace Prop :=
  propLogic2 _ _ fact1547 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (Prop)))
theorem fact1570 : TopologicalSpace.SeparableSpace Prop :=
  propLogic2 _ _ fact1559 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Prop)))
theorem fact1571 : SeqCompactSpace Prop :=
  propLogic40 _ _ _ fact1548 fact1569 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Prop)))
theorem fact1572 : SigmaCompactSpace Prop :=
  propLogic2 _ _ fact1548 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Prop)))
theorem fact1573 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic4 _ _ fact1551 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact1574 : ¬(TotallySeparatedSpace Prop) :=
  propLogic4 _ _ fact1564 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact1575 : ¬(T25Space Prop) :=
  propLogic4 _ _ fact1564 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact1576 : WeaklyLocallyCompactSpace Prop :=
  propLogic2 _ _ fact1548 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Prop)))
theorem fact1577 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic26 _ _ _ fact1550 fact1574 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact1578 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact873 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1579 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic54 _ _ _ fact1578 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1580 : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact845 (fun _ ↦ «conditional_rule.metrizable-implies-pseudometrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1581 : TopologyByExample.EmbedsInWGroup TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1580 (fun _ ↦ «conditional_rule.pseudometrizable-implies-embeds-in-w-group» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1582 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1581 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1583 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact849 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1584 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact1585 : R0Space TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact1584 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1586 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic5 _ _ _ fact1583 fact1585 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1587 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact1582 fact1586 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1588 : Nonempty TopologyByExample.CountableBouquet := by
  have h2887 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h2887
theorem fact1589 : ¬(PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  have _h2886 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition853
  have _h2888 : Nonempty TopologyByExample.CountableBouquet := condition1588
  propLogic29 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1590 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact872 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1591 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ _ fact1590 fact1578 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1592 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic54 _ _ _ fact1591 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1593 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact846 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1594 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact848 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1595 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact1593 fact1594 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1596 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1597 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact1596 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1598 : LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact1590 fact1597 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1599 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact845 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1600 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact845 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1601 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ _ fact1599 fact1600 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1602 : NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact1601 fact1583 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1603 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  have _h2915 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition853
  have _h2916 : Nonempty TopologyByExample.CountableBouquet := condition1588
  propLogic29 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1604 : PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact846 fact848 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1605 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact845 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1606 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact1586 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1607 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic50 _ _ _ fact1605 fact1606 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1608 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic17 _ _ _ fact845 fact1578 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1609 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic54 _ _ _ fact1608 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1610 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic54 _ _ _ fact873 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1611 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact1590 fact873 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1612 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic54 _ _ _ fact1611 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1613 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1614 : CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact1613 fact161 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1615 : ¬(CompletelyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact805 («conditional_rule.sum-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1616 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1613 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1617 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact161 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1618 : CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact1616 fact1617 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1619 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact166 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1620 : LindelofSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact813 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1621 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact161 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1622 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1621 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1623 : LindelofSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact1620 fact1622 («conditional_rule.sum-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1624 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact1625 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact1624 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1626 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1625 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1627 : LocallyConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact817 fact1626 («conditional_rule.sum-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1628 : ¬(LocallyPathConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact821 («conditional_rule.sum-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1629 : ¬(NormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact804 («conditional_rule.sum-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1630 : ¬(TopologyByExample.CountableSpread TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_countableSpread
theorem fact1631 : ¬(HereditarilyLindelofSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact1630 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-spread» (X := (TopologyByExample.ContinuumCube)))
theorem fact1632 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact1631 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1633 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1632 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1634 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact1635 : TopologicalSpace.SeparableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact831 fact1634 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1636 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact1637 : ¬(SeqCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1636 («conditional_rule.sum-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1638 : SigmaCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1613 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1639 : SigmaCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact1638 fact1621 («conditional_rule.sum-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1640 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1641 : T0Space (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact1640 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1642 : T0Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact1641 fact201 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1643 : WeaklyLocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1613 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1644 : WeaklyLocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact1643 fact209 («conditional_rule.sum-weakly-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1645 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact917 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1646 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1645 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1647 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact1648 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact1647 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1649 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact927 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1650 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1649 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1651 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact933 fact811 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1652 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1617 fact1651 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1653 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact1617 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1654 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact933 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1655 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1656 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1654 fact1655 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1657 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1653 fact1656 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1658 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact166 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1659 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact915 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1660 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1659 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1661 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact947 fact818 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1662 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1626 fact1661 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1663 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic56 _ _ _ fact822 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1664 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1663 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1665 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact1647 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1666 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact1665 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1667 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact1666 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1668 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ _ fact161 fact162 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1669 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact957 fact827 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1670 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1668 fact1669 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1671 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact1665 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1672 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact926 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1673 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1672 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1674 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact1632 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1675 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact968 fact832 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1676 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1634 fact1675 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1677 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact1636 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1678 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact916 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1679 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1678 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1680 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1641 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1681 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact923 fact1680 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1682 : T0Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact201 fact1681 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1683 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact924 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1684 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1683 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1685 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1461 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1686 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1685 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1687 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1481 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1688 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1687 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1689 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact981 fact838 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1690 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact209 fact1689 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1691 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic73 _ _ _ fact1407 fact235 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1692 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1410 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1693 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic73 _ _ _ fact1692 fact224 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1694 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic73 _ _ _ fact1416 fact236 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1695 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic71 _ _ _ fact226 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1696 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic72 _ _ _ fact1429 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1697 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic72 _ _ _ fact1431 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1698 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic72 _ _ _ fact1435 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1699 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic72 _ _ _ fact1440 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1700 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic72 _ _ _ fact1442 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1701 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic72 _ _ _ fact1444 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1702 : ¬(WeaklyLocallyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic71 _ _ _ fact260 («conditional_rule.sum-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1703 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic73 _ _ _ fact1406 fact1148 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1704 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic72 _ _ _ fact917 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1705 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic51 _ _ _ fact1200 fact1197 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1706 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic73 _ _ _ fact933 fact1705 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1707 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic72 _ _ _ fact915 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1708 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic53 _ _ _ fact1200 fact1202 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1709 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic73 _ _ _ fact947 fact1708 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1710 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic55 _ _ _ fact1200 fact1203 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1711 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic71 _ _ _ fact1710 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1712 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic53 _ _ _ fact1200 fact1210 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1713 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic73 _ _ _ fact968 fact1712 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1714 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic72 _ _ _ fact916 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1715 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic57 _ _ fact1200 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1716 : ¬(T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic71 _ _ _ fact1715 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1717 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic4 _ _ fact1715 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1718 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic71 _ _ _ fact1717 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1719 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic53 _ _ _ fact1200 fact1221 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1720 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic73 _ _ _ fact981 fact1719 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1721 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
theorem fact1722 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
theorem fact1723 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic20 _ _ _ fact1721 fact1722 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1724 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic12 _ _ fact1723 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1725 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic3 _ _ fact1722 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1726 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic12 _ _ fact1725 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1727 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1728 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic1 _ _ fact1727 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))))
theorem fact1729 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
theorem fact1730 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact1729 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1731 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic10 _ _ fact1730 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1732 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
theorem fact1733 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic9 _ _ fact1732 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1734 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
theorem fact1735 : RegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic5 _ _ _ fact1721 fact1734 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1736 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic28 _ _ _ fact1735 fact1722 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1737 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic9 _ _ fact1736 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1738 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
theorem fact1739 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic11 _ _ _ fact1734 fact1732 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1740 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic20 _ _ _ fact1738 fact1739 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1741 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic12 _ _ fact1740 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1742 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact1740 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1743 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic12 _ _ fact1742 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1744 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic12 _ _ fact1722 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1745 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic9 _ _ fact1739 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1746 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact1732 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1747 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic12 _ _ fact1746 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1748 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
theorem fact1749 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic10 _ _ fact1748 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1750 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic10 _ _ fact1729 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1751 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact1736 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1752 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic9 _ _ fact1751 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1753 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
theorem fact1754 : T0Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ fact1753 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1755 : T0Space (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic67 _ _ fact1754 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1756 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic70 _ _ fact1723 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1757 : CompletelyRegularSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1758 : RegularSpace TopologyByExample.LongLexicographicProduct :=
  propLogic2 _ _ fact1757 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1759 : ¬(NormalSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_normalSpace
theorem fact1760 : ¬(ParacompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic25 _ _ _ fact1758 fact1759 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1761 : ¬(CompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic3 _ _ fact1760 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1762 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic12 _ _ fact1761 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1763 : ¬(CompletelyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic3 _ _ fact1759 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1764 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic12 _ _ fact1763 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1765 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic67 _ _ fact1757 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1766 : SeqCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instSeqCompactSpace
theorem fact1767 : CountablyCompactSpace TopologyByExample.LongLexicographicProduct :=
  propLogic1 _ _ fact1766 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1768 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic10 _ _ fact1767 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1769 : ¬(FirstCountableTopology TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_firstCountableTopology
theorem fact1770 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic9 _ _ fact1769 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1771 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic27 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1772 : ¬(LindelofSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic28 _ _ _ fact1758 fact1759 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1773 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic9 _ _ fact1772 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1774 : LocallyConnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1775 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic2 _ _ fact1774 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1776 : PreconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1777 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1778 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_biconnectedSpace
theorem fact1779 : ¬(Subsingleton TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact1778 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1780 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic28 _ _ _ fact1777 fact1779 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1781 : ¬(LocallyPathConnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic34 _ _ _ fact1776 fact1780 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1782 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic12 _ _ fact1781 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1783 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic12 _ _ fact1759 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1784 : WeaklyLocallyCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instWeaklyLocallyCompactSpace
theorem fact1785 : ¬(PerfectlyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic11 _ _ _ fact1784 fact1769 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1786 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic9 _ _ fact1785 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1787 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic2 _ _ fact1758 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1788 : ¬(SecondCountableTopology TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact1769 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1789 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic12 _ _ fact1788 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1790 : ¬(∀ S : Set (Set TopologyByExample.LongLexicographicProduct), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLexicographicProduct.not_countableChainCondition
theorem fact1791 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact1790 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1792 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic9 _ _ fact1791 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1793 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic10 _ _ fact1766 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1794 : ¬(SigmaCompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact1772 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1795 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic9 _ _ fact1794 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1796 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic70 _ _ fact1761 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.LongLexicographicProduct)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1797 : Nonempty TopologyByExample.LongLexicographicProduct := by
  have h3257 : Nonempty TopologyByExample.LongLexicographicProduct := inferInstance
  exact h3257
theorem fact1798 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  have _h3258 : Nonempty TopologyByExample.LongLexicographicProduct := condition1797
  propLogic29 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1799 : ¬(CompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact146 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1800 : ¬(CompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1799 («conditional_rule.uniform-cone-compact-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1801 : ¬(CompletelyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact150 («conditional_rule.sum-completely-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1802 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1801 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1803 : TopologyByExample.EmbedsInWGroup TopologyByExample.LongRay := TopologyByExample.PointGames.longRay.2
theorem fact1804 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1803 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact1805 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ _ fact161 fact162 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1806 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1805 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1807 : CompletelyRegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1804 fact1806 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1808 : CompletelyRegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact332 fact1807 («conditional_rule.sum-completely-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1809 : CompletelyRegularSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic67 _ _ fact1808 («conditional_rule.uniform-cone-completely-regular» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1810 : CountablyCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact336 fact159 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1811 : CountablyCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic10 _ _ fact1810 («conditional_rule.uniform-cone-countably-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1812 : ¬(FirstCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact338 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1813 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1812 («conditional_rule.uniform-cone-first-countable» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1814 : ¬(LindelofSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact178 («conditional_rule.sum-lindelof» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1815 : ¬(LindelofSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1814 («conditional_rule.uniform-cone-lindelof» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1816 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1817 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact1816 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1818 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1817 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1819 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1818 fact1626 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1820 : LocallyConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact343 fact1819 («conditional_rule.sum-locally-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1821 : LocallyConnectedSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic2 _ _ fact1820 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1822 : ¬(LocallyPathConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact345 («conditional_rule.sum-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1823 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1822 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1824 : ¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact348 («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1825 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1824 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1826 : ¬(NormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact149 («conditional_rule.sum-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1827 : ¬(NormalSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1826 («conditional_rule.uniform-cone-normal-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1828 : ¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact347 («conditional_rule.sum-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1829 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1828 («conditional_rule.uniform-cone-perfectly-normal» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1830 : RegularSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact1804 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact1831 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ _ fact162 fact209 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1832 : RegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1830 fact1831 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1833 : RegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact350 fact1832 («conditional_rule.sum-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1834 : RegularSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic2 _ _ fact1833 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1835 : ¬(SecondCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact351 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1836 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1835 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1837 : ¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact352 («conditional_rule.sum-separable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1838 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1837 («conditional_rule.uniform-cone-separable» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1839 : ¬(SeqCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact195 («conditional_rule.sum-sequentially-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1840 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1839 («conditional_rule.uniform-cone-sequentially-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1841 : ¬(SigmaCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact198 («conditional_rule.sum-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1842 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1841 («conditional_rule.uniform-cone-sigma-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1843 : T0Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact355 fact202 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1844 : T0Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic67 _ _ fact1843 («conditional_rule.uniform-cone-t0» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1845 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact171 fact163 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1846 : T1Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact356 fact1845 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1847 : T1Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic67 _ _ fact1846 («conditional_rule.uniform-cone-t1» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1848 : T2Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact170 fact162 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1849 : T2Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact357 fact1848 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1850 : T2Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic2 _ _ fact1849 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1851 : T25Space TopologyByExample.LongRay :=
  propLogic7 _ _ _ fact200 fact1830 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1852 : T25Space TopologyByExample.ContinuumCube :=
  propLogic7 _ _ _ fact201 fact1831 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact1853 : T25Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1851 fact1852 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1854 : T25Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact364 fact1853 («conditional_rule.sum-urysohn» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1855 : T25Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic67 _ _ fact1854 («conditional_rule.uniform-cone-urysohn» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1856 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic70 _ _ fact1799 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1857 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact917 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1858 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1857 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1859 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1647 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1860 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1859 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1861 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact927 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1862 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic70 _ _ fact1861 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1863 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1617 fact933 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1864 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic10 _ _ fact1863 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1865 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact166 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1866 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1865 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1867 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact915 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1868 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1867 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1869 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1626 fact947 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1870 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic2 _ _ fact1869 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1871 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1625 fact946 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1872 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic14 _ _ fact1871 («conditional_rule.uniform-cone-locally-path-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1873 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1666 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1874 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1873 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1875 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1668 fact957 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1876 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1653 fact1654 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1877 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact1875 fact1876 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1878 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1665 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1879 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1878 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1880 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact926 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1881 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1880 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1882 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1632 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1883 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1882 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1884 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1634 fact968 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1885 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic10 _ _ fact1884 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1886 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1636 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1887 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1886 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1888 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact916 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1889 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1888 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1890 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact201 fact923 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1891 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic67 _ _ fact1890 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1892 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact924 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1893 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic70 _ _ fact1892 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1894 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1461 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1895 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1894 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1896 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1481 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1897 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic70 _ _ fact1896 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1898 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic70 _ _ fact1857 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1899 : ZeroDimensionalSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instZeroDimensionalSpace
theorem fact1900 : T0Space TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instT0Space
theorem fact1901 : TotallySeparatedSpace TopologyByExample.VaughanSpace :=
  propLogic19 _ _ _ fact1899 fact1900 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.VaughanSpace)))
theorem fact1902 : T2Space TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1901 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1903 : ¬(NormalSpace TopologyByExample.VaughanSpace) := TopologyByExample.VaughanSpace.not_normalSpace
theorem fact1904 : ¬(CompactSpace TopologyByExample.VaughanSpace) :=
  propLogic20 _ _ _ fact1902 fact1903 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1905 : ¬(CompletelyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1903 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1906 : CompletelyRegularSpace TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1899 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1907 : TotallyDisconnectedSpace TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1901 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1908 : ¬(TopologyByExample.FullyT4Space TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1903 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1909 : ¬(DiscreteTopology TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1908 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.VaughanSpace)))
theorem fact1910 : ¬(PreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic20 _ _ _ fact1907 fact1909 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.VaughanSpace)))
theorem fact1911 : ¬(∀ S : Set (Set TopologyByExample.VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.VaughanSpace.not_countableChainCondition
theorem fact1912 : ∀ s : Set TopologyByExample.VaughanSpace, s.Countable → IsCompact (closure s) := fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs
theorem fact1913 : CountablyCompactSpace TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1912 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.VaughanSpace)) (h1 := h1))
theorem fact1914 : FirstCountableTopology TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instFirstCountableTopology
theorem fact1915 : FrechetUrysohnSpace TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1914 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1916 : RegularSpace TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1906 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1917 : ¬(LindelofSpace TopologyByExample.VaughanSpace) :=
  propLogic28 _ _ _ fact1916 fact1903 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1918 : ¬(PerfectlyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1905 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1919 : ¬(LocallyConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic20 _ _ _ fact1899 fact1918 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1920 : ¬(LocallyPathConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1919 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1921 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1910 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1922 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1911 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.VaughanSpace)))
theorem fact1923 : ¬(SecondCountableTopology TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1922 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1924 : SequentialSpace TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1915 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VaughanSpace)))
theorem fact1925 : SeqCompactSpace TopologyByExample.VaughanSpace :=
  propLogic7 _ _ _ fact1924 fact1913 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1926 : ¬(SigmaCompactSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1917 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1927 : T1Space TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1902 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1928 : T25Space TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1901 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1929 : WeaklyLocallyCompactSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instWeaklyLocallyCompactSpace
theorem fact1930 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic76 _ _ _ _ _ fact117 fact173 fact98 («conditional_rule.wedge-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1931 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic78 _ _ _ _ _ fact117 fact173 fact1647 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1932 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact1933 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic30 _ _ _ fact134 fact1932 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1934 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact1933 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1935 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1934 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1936 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic76 _ _ _ _ _ fact117 fact173 fact1935 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1937 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasDispersionPoint
theorem fact1938 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact1937 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1939 : PreconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact1938 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1940 : TopologyByExample.FixedPointProperty TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.fixedPointProperty
theorem fact1941 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1940 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1942 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic77 _ _ _ _ _ fact117 fact173 fact1939 fact1941 («conditional_rule.wedge-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1943 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic76 _ _ _ _ _ fact117 fact173 fact112 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1944 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic78 _ _ _ _ _ fact117 fact173 fact166 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1945 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic79 _ _ _ _ _ fact117 fact173 fact119 fact1622 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1946 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic80 _ _ _ _ _ fact117 fact173 fact101 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1947 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic80 _ _ _ _ _ fact117 fact173 fact102 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1948 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact1949 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact1948 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1950 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic79 _ _ _ _ _ fact117 fact173 fact1949 fact1668 («conditional_rule.wedge-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1951 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic80 _ _ _ _ _ fact117 fact173 fact126 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1952 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1933 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1953 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic80 _ _ _ _ _ fact117 fact173 fact1952 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1954 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic80 _ _ _ _ _ fact117 fact173 fact1934 («conditional_rule.wedge-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1955 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic81 _ _ _ _ _ fact117 fact173 fact1632 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1956 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1957 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic79 _ _ _ _ _ fact117 fact173 fact1956 fact1634 («conditional_rule.wedge-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1958 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic80 _ _ _ _ _ fact117 fact173 fact131 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1959 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic80 _ _ _ _ _ fact117 fact173 fact97 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1960 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic80 _ _ _ _ _ fact117 fact173 fact140 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1961 : TopologyByExample.HasClosedPoint (CofiniteTopology ℕ) :=
  have _h3560 : Nonempty (CofiniteTopology ℕ) := condition808
  propLogic1 _ _ fact1640 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact1962 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact391 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1963 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic10 _ _ fact371 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1964 : CompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic130 _ _ _ _ _ fact1961 fact1962 fact1613 fact1963 («conditional_rule.wedge-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1965 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic131 _ _ _ _ _ fact1961 fact1962 fact805 («conditional_rule.wedge-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1966 : ¬(RegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h3572 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition390
  propLogic29 _ («conditional_rule.closed-extension-not-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1967 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic3 _ _ fact1966 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1968 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic132 _ _ _ _ _ fact1961 fact1962 fact1967 («conditional_rule.wedge-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1969 : CountablyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic10 _ _ fact386 («conditional_rule.closed-extension-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1970 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic130 _ _ _ _ _ fact1961 fact1962 fact1616 fact1969 («conditional_rule.wedge-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1971 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic10 _ _ fact389 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1972 : FirstCountableTopology (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic130 _ _ _ _ _ fact1961 fact1962 fact814 fact1971 («conditional_rule.wedge-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1973 : LindelofSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic10 _ _ fact393 («conditional_rule.closed-extension-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1974 : LindelofSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic133 _ _ _ _ _ fact1961 fact1962 fact1620 fact1973 («conditional_rule.wedge-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1975 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic27 _ («conditional_rule.closed-extension-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1976 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1975 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1977 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic133 _ _ _ _ _ fact1961 fact1962 fact817 fact1976 («conditional_rule.wedge-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1978 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic134 _ _ _ _ _ fact1961 fact1962 fact821 («conditional_rule.wedge-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1979 : ¬(T2Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h3599 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition390
  propLogic29 _ («conditional_rule.closed-extension-not-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1980 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic3 _ _ fact1979 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1981 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic135 _ _ _ _ _ fact1961 fact1962 fact1980 («conditional_rule.wedge-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1982 : ¬(NormalSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic134 _ _ _ _ _ fact1961 fact1962 fact804 («conditional_rule.wedge-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1983 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h3607 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition390
  propLogic29 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1984 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic135 _ _ _ _ _ fact1961 fact1962 fact1983 («conditional_rule.wedge-perfectly-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1985 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic135 _ _ _ _ _ fact1961 fact1962 fact1966 («conditional_rule.wedge-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1986 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic9 _ _ fact377 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1987 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic135 _ _ _ _ _ fact1961 fact1962 fact1986 («conditional_rule.wedge-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1988 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic27 _ («conditional_rule.closed-extension-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1989 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic133 _ _ _ _ _ fact1961 fact1962 fact831 fact1988 («conditional_rule.wedge-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1990 : SeqCompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact1991 : SeqCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic10 _ _ fact403 («conditional_rule.closed-extension-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1992 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic133 _ _ _ _ _ fact1961 fact1962 fact1990 fact1991 («conditional_rule.wedge-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1993 : SigmaCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic10 _ _ fact392 («conditional_rule.closed-extension-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1994 : SigmaCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic133 _ _ _ _ _ fact1961 fact1962 fact1638 fact1993 («conditional_rule.wedge-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1995 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic10 _ _ fact384 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1996 : T0Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic133 _ _ _ _ _ fact1961 fact1962 fact1641 fact1995 («conditional_rule.wedge-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1997 : ¬(T1Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h3635 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition390
  propLogic29 _ («conditional_rule.closed-extension-not-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1998 : ¬(T1Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic135 _ _ _ _ _ fact1961 fact1962 fact1997 («conditional_rule.wedge-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1999 : ¬(T2Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic135 _ _ _ _ _ fact1961 fact1962 fact1979 («conditional_rule.wedge-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact2000 : ¬(T25Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic4 _ _ fact1979 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact2001 : ¬(T25Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic135 _ _ _ _ _ fact1961 fact1962 fact2000 («conditional_rule.wedge-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact2002 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic10 _ _ fact407 («conditional_rule.closed-extension-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact2003 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic133 _ _ _ _ _ fact1961 fact1962 fact1643 fact2002 («conditional_rule.wedge-weakly-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared02
