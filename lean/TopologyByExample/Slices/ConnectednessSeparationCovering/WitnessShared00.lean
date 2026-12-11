/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.ConnectednessSeparationCovering.WitnessCore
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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RoyLattice
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.IndiscreteFactorArcs
public import TopologyByExample.Theorems.InterlockingMetacompact
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MysiorMetacompact
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialCountablyMetacompact
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SineCurveArcs
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.SpecializingArcEndpoints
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
public import TopologyByExample.Theorems.UniformCone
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
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared00
open TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Core
theorem fact0 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact1 : ¬(Subsingleton Bool) :=
  have h7 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h7
  (by
    let X := Bool
    let h_nontrivial := h7
    exact (not_subsingleton X))
theorem fact2 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact4 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic2 _ _ fact3 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact5 : ¬(TopologyByExample.ArcConnectedSpace (ℕ → Bool)) :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℕ → Bool)))
theorem fact6 : Finite Bool :=
  have h15 : Finite Bool := inferInstance
  let : Finite Bool := h15
  (by
    let X := Bool
    let h_finite := h15
    exact (inferInstance))
theorem fact7 : CompactSpace Bool :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact8 : CompactSpace (ℕ → Bool) :=
  propLogic5 _ _ fact7 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact9 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact10 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h19 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h18 : CompletelyNormalSpace (ℕ → Bool) := propLogic4 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact9 h19
    exact h18
theorem fact11 : ZeroDimensionalSpace Bool :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact12 : CompletelyRegularSpace Bool :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact13 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic5 _ _ fact12 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact14 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic2 _ _ fact2 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact15 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic7 _ _ fact7 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact16 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact17 : T2Space Bool :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact18 : T2Space (ℕ → Bool) :=
  propLogic5 _ _ fact17 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact19 : TopologyByExample.MetacompactSpace (ℕ → Bool) :=
  propLogic8 _ _ _ fact15 fact18 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℕ → Bool)))
theorem fact20 : TopologyByExample.CountablyMetacompactSpace (ℕ → Bool) :=
  propLogic4 _ _ fact19 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℕ → Bool)))
theorem fact21 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic9 _ _ fact1 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact22 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact23 : SecondCountableTopology Bool :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact24 : FirstCountableTopology Bool :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact25 : FirstCountableTopology (ℕ → Bool) :=
  propLogic5 _ _ fact24 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact26 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact27 : TotallySeparatedSpace Bool :=
  propLogic10 _ _ _ fact26 fact2 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact28 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
theorem fact29 : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic5 _ _ fact28 («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
theorem fact30 : TopologyByExample.ScatteredSpace Bool :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact31 : T0Space Bool :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition32 : Nonempty Bool := by
  have h63 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h63
  have h62 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h63
    exact (inferInstance))
  exact h62
theorem fact33 : TopologyByExample.HasClosedPoint Bool :=
  have _h64 : Nonempty Bool := condition32
  propLogic11 _ _ _ fact7 fact31 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact34 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic12 _ _ fact33 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact35 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic13 _ _ _ fact3 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact36 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact37 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ _ fact2 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact38 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic5 _ _ fact16 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact39 : NormalSpace (ℕ → Bool) :=
  propLogic6 _ _ fact10 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact40 : ParacompactSpace (ℕ → Bool) :=
  propLogic6 _ _ fact38 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact41 : RegularSpace Bool :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact42 : RegularSpace (ℕ → Bool) :=
  propLogic5 _ _ fact41 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact43 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic9 _ _ fact1 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact44 : SecondCountableTopology (ℕ → Bool) :=
  propLogic5 _ _ fact23 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact45 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem fact46 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogic2 _ _ fact45 («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
theorem fact47 : T0Space (ℕ → Bool) :=
  propLogic5 _ _ fact31 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact48 : T1Space Bool :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact49 : T1Space (ℕ → Bool) :=
  propLogic5 _ _ fact48 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact50 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact51 : TotallyDisconnectedSpace Bool :=
  propLogic15 _ _ _ _ fact7 fact22 fact50 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact52 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic5 _ _ fact51 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact53 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic6 _ _ fact51 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact54 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic5 _ _ fact53 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact55 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic5 _ _ fact27 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact56 : T25Space Bool :=
  propLogic6 _ _ fact27 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact57 : T25Space (ℕ → Bool) :=
  propLogic5 _ _ fact56 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact58 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic5 _ _ fact11 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition59 : Nonempty TopologyByExample.LongLine := by
  have h116 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h116
theorem fact60 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h117 : Nonempty TopologyByExample.LongLine := condition59
  propLogic16 _ («conditional_rule.closed-extension-not-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact61 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact62 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic17 _ _ fact61 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongLine)))
theorem fact63 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h124 : Nonempty TopologyByExample.LongLine := condition59
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongLine)))
theorem fact64 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact65 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact64 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact66 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact67 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h132 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h131 : T2Space TopologyByExample.LongLine := propLogic6 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact66 h132
    exact h131
theorem fact68 : T1Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact67 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition69 : Nontrivial TopologyByExample.LongLine := by
  have h134 : Nontrivial TopologyByExample.LongLine := inferInstance
  exact h134
theorem fact70 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h135 : Nontrivial TopologyByExample.LongLine := condition69
  propLogic18 _ _ fact68 («conditional_rule.closed-extension-not-normal» (X := (TopologyByExample.LongLine)))
theorem fact71 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact72 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h140 : Nonempty TopologyByExample.LongLine := condition59
  propLogic16 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.LongLine)))
theorem fact73 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact74 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic19 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact75 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact76 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact77 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact78 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic20 _ _ fact77 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact79 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact80 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact81 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h157 : Nonempty TopologyByExample.LongLine := condition59
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongLine)))
theorem fact82 : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact81 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact83 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact84 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact85 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h166 : Nonempty TopologyByExample.LongLine := condition59
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact86 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic4 _ _ fact85 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact87 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic19 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.LongLine)))
theorem fact88 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h172 : Nonempty TopologyByExample.LongLine := condition59
  propLogic16 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact89 : ¬(ParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic21 _ _ _ fact78 fact62 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact90 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h177 : Nonempty TopologyByExample.LongLine := condition59
  propLogic16 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact91 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact92 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact93 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact94 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact95 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLine) :=
  propLogic22 _ _ _ fact91 fact94 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact96 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic17 _ _ fact95 («conditional_rule.closed-extension-scattered» (X := (TopologyByExample.LongLine)))
theorem fact97 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact98 : T0Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact99 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic20 _ _ fact98 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongLine)))
theorem fact100 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h194 : Nonempty TopologyByExample.LongLine := condition59
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongLine)))
theorem fact101 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h197 : Nonempty TopologyByExample.LongLine := condition59
  propLogic16 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact102 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact100 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact103 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h202 : Nonempty TopologyByExample.LongLine := condition59
  propLogic16 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition104 : Nonempty ℝ := by
  have h205 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h205
theorem fact105 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h206 : Nonempty ℝ := condition104
  propLogic16 _ («conditional_rule.closed-extension-not-arc-connected» (X := (ℝ)))
theorem fact106 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact107 : ¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic17 _ _ fact106 («conditional_rule.closed-extension-compact» (X := (ℝ)))
theorem fact108 : ¬(T2Space (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h213 : Nonempty ℝ := condition104
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
theorem fact109 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic3 _ _ fact108 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact110 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic3 _ _ fact109 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact111 : PreirreducibleSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic19 _ («conditional_rule.closed-extension-hyperconnected» (X := (ℝ)))
theorem fact112 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact113 : T2Space ℝ :=
  propLogic6 _ _ fact112 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact114 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact115 : ¬(Subsingleton ℝ) :=
  have _h226 : Nonempty ℝ := condition104
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact116 : ¬(PreirreducibleSpace ℝ) :=
  propLogic23 _ _ _ fact113 fact115 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (ℝ)))
theorem fact117 : ¬(TopologyByExample.HereditarilyConnectedSpace ℝ) :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (ℝ)))
theorem fact118 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic17 _ _ fact117 («conditional_rule.closed-extension-hereditarily-connected» (X := (ℝ)))
theorem fact119 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic24 _ _ _ fact111 fact118 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact120 : ¬(RegularSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h234 : Nonempty ℝ := condition104
  propLogic16 _ («conditional_rule.closed-extension-not-regular» (X := (ℝ)))
theorem fact121 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic3 _ _ fact120 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact122 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic19 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
theorem fact123 : PreconnectedSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic4 _ _ fact122 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact124 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact125 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic25 _ _ _ fact124 fact106 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact126 : ¬(CountablyCompactSpace ℝ) :=
  propLogic3 _ _ fact125 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact127 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic17 _ _ fact126 («conditional_rule.closed-extension-countably-compact» (X := (ℝ)))
theorem fact128 : TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic19 _ («conditional_rule.closed-extension-isolated-point» (X := (ℝ)))
theorem fact129 : ¬ IsMeagre (Set.univ : Set (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic6 _ _ fact128 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact130 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic26 _ _ _ _ fact129 fact111 fact127 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.ClosedExtension (ℝ))) (h1 := h1))
theorem fact131 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic27 _ _ _ fact111 fact127 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact132 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h257 : Nonempty ℝ := condition104
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
theorem fact133 : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact134 : ¬(T25Space (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic1 _ _ fact108 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact135 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact136 : T1Space ℝ :=
  propLogic4 _ _ fact113 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact137 : TopologyByExample.HasClosedPoint ℝ :=
  have _h268 : Nonempty ℝ := condition104
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact138 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic4 _ _ fact137 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (ℝ)))
theorem fact139 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h272 : Nonempty ℝ := condition104
  propLogic16 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (ℝ)))
theorem fact140 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic6 _ _ fact111 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact141 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (ℝ)))
theorem fact142 : ¬(TopologyByExample.UltraconnectedSpace ℝ) :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (ℝ)))
theorem fact143 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic17 _ _ fact142 («conditional_rule.closed-extension-ultraconnected» (X := (ℝ)))
theorem fact144 : ¬(NormalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic28 _ _ _ fact140 fact143 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact145 : ¬(ParacompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact146 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h287 : Nonempty ℝ := condition104
  propLogic16 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (ℝ)))
theorem fact147 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact148 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic29 _ _ _ fact147 fact115 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact149 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic17 _ _ fact148 («conditional_rule.closed-extension-scattered» (X := (ℝ)))
theorem fact150 : T0Space ℝ :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact151 : T0Space (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic20 _ _ fact150 («conditional_rule.closed-extension-t0» (X := (ℝ)))
theorem fact152 : ¬(T1Space (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h298 : Nonempty ℝ := condition104
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
theorem fact153 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h301 : Nonempty ℝ := condition104
  propLogic16 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (ℝ)))
theorem fact154 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact155 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h306 : Nonempty ℝ := condition104
  propLogic16 _ («conditional_rule.closed-extension-not-totally-separated» (X := (ℝ)))
theorem fact156 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact157 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact158 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic19 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem fact159 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact160 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic30 _ _ fact159 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact161 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic3 _ _ fact160 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact162 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact163 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact164 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h320 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h319 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic4 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact163 h320
    exact h319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact165 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h322 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h321 : T2Space TopologyByExample.LongRay := propLogic6 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact163 h322
    exact h321
theorem fact166 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact167 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic31 _ _ _ _ fact164 fact165 fact166 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact168 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic32 _ _ _ _ fact165 fact166 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact169 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact170 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact171 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact170 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact172 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic33 _ _ _ fact169 fact171 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact173 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic6 _ _ fact158 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact174 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact175 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact174 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact176 : ¬(DiscreteTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic34 _ _ fact169 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.LongRay)))
theorem fact177 : T1Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact165 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact178 : T0Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact179 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic20 _ _ fact178 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact180 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic11 _ _ _ fact168 fact179 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition181 : Nonempty TopologyByExample.LongRay := by
  have h348 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h348
theorem fact182 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h349 : Nonempty TopologyByExample.LongRay := condition181
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact183 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  propLogic35 _ _ fact182 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact184 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic20 _ _ fact177 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact185 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact186 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact185 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact187 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact159 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact188 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact187 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact189 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic21 _ _ _ fact186 fact188 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact190 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic30 _ _ fact189 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact191 : ¬(TopologyByExample.HasDispersionPoint (OnePoint TopologyByExample.LongRay)) :=
  propLogic0 _ _ _ fact184 fact190 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact192 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
theorem fact193 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic36 _ _ _ fact165 fact166 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact194 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic37 _ _ _ _ fact172 fact193 fact157 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact195 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h371 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h370 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic38 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact192 fact172 h371
    exact h370
theorem fact196 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic29 _ _ _ fact172 fact156 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact197 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic32 _ _ _ _ fact165 fact166 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact198 : ParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic6 _ _ fact158 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact199 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic32 _ _ _ _ fact165 fact166 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact200 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic22 _ _ _ fact185 fact188 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact201 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic17 _ _ fact200 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay)))
theorem fact202 : ¬(TopologyByExample.UltraconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact203 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic29 _ _ _ fact197 fact202 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact204 : ¬(Subsingleton (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact205 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic39 _ _ _ fact171 fact188 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact206 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic30 _ _ fact205 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact207 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact208 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic30 _ _ fact207 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
theorem fact209 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic40 _ _ _ fact165 fact166 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact210 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact159 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact211 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic39 _ _ _ fact171 fact210 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact212 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic30 _ _ fact211 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact213 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact214 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact215 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact216 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact215 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact217 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact216 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact218 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact217 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact219 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact220 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic11 _ _ _ fact214 fact219 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact221 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact222 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact213 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact223 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact224 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact225 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact224 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact226 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact225 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact227 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact228 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic29 _ _ _ fact214 fact227 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact229 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact228 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact230 : T1Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact231 : T0Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact230 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact232 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ContinuumCube :=
  propLogic11 _ _ _ fact221 fact231 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition233 : Nonempty TopologyByExample.ContinuumCube := by
  have h437 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h437
theorem fact234 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h438 : Nonempty TopologyByExample.ContinuumCube := condition233
  propLogic4 _ _ fact230 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact235 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact236 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact237 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact236 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact238 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic11 _ _ _ fact214 fact219 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact239 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic39 _ _ _ fact214 fact227 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact240 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic29 _ _ _ fact238 fact239 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact241 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ContinuumCube) :=
  propLogic28 _ _ _ fact237 fact240 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact242 : ParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact243 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact244 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic8 _ _ _ fact219 fact243 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact245 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic39 _ _ _ fact223 fact229 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact246 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact236 fact229 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact247 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact245 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact248 : T25Space TopologyByExample.ContinuumCube :=
  propLogic38 _ _ _ fact231 fact244 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact249 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic39 _ _ _ fact237 fact216 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact250 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact251 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h472 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h471 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic6 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact0 h472
    exact h471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact252 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h473 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h470 : CompletelyNormalSpace Bool := propLogic4 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact251 h473
    exact h470
theorem fact253 : TopologyByExample.FullyT4Space Bool :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact254 : TopologyByExample.CountablyParacompactSpace Bool :=
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (Bool)))
theorem fact255 : TopologyByExample.CountablyMetacompactSpace Bool :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Bool)))
theorem fact256 : ExtremallyDisconnected Bool :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Bool)))
theorem fact257 : ¬(PreirreducibleSpace Bool) :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Bool)))
theorem fact258 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact259 : LocallyConnectedSpace Bool :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact260 : LocallyPathConnectedSpace Bool :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact261 : NormalSpace Bool :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact262 : ParacompactSpace Bool :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (Bool)))
theorem fact263 : ¬(TopologyByExample.UltraconnectedSpace Bool) :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Bool)))
theorem fact264 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h498 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h498
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h498
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact265 : ¬(AlexandrovDiscrete (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact264 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact266 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h501 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h501
  have h502 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h501
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h502
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h501
    let h_infinite := h502
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact267 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact268 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact264 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact269 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact268 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact270 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact266 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact271 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact272 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact271 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact273 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact267 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact274 : TopologyByExample.CountablyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact273 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact275 : TopologyByExample.CountablyMetacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact274 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact276 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic41 _ _ fact266 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact277 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h522 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h522
  have h523 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h522
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h523
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h522
    let h_infinite := h523
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact278 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact279 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact278 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact280 : T0Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact279 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact281 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact272 fact280 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact282 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact266 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact283 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic27 _ _ _ fact282 fact276 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact284 : ¬(LocallyConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic27 _ _ _ fact271 fact265 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact285 : ¬(LocallyPathConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact284 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact286 : NormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact267 fact278 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact287 : ParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact267 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact288 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic39 _ _ _ fact273 fact264 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact289 : RegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact272 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact290 : ¬(Subsingleton (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact277 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact291 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic42 _ _ _ fact282 fact279 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact292 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact291 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact293 : TotallySeparatedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic43 _ _ _ fact271 fact280 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact294 : T25Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic38 _ _ _ fact280 fact289 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact295 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact296 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition297 : Nonempty TopologyByExample.IntegerBroom := by
  have h559 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h559
theorem fact298 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h560 : Nonempty TopologyByExample.IntegerBroom := condition297
  propLogic11 _ _ _ fact295 fact296 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact299 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic18 _ _ fact298 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact300 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic44 _ _ _ fact298 fact295 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact301 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact302 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic45 _ _ _ fact298 fact301 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact303 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact304 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic3 _ _ fact303 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact305 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic3 _ _ fact304 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact306 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic45 _ _ _ fact298 fact305 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact307 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact308 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact307 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact309 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact308 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact310 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic44 _ _ _ fact298 fact309 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact311 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact312 : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic6 _ _ fact311 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact313 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact312 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact314 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic44 _ _ _ fact298 fact313 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact315 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact316 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic46 _ _ _ fact298 fact315 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact317 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic47 _ _ _ fact298 fact304 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact318 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic27 _ _ _ fact316 fact317 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact319 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact318 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact320 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic3 _ _ fact319 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact321 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic19 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact322 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact299 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact323 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact324 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic47 _ _ _ fact298 fact323 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact325 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact307 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact326 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic46 _ _ _ fact298 fact325 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact327 : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact328 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic46 _ _ _ fact298 fact327 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact329 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic48 _ _ fact298 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.IntegerBroom)))
theorem fact330 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact331 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic45 _ _ _ fact85 fact61 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.LongLine)))
theorem fact332 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic47 _ _ _ fact85 fact92 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact333 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact332 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact334 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact333 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact335 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h627 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h626 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic4 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact66 h627
    exact h626
theorem fact336 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic44 _ _ _ fact85 fact335 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.LongLine)))
theorem fact337 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact338 : RegularSpace TopologyByExample.LongLine :=
  propLogic8 _ _ _ fact67 fact337 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact339 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic8 _ _ _ fact338 fact337 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact340 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic44 _ _ _ fact85 fact339 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact341 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact342 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact341 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact343 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic44 _ _ _ fact85 fact342 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.LongLine)))
theorem fact344 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact345 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact344 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact346 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic44 _ _ _ fact85 fact345 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact347 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic48 _ _ fact85 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.LongLine)))
theorem fact348 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact347 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact349 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic6 _ _ fact91 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact350 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic46 _ _ _ fact85 fact349 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact351 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic48 _ _ fact85 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact352 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic21 _ _ _ fact350 fact351 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact353 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact352 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact354 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact353 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact355 : NormalSpace TopologyByExample.LongLine :=
  propLogic6 _ _ fact335 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact356 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic46 _ _ _ fact85 fact355 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.LongLine)))
theorem fact357 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic21 _ _ _ fact77 fact61 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact358 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic47 _ _ _ fact85 fact357 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact359 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic46 _ _ _ fact85 fact338 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.LongLine)))
theorem fact360 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic48 _ _ fact85 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.LongLine)))
theorem fact361 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact360 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact362 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic48 _ _ fact85 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.LongLine)))
theorem fact363 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact360 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact364 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic48 _ _ fact85 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact365 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact364 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact366 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact352 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact367 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact368 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact367 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact369 : T2Space TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact368 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact370 : T1Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact369 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition371 : Nonempty TopologyByExample.WarsawCircle := by
  have h693 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h693
theorem fact372 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h694 : Nonempty TopologyByExample.WarsawCircle := condition371
  propLogic4 _ _ fact370 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact373 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic18 _ _ fact372 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact374 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact375 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic44 _ _ _ fact372 fact374 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact376 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact368 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact377 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact376 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact378 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic44 _ _ _ fact372 fact377 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact379 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact368 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact380 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact381 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic8 _ _ _ fact379 fact380 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact382 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic44 _ _ _ fact372 fact381 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact383 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact384 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact383 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact385 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic44 _ _ _ fact372 fact384 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact386 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact387 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact386 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact388 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact387 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact389 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic44 _ _ _ fact372 fact388 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact390 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic48 _ _ fact372 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact391 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact390 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact392 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact391 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact393 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact392 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact394 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic3 _ _ fact393 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact395 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact373 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact396 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact397 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic47 _ _ _ fact372 fact396 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact398 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic11 _ _ _ fact374 fact369 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact399 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic46 _ _ _ fact372 fact398 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact400 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact401 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic46 _ _ _ fact372 fact400 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact402 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic46 _ _ _ fact372 fact379 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact403 : TopologyByExample.ArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_arc
theorem fact404 : Cardinal.mk (WithTopology (ℝ) ⊤) = Cardinal.continuum := TopologyByExample.IndiscreteCardinality.real_continuum
theorem fact405 : ¬(Cardinal.mk (WithTopology (ℝ) ⊤) < Cardinal.continuum) :=
  propLogic41 _ _ fact404 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (WithTopology (ℝ) ⊤)) (h1 := h1))
theorem fact406 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact407 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact408 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact407 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact409 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h759 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h759
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h759
    exact (not_subsingleton X))
theorem fact410 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic39 _ _ _ fact408 fact409 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact411 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic3 _ _ fact410 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact412 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic3 _ _ fact411 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (WithTopology (ℝ) ⊤)))
theorem fact413 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact414 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact413 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact415 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact416 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact415 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact417 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact407 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact418 : ¬(Countable (WithTopology (ℝ) ⊤)) := TopologyByExample.IndiscreteCardinality.real_not_countable
theorem fact419 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact413 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact420 : TopologyByExample.CountablyMetacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact419 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact421 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic28 _ _ _ fact407 fact409 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact422 : TopologyByExample.StronglyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact408 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact423 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ _ fact422 fact409 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact424 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact425 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact424 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact426 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact425 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact427 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact428 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact427 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact429 : ParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact406 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact430 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact403 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact431 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact416 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact432 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact433 : ¬(TopologyByExample.ScatteredSpace (WithTopology (ℝ) ⊤)) :=
  propLogic25 _ _ _ fact432 fact418 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact434 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic39 _ _ _ fact407 fact409 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact435 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact434 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact436 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic39 _ _ _ fact417 fact421 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact437 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic21 _ _ _ fact425 fact421 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact438 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact410 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact439 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact410 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact440 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact441 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_biconnected
theorem fact442 : ¬(CountablyCompactSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_countablyCompactSpace
theorem fact443 : ¬(CompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic3 _ _ fact442 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact444 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact445 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact446 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic3 _ _ fact445 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact447 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic24 _ _ _ fact444 fact446 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact448 : TopologyByExample.StronglyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic6 _ _ fact444 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact449 : ¬(IndiscreteTopology TopologyByExample.InterlockingInterval) :=
  propLogic3 _ _ fact445 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact450 : ¬(CompletelyRegularSpace TopologyByExample.InterlockingInterval) :=
  propLogic24 _ _ _ fact448 fact449 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact451 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic6 _ _ fact440 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact452 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact451 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact453 : TopologyByExample.MetacompactSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.metacompactSpace
theorem fact454 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact453 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact455 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic27 _ _ _ fact444 fact442 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact456 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact457 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic6 _ _ fact444 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact458 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic6 _ _ fact456 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact459 : ¬(NormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic49 _ _ _ fact454 fact455 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact460 : ¬(ParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact455 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact461 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact462 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InterlockingInterval) :=
  propLogic3 _ _ fact461 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact463 : ¬(Subsingleton TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact441 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact464 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact461 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact465 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact464 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact466 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact464 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact467 : ¬(ZeroDimensionalSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact450 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact468 : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.t25Space
theorem fact469 : T2Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic4 _ _ fact468 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact470 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
theorem fact471 : PreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic4 _ _ fact470 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact472 : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
theorem fact473 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic42 _ _ _ fact471 fact472 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact474 : TopologyByExample.ArcConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic50 _ _ _ fact469 fact473 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact475 : T1Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic4 _ _ fact469 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition476 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := by
  have h863 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
  exact h863
theorem fact477 : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittCorkscrew.Space :=
  have _h864 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := condition476
  propLogic4 _ _ fact475 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact478 : LocallyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic4 _ _ fact472 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact479 : T0Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic4 _ _ fact475 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact480 : ¬(AlexandrovDiscrete TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_alexandrovDiscrete
theorem fact481 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_biconnectedSpace
theorem fact482 : CompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.CompactParacompactProfiles.khalimskyOmegaOne_compactSpace
theorem fact483 : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
theorem fact484 : PreconnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
theorem fact485 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
theorem fact486 : ¬(LocallyPathConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic29 _ _ _ fact484 fact485 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact487 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic28 _ _ _ fact483 fact486 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact488 : ¬(NormalSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_normalSpace
theorem fact489 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic3 _ _ fact488 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact490 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.scatteredSpace
theorem fact491 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic51 _ _ _ _ fact482 fact484 fact490 (fun _ _ _ ↦ «conditional_rule.compact-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact492 : ¬(IndiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic3 _ _ fact485 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact493 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic24 _ _ _ fact491 fact492 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact494 : CountablyCompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.countablyCompactSpace
theorem fact495 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic6 _ _ fact494 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact496 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic4 _ _ fact495 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact497 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic22 _ _ _ fact483 fact480 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact498 : ¬(DiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic3 _ _ fact497 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact499 : ¬(Subsingleton TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact481 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact500 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic0 _ _ _ fact491 fact499 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact501 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic3 _ _ fact486 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact502 : ¬(T2Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic39 _ _ _ fact482 fact488 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact503 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic3 _ _ fact502 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact504 : ParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic6 _ _ fact482 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact505 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact489 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact506 : ¬(RegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic22 _ _ _ fact504 fact488 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact507 : T0Space TopologyByExample.KhalimskyOmegaOne :=
  propLogic6 _ _ fact490 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact508 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_totallyPathDisconnectedSpace
theorem fact509 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic3 _ _ fact508 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact510 : ¬(T1Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic29 _ _ _ fact490 fact509 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact511 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact502 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact512 : ¬(T25Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact502 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact513 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterKuratowskiFan := TopologyByExample.DispersionExamples.knasterKuratowski_hasDispersionPoint
theorem fact514 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact513 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact515 : ¬(LocallyConnectedSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_locallyConnectedSpace
theorem fact516 : ¬(DiscreteTopology TopologyByExample.KnasterKuratowskiFan) :=
  propLogic3 _ _ fact515 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact517 : ¬(Subsingleton TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact516 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact518 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic0 _ _ _ fact514 fact517 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact519 : ¬(SigmaCompactSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_sigmaCompactSpace
theorem fact520 : ¬(CompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic3 _ _ fact519 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact521 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_isCompletelyMetrizableSpace
theorem fact522 : TopologicalSpace.MetrizableSpace TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem fact523 : PerfectlyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact522 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact524 : CompletelyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact523 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact525 : ParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact522 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact526 : T2Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact522 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact527 : NormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic8 _ _ _ fact525 fact526 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact528 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.totallyPathDisconnectedSpace
theorem fact529 : T1Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact528 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact530 : R0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact529 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact531 : CompletelyRegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic8 _ _ _ fact527 fact530 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact532 : PreconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.preconnectedSpace
theorem fact533 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact523 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact534 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact533 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact535 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.KnasterKuratowskiFan) :=
  propLogic29 _ _ _ fact532 fact515 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact536 : TopologyByExample.SubmetrizableSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact522 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact537 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact536 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterKuratowskiFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition538 : Nonempty TopologyByExample.KnasterKuratowskiFan := by
  have h953 : Nonempty TopologyByExample.KnasterKuratowskiFan := inferInstance
  exact h953
theorem fact539 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterKuratowskiFan :=
  have _h954 : Nonempty TopologyByExample.KnasterKuratowskiFan := condition538
  propLogic4 _ _ fact529 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact540 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact515 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact541 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic3 _ _ fact540 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact542 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic21 _ _ _ fact513 fact520 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact543 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic52 _ _ _ _ fact513 fact540 fact542 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)) (h3 := h3))
theorem fact544 : RegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact522 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact545 : SecondCountableTopology TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem fact546 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic0 _ _ _ fact545 fact519 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact547 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic29 _ _ _ fact527 fact542 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact548 : T0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact529 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact549 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic39 _ _ _ fact532 fact516 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact550 : ¬(TotallySeparatedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact549 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact551 : T25Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact537 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact552 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic22 _ _ _ fact522 fact521 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact553 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic53 _ _ _ _ fact545 fact529 fact535 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact554 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact555 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h985 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h984 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic4 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact554 h985
    exact h984
theorem fact556 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic6 _ _ fact555 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact557 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h990 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h989 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic6 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact554 h990
    exact h989
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact558 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h991 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h988 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic6 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact557 h991
    exact h988
theorem fact559 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic6 _ _ fact555 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact560 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact558 fact559 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact561 : BaireSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact556 fact560 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact562 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact563 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact562 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact564 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact565 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact566 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact565 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact567 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic54 _ _ _ _ fact563 fact564 fact566 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact568 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1003 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h1002 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic4 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact557 h1003
    exact h1002
theorem fact569 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact560 fact559 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact570 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact571 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic6 _ _ fact556 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact572 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact571 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact573 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact565 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact574 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic39 _ _ _ fact555 fact573 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact575 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact574 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact576 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact577 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact563 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact578 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic11 _ _ _ fact569 fact577 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition579 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h1021 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h1021
theorem fact580 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h1022 : Nonempty TopologyByExample.LexicographicHilbertCube := condition579
  propLogic4 _ _ fact563 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact581 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact567 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact582 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact567 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact583 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic55 _ _ _ _ fact570 fact563 fact582 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact584 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact565 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact585 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic6 _ _ fact555 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact586 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact585 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact587 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic6 _ _ fact568 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact588 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic22 _ _ _ fact586 fact584 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact589 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic39 _ _ _ fact570 fact575 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact590 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic38 _ _ _ fact577 fact560 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact591 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogic50 _ _ _ fact67 fact341 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact592 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongLine) :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact593 : ¬(Finite TopologyByExample.LongLine) :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact594 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLine :=
  propLogic11 _ _ _ fact339 fact98 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LongLine)))
theorem fact595 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact596 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact349 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact597 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLine) :=
  propLogic49 _ _ _ fact339 fact595 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact598 : ¬(Subsingleton TopologyByExample.LongLine) :=
  propLogic1 _ _ fact593 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.LongLine)))
theorem fact599 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic39 _ _ _ fact342 fact94 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact600 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic21 _ _ _ fact349 fact94 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact601 : ¬(TotallySeparatedSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact599 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact602 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.LongLine) :=
  propLogic21 _ _ _ fact85 fact61 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact603 : T25Space TopologyByExample.LongLine :=
  propLogic38 _ _ _ fact98 fact338 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact604 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic39 _ _ _ fact342 fact595 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact605 : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyCompactSpace
theorem fact606 : ¬(CompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic3 _ _ fact605 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact607 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact608 : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact609 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic3 _ _ fact608 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact610 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic3 _ _ fact609 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MADPsiSpace)))
theorem fact611 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact612 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic49 _ _ _ fact611 fact607 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact613 : ¬(CompletelyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic3 _ _ fact612 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact614 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact615 : CompletelyRegularSpace TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ fact614 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact616 : TopologicalSpace.SeparableSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact617 : ∀ S : Set (Set TopologyByExample.MADPsiSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact616 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MADPsiSpace)))
theorem fact618 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact619 : ¬(DiscreteTopology TopologyByExample.MADPsiSpace) :=
  propLogic3 _ _ fact618 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MADPsiSpace)))
theorem fact620 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact621 : FirstCountableTopology TopologyByExample.MADPsiSpace := inferInstance
theorem fact622 : FrechetUrysohnSpace TopologyByExample.MADPsiSpace :=
  propLogic6 _ _ fact621 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact623 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MADPsiSpace) :=
  propLogic21 _ _ _ fact622 fact619 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact624 : ¬(ExtremallyDisconnected TopologyByExample.MADPsiSpace) :=
  propLogic23 _ _ _ fact620 fact623 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact625 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact626 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic6 _ _ fact625 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact627 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MADPsiSpace :=
  propLogic11 _ _ _ fact615 fact626 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact628 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic27 _ _ _ fact625 fact619 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact629 : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic23 _ _ _ fact614 fact608 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact630 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact629 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact631 : ¬(ParacompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact632 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact633 : RegularSpace TopologyByExample.MADPsiSpace :=
  propLogic8 _ _ _ fact620 fact632 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact634 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ fact620 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact635 : TotallyDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic42 _ _ _ fact625 fact634 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact636 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic6 _ _ fact635 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact637 : TotallySeparatedSpace TopologyByExample.MADPsiSpace :=
  propLogic43 _ _ _ fact614 fact626 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MADPsiSpace)))
theorem fact638 : T25Space TopologyByExample.MADPsiSpace :=
  propLogic38 _ _ _ fact626 fact633 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact639 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_weaklyLocallyCompactSpace
theorem fact640 : ¬(CompactSpace TopologyByExample.Mysior) :=
  propLogic3 _ _ fact639 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact641 : ¬(FirstCountableTopology TopologyByExample.Mysior) := TopologyByExample.Mysior.not_firstCountableTopology
theorem fact642 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact641 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Mysior)))
theorem fact643 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Mysior) :=
  propLogic3 _ _ fact642 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Mysior)))
theorem fact644 : TopologyByExample.MetacompactSpace TopologyByExample.Mysior := TopologyByExample.Mysior.metacompactSpace
theorem fact645 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Mysior :=
  propLogic4 _ _ fact644 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Mysior)))
theorem fact646 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_countablyParacompactSpace
theorem fact647 : ¬(NormalSpace TopologyByExample.Mysior) :=
  propLogic49 _ _ _ fact645 fact646 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact648 : ¬(CompletelyNormalSpace TopologyByExample.Mysior) :=
  propLogic3 _ _ fact647 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Mysior)))
theorem fact649 : ¬(CompletelyRegularSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_completelyRegularSpace
theorem fact650 : TotallySeparatedSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instTotallySeparatedSpace
theorem fact651 : TotallyDisconnectedSpace TopologyByExample.Mysior :=
  propLogic4 _ _ fact650 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact652 : ¬(DiscreteTopology TopologyByExample.Mysior) :=
  propLogic3 _ _ fact639 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact653 : ¬(PreconnectedSpace TopologyByExample.Mysior) :=
  propLogic23 _ _ _ fact651 fact652 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact654 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Mysior :=
  propLogic4 _ _ fact650 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact655 : TopologyByExample.ScatteredSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instScatteredSpace
theorem fact656 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Mysior) :=
  propLogic27 _ _ _ fact655 fact652 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact657 : ¬(LocallyConnectedSpace TopologyByExample.Mysior) :=
  propLogic27 _ _ _ fact651 fact652 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact658 : ¬(LocallyPathConnectedSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact657 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Mysior)))
theorem fact659 : ¬(ParacompactSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact646 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact660 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_pseudocompactSpace
theorem fact661 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact660 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.Mysior)))
theorem fact662 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Mysior) :=
  propLogic28 _ _ _ fact655 fact661 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Mysior)))
theorem fact663 : ¬(PerfectlyNormalSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact646 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact664 : RegularSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instRegularSpace
theorem fact665 : T1Space TopologyByExample.Mysior := TopologyByExample.Mysior.instT1Space
theorem fact666 : T0Space TopologyByExample.Mysior :=
  propLogic4 _ _ fact665 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Mysior)))
theorem fact667 : T2Space TopologyByExample.Mysior :=
  propLogic4 _ _ fact650 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Mysior)))
theorem fact668 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Mysior :=
  propLogic6 _ _ fact651 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact669 : T25Space TopologyByExample.Mysior :=
  propLogic6 _ _ fact650 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact670 : ¬(ZeroDimensionalSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact649 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Mysior)))
theorem fact671 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.arcConnectedSpace
theorem fact672 : CompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic19 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact673 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact674 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact675 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic4 _ _ fact674 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact676 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact677 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic3 _ _ fact676 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact678 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic21 _ _ _ fact675 fact677 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact679 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic28 _ _ _ fact673 fact678 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact680 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic30 _ _ fact679 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact681 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact682 : PreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4 _ _ fact681 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact683 : CountablyCompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic6 _ _ fact672 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact684 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic6 _ _ fact683 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact685 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4 _ _ fact684 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact686 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact687 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic4 _ _ fact686 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition688 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h1190 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h1190
theorem fact689 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h1191 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition688
  propLogic4 _ _ fact687 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact690 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic12 _ _ fact689 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact691 : LocallyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact692 : ¬(LocallyPathConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic34 _ _ fact676 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact693 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic24 _ _ _ fact673 fact677 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact694 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic22 _ _ _ fact674 fact693 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact695 : ¬(NormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic56 _ _ _ _ fact687 fact694 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact696 : ParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic6 _ _ fact672 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact697 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic6 _ _ fact671 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact698 : ¬(RegularSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic56 _ _ _ _ fact687 fact694 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact699 : TopologyByExample.ArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic6 _ _ fact440 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact700 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic2 _ _ fact466 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact701 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic57 _ _ _ fact699 fact700 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact702 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact703 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact704 : TopologyByExample.LocallyArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic58 _ _ _ fact440 fact456 («conditional_rule.countable-power-arc-connected-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact705 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic59 _ _ _ fact704 fact701 («conditional_rule.open-extension-locally-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact706 : LocallyConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic60 _ _ _ fact457 fact452 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact707 : LocallyConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic20 _ _ fact706 («conditional_rule.open-extension-locally-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact708 : LocallyPathConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic40 _ _ _ fact458 fact451 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact709 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic20 _ _ fact708 («conditional_rule.open-extension-locally-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact710 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact711 : ¬(T0Space (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic2 _ _ fact461 («conditional_rule.countable-power-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact712 : ¬(T0Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogic17 _ _ fact711 («conditional_rule.open-extension-t0» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact713 : ¬(T1Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogic1 _ _ fact712 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))))
theorem fact714 : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.arcConnectedSpace_real_prod_indiscrete
theorem fact715 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact716 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact715 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact717 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1246 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1246
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1246
    exact (not_subsingleton X))
theorem fact718 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic28 _ _ _ fact715 fact717 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact719 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic21 _ _ _ fact716 fact718 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition720 : Nonempty (WithTopology Bool ⊤) := by
  have h1251 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1251
  have h1250 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1251
    exact (inferInstance))
  exact h1250
theorem fact721 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1249 : Nonempty ℝ := condition104
  have _h1252 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic61 _ _ _ fact719 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact722 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic57 _ _ _ fact714 fact721 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact723 : CompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (ℝ × WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition724 : Nonempty (ℝ × WithTopology Bool ⊤) := by
  have h1259 : Nonempty ℝ := condition104
  let : Nonempty ℝ := h1259
  have h1260 : Nonempty (WithTopology Bool ⊤) := condition720
  let : Nonempty (WithTopology Bool ⊤) := h1260
  have h1258 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  exact h1258
theorem fact725 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1261 : Nonempty (ℝ × WithTopology Bool ⊤) := condition724
  propLogic16 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact726 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact727 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h1266 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h1265 : CompletelyNormalSpace ℝ := propLogic4 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact726 h1266
    exact h1265
theorem fact728 : CompletelyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h1267 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic62 _ _ _ fact715 fact727 («conditional_rule.product-indiscrete-completely-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact729 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic20 _ _ fact728 («conditional_rule.open-extension-completely-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact730 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1271 : Nonempty (ℝ × WithTopology Bool ⊤) := condition724
  propLogic16 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact731 : PreconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact732 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-countably-paracompact» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact733 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact732 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))))
theorem fact734 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1280 : Nonempty (ℝ × WithTopology Bool ⊤) := condition724
  propLogic16 _ («conditional_rule.open-extension-not-discrete» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact735 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1283 : Nonempty (ℝ × WithTopology Bool ⊤) := condition724
  propLogic16 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact736 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact737 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact715 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact738 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic39 _ _ _ fact737 fact718 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact739 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1293 : Nonempty ℝ := condition104
  have _h1294 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic61 _ _ _ fact738 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact740 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic63 _ _ fact739 («conditional_rule.open-extension-dispersion-point» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact741 : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
theorem fact742 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic59 _ _ _ fact741 fact722 («conditional_rule.open-extension-locally-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact743 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact744 : LocallyConnectedSpace ℝ :=
  propLogic4 _ _ fact743 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact745 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact716 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact746 : LocallyConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic38 _ _ _ fact744 fact745 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact747 : LocallyConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic20 _ _ fact746 («conditional_rule.open-extension-locally-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact748 : LocallyPathConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic6 _ _ fact741 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact749 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic20 _ _ fact748 («conditional_rule.open-extension-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact750 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1312 : Nonempty (ℝ × WithTopology Bool ⊤) := condition724
  propLogic16 _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact751 : NormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact752 : ParacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-paracompact» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact753 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact754 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1321 : Nonempty (ℝ × WithTopology Bool ⊤) := condition724
  propLogic16 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact755 : ¬(RegularSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1324 : Nonempty (ℝ × WithTopology Bool ⊤) := condition724
  propLogic16 _ («conditional_rule.open-extension-not-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact756 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic39 _ _ _ fact715 fact717 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact757 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact756 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact758 : ¬(TopologyByExample.ScatteredSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1332 : Nonempty ℝ := condition104
  have _h1333 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic61 _ _ _ fact757 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact759 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic17 _ _ fact758 («conditional_rule.open-extension-scattered» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact760 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1338 : Nonempty ℝ := condition104
  have _h1339 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic61 _ _ _ fact756 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact761 : ¬(T0Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic17 _ _ fact760 («conditional_rule.open-extension-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact762 : ¬(T1Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1343 : Nonempty (ℝ × WithTopology Bool ⊤) := condition724
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact763 : ¬(T2Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1346 : Nonempty (ℝ × WithTopology Bool ⊤) := condition724
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact764 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1349 : Nonempty (ℝ × WithTopology Bool ⊤) := condition724
  propLogic16 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact765 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1352 : Nonempty (ℝ × WithTopology Bool ⊤) := condition724
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact766 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1355 : Nonempty (ℝ × WithTopology Bool ⊤) := condition724
  propLogic16 _ («conditional_rule.open-extension-not-totally-separated» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact767 : ¬(T25Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1358 : Nonempty (ℝ × WithTopology Bool ⊤) := condition724
  propLogic16 _ («conditional_rule.open-extension-not-urysohn» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact768 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1361 : Nonempty (ℝ × WithTopology Bool ⊤) := condition724
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact769 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact770 : Countable (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic20 _ _ fact769 («conditional_rule.open-extension-countable» (X := (WithTopology Bool ⊤)))
theorem fact771 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1368 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic16 _ («conditional_rule.open-extension-not-discrete» (X := (WithTopology Bool ⊤)))
theorem fact772 : ¬(Subsingleton (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic1 _ _ fact771 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact773 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic0 _ _ _ fact770 fact772 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact774 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1373 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic16 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact775 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact715 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact776 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact775 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact777 : CompletelyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic20 _ _ fact776 («conditional_rule.open-extension-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact778 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1382 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic16 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact779 : PreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (WithTopology Bool ⊤)))
theorem fact780 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact781 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact780 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact782 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1391 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic16 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (WithTopology Bool ⊤)))
theorem fact783 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (WithTopology Bool ⊤)))
theorem fact784 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact715 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact785 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic0 _ _ _ fact769 fact717 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact786 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic25 _ _ _ fact784 fact785 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact787 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic64 _ _ _ fact786 («conditional_rule.open-extension-locally-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact788 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic20 _ _ fact745 («conditional_rule.open-extension-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact789 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic20 _ _ fact716 («conditional_rule.open-extension-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact790 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1408 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic16 _ («conditional_rule.open-extension-not-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact791 : NormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := (WithTopology Bool ⊤)))
theorem fact792 : ParacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact793 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact794 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1417 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic16 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact795 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1420 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic16 _ («conditional_rule.open-extension-not-regular» (X := (WithTopology Bool ⊤)))
theorem fact796 : ¬(T0Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic17 _ _ fact756 («conditional_rule.open-extension-t0» (X := (WithTopology Bool ⊤)))
theorem fact797 : ¬(T1Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1425 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (WithTopology Bool ⊤)))
theorem fact798 : ¬(T2Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1428 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (WithTopology Bool ⊤)))
theorem fact799 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1431 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic16 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact800 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1434 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact801 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1437 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic16 _ («conditional_rule.open-extension-not-totally-separated» (X := (WithTopology Bool ⊤)))
theorem fact802 : ¬(T25Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1440 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic16 _ («conditional_rule.open-extension-not-urysohn» (X := (WithTopology Bool ⊤)))
theorem fact803 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1443 : Nonempty (WithTopology Bool ⊤) := condition720
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact804 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact805 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact804 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact806 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact807 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact806 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact808 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact807 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact809 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact808 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact810 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic27 _ _ _ fact805 fact809 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact811 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic2 _ _ fact810 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.IrregularLattice)))
theorem fact812 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact813 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic5 _ _ fact812 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.IrregularLattice)))
theorem fact814 : T0Space TopologyByExample.IrregularLattice :=
  propLogic6 _ _ fact812 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact815 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic5 _ _ fact814 («conditional_rule.open-extension-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact816 : Countable ℚ := inferInstance
theorem fact817 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact818 : T2Space ℚ :=
  propLogic6 _ _ fact817 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact819 : T1Space ℚ :=
  propLogic4 _ _ fact818 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact820 : TopologyByExample.TotallyPathDisconnectedSpace ℚ :=
  propLogic42 _ _ _ fact816 fact819 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition821 : Nonempty ℚ := by
  have h1470 : Nonempty ℚ := inferInstance
  exact h1470
theorem fact822 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1471 : Nonempty ℚ := condition821
  propLogic18 _ _ fact820 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (ℚ)))
theorem fact823 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1474 : Nonempty ℚ := condition821
  propLogic16 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (ℚ)))
theorem fact824 : PerfectlyNormalSpace ℚ :=
  propLogic6 _ _ fact817 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℚ)))
theorem fact825 : CompletelyNormalSpace ℚ :=
  propLogic4 _ _ fact824 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℚ)))
theorem fact826 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic20 _ _ fact825 («conditional_rule.open-extension-completely-normal» (X := (ℚ)))
theorem fact827 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1483 : Nonempty ℚ := condition821
  propLogic16 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℚ)))
theorem fact828 : PreconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
theorem fact829 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1488 : Nonempty ℚ := condition821
  propLogic16 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
theorem fact830 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1491 : Nonempty ℚ := condition821
  propLogic16 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (ℚ)))
theorem fact831 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (ℚ)))
theorem fact832 : ParacompactSpace ℚ :=
  propLogic6 _ _ fact817 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact833 : NormalSpace ℚ :=
  propLogic8 _ _ _ fact832 fact818 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact834 : RegularSpace ℚ :=
  propLogic6 _ _ fact817 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact835 : R0Space ℚ :=
  propLogic4 _ _ fact834 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ)))
theorem fact836 : CompletelyRegularSpace ℚ :=
  propLogic8 _ _ _ fact833 fact835 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ)))
theorem fact837 : ZeroDimensionalSpace ℚ :=
  propLogic38 _ _ _ fact816 fact836 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact838 : T0Space ℚ :=
  propLogic4 _ _ fact819 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact839 : TotallySeparatedSpace ℚ :=
  propLogic43 _ _ _ fact837 fact838 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℚ)))
theorem fact840 : TotallyDisconnectedSpace ℚ :=
  propLogic4 _ _ fact839 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℚ)))
theorem fact841 : TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic65 _ _ fact840 («conditional_rule.open-extension-dispersion-point» (X := (ℚ)))
theorem fact842 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic4 _ _ fact816 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact843 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact844 : ¬(DiscreteTopology ℚ) :=
  propLogic3 _ _ fact843 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact845 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic49 _ _ _ fact842 fact844 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact846 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic64 _ _ _ fact845 («conditional_rule.open-extension-locally-arc-connected» (X := (ℚ)))
theorem fact847 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic25 _ _ _ fact818 fact845 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact848 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic23 _ _ _ fact837 fact847 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (ℚ)))
theorem fact849 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic17 _ _ fact848 («conditional_rule.open-extension-locally-connected» (X := (ℚ)))
theorem fact850 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic17 _ _ fact847 («conditional_rule.open-extension-locally-path-connected» (X := (ℚ)))
theorem fact851 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1532 : Nonempty ℚ := condition821
  propLogic16 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
theorem fact852 : NormalSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := (ℚ)))
theorem fact853 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := (ℚ)))
theorem fact854 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1539 : Nonempty ℚ := condition821
  propLogic16 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (ℚ)))
theorem fact855 : ¬(RegularSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1542 : Nonempty ℚ := condition821
  propLogic16 _ («conditional_rule.open-extension-not-regular» (X := (ℚ)))
theorem fact856 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem fact857 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact858 : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic66 _ _ _ fact856 fact857 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℚ)) (h2 := h2))
theorem fact859 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic17 _ _ fact858 («conditional_rule.open-extension-scattered» (X := (ℚ)))
theorem fact860 : T0Space (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic20 _ _ fact838 («conditional_rule.open-extension-t0» (X := (ℚ)))
theorem fact861 : ¬(T1Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1551 : Nonempty ℚ := condition821
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
theorem fact862 : ¬(T2Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1554 : Nonempty ℚ := condition821
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
theorem fact863 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1557 : Nonempty ℚ := condition821
  propLogic16 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (ℚ)))
theorem fact864 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1560 : Nonempty ℚ := condition821
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℚ)))
theorem fact865 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1563 : Nonempty ℚ := condition821
  propLogic16 _ («conditional_rule.open-extension-not-totally-separated» (X := (ℚ)))
theorem fact866 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic19 _ («conditional_rule.open-extension-ultraconnected» (X := (ℚ)))
theorem fact867 : ¬(T25Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1568 : Nonempty ℚ := condition821
  propLogic16 _ («conditional_rule.open-extension-not-urysohn» (X := (ℚ)))
theorem fact868 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1571 : Nonempty ℚ := condition821
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
theorem fact869 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact870 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact869 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact871 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact872 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1576 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h1575 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic4 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact871 h1576
    exact h1575
theorem fact873 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact874 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact873 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact875 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact876 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact875 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact877 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1584 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1583 : T2Space TopologyByExample.OpenLongRay := propLogic6 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact871 h1584
    exact h1583
theorem fact878 : T1Space TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact877 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition879 : Nonempty TopologyByExample.OpenLongRay := by
  have h1586 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h1586
theorem fact880 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h1587 : Nonempty TopologyByExample.OpenLongRay := condition879
  propLogic4 _ _ fact878 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact881 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact882 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact881 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact883 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact884 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact883 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact885 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ _ fact883 fact876 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact886 : T0Space TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact878 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact887 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic39 _ _ _ fact874 fact876 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact888 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic21 _ _ _ fact884 fact876 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact889 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact887 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact890 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact891 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic39 _ _ _ fact874 fact882 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact892 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact893 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact892 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact894 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact893 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition895 : Nonempty (ℕ → Bool) := by
  have h1610 : Nonempty (ℕ → Bool) := inferInstance
  exact h1610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition896 : Nonempty TopologyByExample.OmegaOne := by
  have h1612 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1612
theorem fact897 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1611 : Nonempty (ℕ → Bool) := condition895
  have _h1613 : Nonempty TopologyByExample.OmegaOne := condition896
  propLogic67 _ _ _ fact894 («conditional_rule.product-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact898 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  propLogic68 _ _ _ _ _ _ _ _ _ fact892 fact49 fact25 fact21 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact899 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact900 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1621 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1620 : T2Space TopologyByExample.OmegaOne := propLogic6 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact899 h1621
    exact h1620
theorem fact901 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact902 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic8 _ _ _ fact900 fact901 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact903 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic8 _ _ _ fact902 fact901 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact904 : CompletelyRegularSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ _ fact13 fact903 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact905 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact906 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact905 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact907 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact906 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact908 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact907 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact909 : TopologyByExample.CountablyMetacompactSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic69 _ _ _ _ _ fact8 fact908 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact910 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact911 : T0Space TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact910 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact912 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic11 _ _ _ fact903 fact911 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact913 : TopologyByExample.FunctionallyHausdorffSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ _ fact29 fact912 (fun _ _ ↦ «conditional_rule.product-functionally-hausdorff.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact914 : ¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1640 : Nonempty (ℕ → Bool) := condition895
  have _h1641 : Nonempty TopologyByExample.OmegaOne := condition896
  propLogic67 _ _ _ fact893 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact915 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1646 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1645 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic4 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact899 h1646
    exact h1645
theorem fact916 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact915 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact917 : NormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic70 _ _ _ _ _ _ _ _ _ _ _ fact8 fact42 fact44 fact916 fact907 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact918 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact919 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic21 _ _ _ fact906 fact918 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact920 : ¬(ParacompactSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1652 : Nonempty (ℕ → Bool) := condition895
  propLogic30 _ _ fact919 («conditional_rule.product-paracompact-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact921 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1655 : Nonempty (ℕ → Bool) := condition895
  propLogic30 _ _ fact892 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact922 : RegularSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ _ fact42 fact902 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact923 : T0Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ _ fact47 fact911 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact924 : T1Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact900 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact925 : T1Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ _ fact49 fact924 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact926 : T2Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ _ fact18 fact900 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact927 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic42 _ _ _ fact910 fact924 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact928 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ _ fact52 fact927 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact929 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact927 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact930 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ _ fact54 fact929 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact931 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic51 _ _ _ _ fact900 fact927 fact901 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact932 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic43 _ _ _ fact931 fact911 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact933 : TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ _ fact55 fact932 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact934 : T25Space TopologyByExample.OmegaOne :=
  propLogic38 _ _ _ fact911 fact902 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact935 : T25Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic50 _ _ _ fact57 fact934 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact936 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc
theorem fact937 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic6 _ _ fact936 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact938 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_pseudocompactSpace
theorem fact939 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact938 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem fact940 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic28 _ _ _ fact937 fact939 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact941 : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
theorem fact942 : ¬(CountablyCompactSpace TopologyByExample.RadialPlane) :=
  propLogic3 _ _ fact938 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem fact943 : ¬(CompactSpace TopologyByExample.RadialPlane) :=
  propLogic3 _ _ fact942 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialPlane)))
theorem fact944 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_semiregularSpace
theorem fact945 : ¬(RegularSpace TopologyByExample.RadialPlane) :=
  propLogic3 _ _ fact944 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RadialPlane)))
theorem fact946 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RadialPlane) :=
  propLogic3 _ _ fact945 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact947 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialPlane) :=
  propLogic3 _ _ fact946 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem fact948 : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.separableSpace
theorem fact949 : ¬(NormalSpace TopologyByExample.RadialPlane) :=
  propLogic71 _ _ _ fact948 fact941 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RadialPlane)) (h2 := h2))
theorem fact950 : ¬(CompletelyNormalSpace TopologyByExample.RadialPlane) :=
  propLogic3 _ _ fact949 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialPlane)))
theorem fact951 : ¬(CompletelyRegularSpace TopologyByExample.RadialPlane) :=
  propLogic3 _ _ fact945 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact952 : PreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact937 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact953 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_countablyMetacompactSpace
theorem fact954 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact953 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RadialPlane)))
theorem fact955 : ¬(DiscreteTopology TopologyByExample.RadialPlane) :=
  propLogic3 _ _ fact946 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem fact956 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace
theorem fact957 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact956 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialPlane)))
theorem fact958 : T25Space TopologyByExample.RadialPlane :=
  propLogic6 _ _ fact957 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact959 : T2Space TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact958 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialPlane)))
theorem fact960 : T1Space TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact959 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RadialPlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition961 : Nonempty TopologyByExample.RadialPlane := by
  have h1722 : Nonempty TopologyByExample.RadialPlane := inferInstance
  exact h1722
theorem fact962 : TopologyByExample.HasClosedPoint TopologyByExample.RadialPlane :=
  have _h1723 : Nonempty TopologyByExample.RadialPlane := condition961
  propLogic4 _ _ fact960 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialPlane)))
theorem fact963 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact940 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact964 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyArcConnectedSpace
theorem fact965 : LocallyPathConnectedSpace TopologyByExample.RadialPlane :=
  propLogic6 _ _ fact964 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact966 : LocallyConnectedSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact965 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact967 : ¬(ParacompactSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact954 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem fact968 : ¬(PerfectlyNormalSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact954 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem fact969 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RadialPlane) :=
  propLogic29 _ _ _ fact937 fact939 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact970 : ¬(Subsingleton TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact940 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact971 : T0Space TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact960 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialPlane)))
theorem fact972 : ¬(TotallyDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic39 _ _ _ fact952 fact955 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RadialPlane)))
theorem fact973 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic21 _ _ _ fact965 fact955 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RadialPlane)))
theorem fact974 : ¬(TotallySeparatedSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact972 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact975 : ¬(ZeroDimensionalSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact951 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact976 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact977 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact978 : BaireSpace ℝ :=
  propLogic4 _ _ fact977 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact979 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact980 : ¬(TopologyByExample.BiconnectedSpace ℝ) :=
  propLogic24 _ _ _ fact113 fact979 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (ℝ)))
theorem fact981 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic6 _ _ fact976 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact982 : CompletelyRegularSpace ℝ :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact983 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact984 : PreconnectedSpace ℝ :=
  propLogic4 _ _ fact983 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact985 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact986 : SigmaCompactSpace ℝ :=
  propLogic4 _ _ fact985 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact987 : TopologyByExample.MetacompactSpace ℝ :=
  propLogic8 _ _ _ fact986 fact113 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℝ)))
theorem fact988 : TopologyByExample.CountablyMetacompactSpace ℝ :=
  propLogic4 _ _ fact987 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℝ)))
theorem fact989 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic6 _ _ fact977 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact990 : PerfectlyNormalSpace ℝ :=
  propLogic6 _ _ fact989 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ)))
theorem fact991 : TopologyByExample.CountablyParacompactSpace ℝ :=
  propLogic4 _ _ fact990 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℝ)))
theorem fact992 : ¬(DiscreteTopology ℝ) :=
  propLogic72 _ _ _ fact984 fact115 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact993 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact994 : SecondCountableTopology ℝ :=
  propLogic6 _ _ fact993 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact995 : FirstCountableTopology ℝ :=
  propLogic4 _ _ fact994 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact996 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic6 _ _ fact989 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact997 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic4 _ _ fact996 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact998 : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogic1 _ _ fact980 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℝ)))
theorem fact999 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic6 _ _ fact981 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact1000 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic25 _ _ _ fact999 fact992 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact1001 : ¬(IndiscreteTopology ℝ) :=
  propLogic1 _ _ fact106 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact1002 : TopologyByExample.LocallyArcConnectedSpace ℝ := TopologyByExample.locallyArcConnectedSpace_of_normedSpace
theorem fact1003 : NormalSpace ℝ :=
  propLogic6 _ _ fact727 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact1004 : ParacompactSpace ℝ :=
  propLogic6 _ _ fact989 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ)))
theorem fact1005 : RegularSpace ℝ :=
  propLogic6 _ _ fact982 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact1006 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic1 _ _ fact979 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact1007 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic49 _ _ _ fact983 fact115 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact1008 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic1 _ _ fact1006 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact1009 : T25Space ℝ :=
  propLogic6 _ _ fact997 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact1010 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic39 _ _ _ fact984 fact1001 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact1011 : TopologyByExample.HasDispersionPoint TopologyByExample.RoyLattice.Space := TopologyByExample.RoyLattice.hasDispersionPoint
theorem fact1012 : TopologyByExample.BiconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic4 _ _ fact1011 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1013 : Countable TopologyByExample.RoyLattice.Space := inferInstance
theorem fact1014 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_hasIsolatedPoint
theorem fact1015 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RoyLattice.Space) :=
  propLogic66 _ _ _ fact1014 fact1011 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (TopologyByExample.RoyLattice.Space)) (h2 := h2))
theorem fact1016 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogic28 _ _ _ fact1013 fact1015 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1017 : SigmaCompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic6 _ _ fact1013 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1018 : T25Space TopologyByExample.RoyLattice.Space := inferInstance
theorem fact1019 : T2Space TopologyByExample.RoyLattice.Space :=
  propLogic4 _ _ fact1018 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RoyLattice.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1020 : Nonempty TopologyByExample.RoyLattice.Space := by
  have h1818 : Nonempty TopologyByExample.RoyLattice.Space := inferInstance
  exact h1818
theorem fact1021 : ¬(Subsingleton TopologyByExample.RoyLattice.Space) :=
  have _h1819 : Nonempty TopologyByExample.RoyLattice.Space := condition1020
  propLogic1 _ _ fact1014 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1022 : ¬(NormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic73 _ _ _ _ _ fact1017 fact1019 fact1012 fact1021 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-normal-biconnected-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1023 : ¬(CompletelyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic3 _ _ fact1022 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1024 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_semiregular
theorem fact1025 : ¬(RegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogic3 _ _ fact1024 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1026 : ¬(CompletelyRegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogic3 _ _ fact1025 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1027 : PreconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic6 _ _ fact1012 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1028 : TopologyByExample.MetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic8 _ _ _ fact1017 fact1019 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1029 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic4 _ _ fact1028 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1030 : ¬(DiscreteTopology TopologyByExample.RoyLattice.Space) :=
  propLogic3 _ _ fact1015 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1031 : TopologyByExample.StronglyConnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic42 _ _ _ fact1027 fact1013 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1032 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RoyLattice.Space) :=
  propLogic0 _ _ _ fact1031 fact1021 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1033 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogic3 _ _ fact1025 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1034 : ¬(ParacompactSpace TopologyByExample.RoyLattice.Space) :=
  propLogic27 _ _ _ fact1019 fact1022 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1035 : ¬(PerfectlyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact1023 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1036 : T1Space TopologyByExample.RoyLattice.Space :=
  propLogic4 _ _ fact1019 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1037 : T0Space TopologyByExample.RoyLattice.Space :=
  propLogic4 _ _ fact1036 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1038 : ¬(TotallyDisconnectedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic39 _ _ _ fact1027 fact1030 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1039 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic42 _ _ _ fact1012 fact1019 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1040 : ¬(TotallySeparatedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact1038 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1041 : ¬(ZeroDimensionalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact1026 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1042 : ¬(T0Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact756 («conditional_rule.sum-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1043 : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := (TopologyByExample.KirchSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1044 : Nonempty TopologyByExample.KirchSpace := by
  have h1862 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h1862
theorem fact1045 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h1863 : Nonempty TopologyByExample.KirchSpace := condition1044
  propLogic16 _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact1046 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact1047 : T1Space TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact1046 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact1048 : R0Space TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact1047 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact1049 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact1050 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact1049 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact1051 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact1050 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1052 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic27 _ _ _ fact1048 fact1051 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1053 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact1052 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact1054 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic34 _ _ fact1053 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1055 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1056 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic4 _ _ fact1055 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1057 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact1058 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic6 _ _ fact1057 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1059 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact1060 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic42 _ _ _ fact1059 fact1047 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact1061 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact1062 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
theorem fact1063 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1891 : Nonempty TopologyByExample.KirchSpace := condition1044
  propLogic1 _ _ fact1062 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact1064 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic72 _ _ _ fact1061 fact1063 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact1065 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic25 _ _ _ fact1060 fact1064 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact1066 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic34 _ _ fact1065 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1067 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic34 _ _ fact1052 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1068 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h1899 : Nonempty TopologyByExample.KirchSpace := condition1044
  propLogic16 _ («conditional_rule.uniform-cone-not-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1069 : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic1 _ _ fact1045 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1070 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic49 _ _ _ fact1055 fact1069 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1071 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact1072 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
theorem fact1073 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h1907 : Nonempty TopologyByExample.WarsawCircle := condition371
  propLogic1 _ _ fact1072 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact1074 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic72 _ _ _ fact1071 fact1073 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1075 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic3 _ _ fact396 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1076 : TopologyByExample.SubmetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact368 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact1077 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact1076 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.WarsawCircle)))
theorem fact1078 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact1074 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1079 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact396 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1080 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic3 _ _ fact1079 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1081 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic3 _ _ fact1079 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1082 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact1071 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1083 : R0Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact379 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.WarsawCircle)))
theorem fact1084 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic29 _ _ _ fact1071 fact1073 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1085 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic49 _ _ _ fact381 fact1080 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1086 : T0Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact370 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact1087 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic39 _ _ _ fact384 fact1075 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1088 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic49 _ _ _ fact1082 fact1073 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1089 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact1087 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1090 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic21 _ _ _ fact1083 fact1080 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1091 : T25Space TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact1077 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.WarsawCircle)))
theorem fact1092 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic39 _ _ _ fact384 fact1080 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1093 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact1094 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic4 _ _ fact1093 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1095 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h1950 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h1950
theorem fact1096 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h1951 : Nonempty TopologyByExample.HewittCondensedRudinArc := condition1095
  propLogic4 _ _ fact1094 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1097 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact1098 : PreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic4 _ _ fact1097 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact1099 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact1100 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic4 _ _ fact1099 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1101 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact1102 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic28 _ _ _ fact1101 fact676 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1103 : Nontrivial TopologyByExample.HewittCondensedRudinArc := by
  have h1959 : Nontrivial TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h1959
theorem fact1104 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  have _h1960 : Nontrivial TopologyByExample.HewittCondensedRudinArc := condition1103
  propLogic75 _ _ _ _ _ _ fact689 fact1096 fact1098 fact1100 fact1102 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1105 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic76 _ _ _ _ _ fact689 fact1096 fact1098 fact1100 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1106 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact1107 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic77 _ _ _ _ _ fact689 fact1096 fact1106 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1108 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic1 _ _ fact1104 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))))
theorem fact1109 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact1110 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic4 _ _ fact1109 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1111 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic78 _ _ _ _ _ fact689 fact1096 fact1101 fact1110 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1112 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic79 _ _ _ _ _ fact689 fact1096 fact676 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1113 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic42 _ _ _ fact1100 fact1109 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1114 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic78 _ _ _ _ _ fact689 fact1096 fact1097 fact1113 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1115 : RegularSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.regularSpace
theorem fact1116 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic78 _ _ _ _ _ fact689 fact1096 fact674 fact1115 («conditional_rule.wedge-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1117 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic78 _ _ _ _ _ fact689 fact1096 fact673 fact1099 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1118 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact1119 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1118 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1120 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h1986 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h1986
theorem fact1121 : TopologyByExample.HasClosedPoint TopologyByExample.PseudoArcConstruction.Space :=
  have _h1987 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition1120
  propLogic4 _ _ fact1119 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1122 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1123 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h1989 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h1989
theorem fact1124 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  have _h1990 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition1123
  propLogic75 _ _ _ _ _ _ fact580 fact1121 fact570 fact1122 fact581 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1125 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1126 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact1125 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1127 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1126 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1128 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic76 _ _ _ _ _ fact580 fact1121 fact568 fact1127 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1129 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact1125 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1130 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1131 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact1130 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1132 : CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic8 _ _ _ fact1129 fact1131 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1133 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic76 _ _ _ _ _ fact580 fact1121 fact569 fact1132 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1134 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic76 _ _ _ _ _ fact580 fact1121 fact570 fact1122 («conditional_rule.wedge-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1135 : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact1125 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1136 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1135 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1137 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic76 _ _ _ _ _ fact580 fact1121 fact578 fact1136 («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1138 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic1 _ _ fact1124 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))))
theorem fact1139 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact1140 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic80 _ _ _ _ _ fact580 fact1121 fact1139 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1141 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact1125 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1142 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic11 _ _ _ fact1130 fact1141 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1143 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic78 _ _ _ _ _ fact580 fact1121 fact587 fact1142 («conditional_rule.wedge-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1144 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic78 _ _ _ _ _ fact580 fact1121 fact560 fact1129 («conditional_rule.wedge-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1145 : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1119 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1146 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic78 _ _ _ _ _ fact580 fact1121 fact577 fact1145 («conditional_rule.wedge-t0» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1147 : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic78 _ _ _ _ _ fact580 fact1121 fact563 fact1119 («conditional_rule.wedge-t1» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1148 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic78 _ _ _ _ _ fact580 fact1121 fact558 fact1141 («conditional_rule.wedge-t2» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1149 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic78 _ _ _ _ _ fact580 fact1121 fact562 fact1118 («conditional_rule.wedge-totally-path-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1150 : T25Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact1136 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1151 : T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic78 _ _ _ _ _ fact580 fact1121 fact590 fact1150 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared00
