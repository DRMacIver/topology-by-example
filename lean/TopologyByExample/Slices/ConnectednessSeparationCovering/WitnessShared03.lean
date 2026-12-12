/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.ConnectednessSeparationCovering.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SolomonCovering
public import TopologyByExample.Spaces.SolomonFamilies
public import TopologyByExample.Spaces.SolomonScattered
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
import TopologyByExample.Theorems.CWComplexProperties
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
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HalfDiscArcs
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
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NaturalsPowerMetacompact
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OverlappingIntervalArcs
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerGroups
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.UpperPlaneMetacompactExamples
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
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared03
open TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Core
theorem fact0 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact1 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact2 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact3 : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly :=
  propLogic145 _ _ _ _ fact0 fact1 fact2 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.Butterfly)))
theorem fact4 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact5 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact6 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Butterfly) :=
  propLogic53 _ _ _ fact2 fact5 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact7 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact8 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact9 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact10 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic53 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact11 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Butterfly) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Butterfly)))
theorem fact12 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact13 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ _ fact0 fact12 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact14 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact15 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact16 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact17 : NormalSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ _ fact0 fact16 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact18 : R0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact19 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic8 _ _ _ fact17 fact18 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact20 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact21 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact22 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Butterfly)))
theorem fact23 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact24 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact25 : T25Space TopologyByExample.Butterfly :=
  propLogic2 _ _ fact24 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact26 : T2Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact27 : T1Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition28 : Nonempty TopologyByExample.Butterfly := by
  have h40 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h40
theorem fact29 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h41 : Nonempty TopologyByExample.Butterfly := condition28
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact30 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Butterfly)))
theorem fact31 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic7 _ _ fact9 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact32 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact33 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact34 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ _ fact0 fact16 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact35 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Butterfly) :=
  propLogic9 _ _ _ fact2 fact5 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact36 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic10 _ _ _ fact18 fact31 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact37 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic11 _ _ _ fact17 fact36 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact38 : T0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact39 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic12 _ _ _ fact20 fact5 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact40 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic10 _ _ _ fact32 fact5 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact41 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact42 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic12 _ _ _ fact20 fact31 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact43 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact44 : ¬(Subsingleton Bool) :=
  have h75 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h75
  (by
    let X := Bool
    let h_nontrivial := h75
    exact (not_subsingleton X))
theorem fact45 : ¬(PreconnectedSpace Bool) :=
  propLogic27 _ _ _ fact43 fact44 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact46 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact47 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic39 _ _ fact46 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact48 : ¬(TopologyByExample.ArcConnectedSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact47 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℕ → Bool)))
theorem fact49 : Finite Bool :=
  have h83 : Finite Bool := inferInstance
  let : Finite Bool := h83
  (by
    let X := Bool
    let h_finite := h83
    exact (inferInstance))
theorem fact50 : CompactSpace Bool :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact51 : CompactSpace (ℕ → Bool) :=
  propLogic82 _ _ fact50 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact52 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact53 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h87 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h86 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact52 h87
    exact h86
theorem fact54 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact55 : CompletelyRegularSpace Bool :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact56 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic82 _ _ fact55 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact57 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic39 _ _ fact45 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact58 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic146 _ _ fact50 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact59 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact60 : T2Space Bool :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact61 : T2Space (ℕ → Bool) :=
  propLogic82 _ _ fact60 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact62 : TopologyByExample.MetacompactSpace (ℕ → Bool) :=
  propLogic8 _ _ _ fact58 fact61 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℕ → Bool)))
theorem fact63 : TopologyByExample.CountablyMetacompactSpace (ℕ → Bool) :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℕ → Bool)))
theorem fact64 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic116 _ _ fact44 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact65 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact66 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact67 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact68 : FirstCountableTopology (ℕ → Bool) :=
  propLogic82 _ _ fact67 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact69 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact70 : TotallySeparatedSpace Bool :=
  propLogic40 _ _ _ fact69 fact45 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact71 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
theorem fact72 : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic82 _ _ fact71 («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
theorem fact73 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact74 : T0Space Bool :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition75 : Nonempty Bool := by
  have h129 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h129
  have h128 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h129
    exact (inferInstance))
  exact h128
theorem fact76 : TopologyByExample.HasClosedPoint Bool :=
  have _h130 : Nonempty Bool := condition75
  propLogic3 _ _ _ fact50 fact74 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact77 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic112 _ _ fact76 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact78 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic11 _ _ _ fact43 fact44 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact79 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic25 _ _ fact78 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact80 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic110 _ _ _ fact46 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact81 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact80 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact82 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic147 _ _ _ fact45 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact83 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic82 _ _ fact59 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact84 : NormalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact85 : ParacompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact86 : RegularSpace Bool :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact87 : RegularSpace (ℕ → Bool) :=
  propLogic82 _ _ fact86 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact88 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic116 _ _ fact44 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact89 : SecondCountableTopology (ℕ → Bool) :=
  propLogic82 _ _ fact66 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact90 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem fact91 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogic39 _ _ fact90 («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
theorem fact92 : T0Space (ℕ → Bool) :=
  propLogic82 _ _ fact74 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact93 : T1Space Bool :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact94 : T1Space (ℕ → Bool) :=
  propLogic82 _ _ fact93 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact95 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact96 : TotallyDisconnectedSpace Bool :=
  propLogic41 _ _ _ _ fact50 fact65 fact95 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact97 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic82 _ _ fact96 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact98 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic2 _ _ fact96 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact99 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic82 _ _ fact98 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact100 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic82 _ _ fact70 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact101 : T25Space Bool :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact102 : T25Space (ℕ → Bool) :=
  propLogic82 _ _ fact101 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact103 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact104 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic82 _ _ fact103 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact105 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
theorem fact106 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic7 _ _ fact105 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact107 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact108 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact107 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
theorem fact109 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact110 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact111 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact112 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact113 : T2Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
theorem fact114 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic8 _ _ _ fact111 fact113 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact115 : T1Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
theorem fact116 : R0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CompleteErdos)))
theorem fact117 : CompletelyRegularSpace TopologyByExample.CompleteErdos :=
  propLogic8 _ _ _ fact114 fact116 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact118 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact119 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
theorem fact120 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic7 _ _ fact119 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact121 : ¬(PreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic53 _ _ _ fact118 fact120 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact122 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact123 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact124 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.CompleteErdos)))
theorem fact125 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_hasIsolatedPoint
theorem fact126 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic32 _ _ _ fact118 fact120 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact127 : ¬(LocallyPathConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact128 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic7 _ _ fact127 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact129 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact121 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact130 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact131 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdos) :=
  propLogic69 _ _ _ fact108 fact119 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition132 : Nonempty TopologyByExample.CompleteErdos := by
  have h233 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  exact h233
theorem fact133 : ¬(Subsingleton TopologyByExample.CompleteErdos) :=
  have _h234 : Nonempty TopologyByExample.CompleteErdos := condition132
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompleteErdos)))
theorem fact134 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic69 _ _ _ fact124 fact133 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CompleteErdos)))
theorem fact135 : T0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompleteErdos)))
theorem fact136 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact137 : T25Space TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CompleteErdos)))
theorem fact138 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact139 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact140 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact141 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact142 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ fact141 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact143 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact144 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact145 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ _ fact139 fact144 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact146 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact147 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact148 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact149 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact139 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact150 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact151 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact152 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact153 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact139 fact152 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact154 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ fact153 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact155 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact156 : T0Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact157 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ _ fact146 fact156 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition158 : Nonempty TopologyByExample.ContinuumCube := by
  have h274 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h274
theorem fact159 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h275 : Nonempty TopologyByExample.ContinuumCube := condition158
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact160 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact161 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact160 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact162 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact163 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ _ fact139 fact144 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact164 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact139 fact152 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact165 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact163 fact164 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact166 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ContinuumCube) :=
  propLogic15 _ _ _ fact162 fact165 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact167 : ParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact139 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact168 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact139 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact169 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic8 _ _ _ fact144 fact168 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact170 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact148 fact154 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact171 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic10 _ _ _ fact161 fact154 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact172 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact173 : T25Space TopologyByExample.ContinuumCube :=
  propLogic30 _ _ _ fact156 fact169 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact174 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact162 fact141 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact175 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact176 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact177 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact178 : ¬(Finite ℕ) :=
  have h311 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h311
  (by
    let X := ℕ
    let h_infinite := h311
    exact (Infinite.not_finite))
theorem fact179 : ¬(Subsingleton ℕ) :=
  propLogic1 _ _ fact178 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact180 : ¬(TopologyByExample.ArcConnectedSpace ℕ) :=
  propLogic15 _ _ _ fact177 fact179 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℕ)))
theorem fact181 : ¬(CompactSpace ℕ) :=
  propLogic27 _ _ _ fact176 fact178 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact182 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact183 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h320 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h319 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic2 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact176 h320
    exact h319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact184 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h321 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h318 : CompletelyNormalSpace ℕ := propLogic0 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact183 h321
    exact h318
theorem fact185 : CompletelyRegularSpace ℕ :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact186 : ¬(PreconnectedSpace ℕ) :=
  propLogic27 _ _ _ fact176 fact179 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact187 : Countable ℕ :=
  have h327 : Countable ℕ := inferInstance
  let : Countable ℕ := h327
  (by
    let X := ℕ
    let h_countable := h327
    exact (inferInstance))
theorem fact188 : LindelofSpace ℕ :=
  propLogic2 _ _ fact187 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact189 : ¬(CountablyCompactSpace ℕ) :=
  propLogic14 _ _ _ fact188 fact181 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact190 : TopologyByExample.FullyT4Space ℕ :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact191 : TopologyByExample.CountablyParacompactSpace ℕ :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (ℕ)))
theorem fact192 : TopologyByExample.CountablyMetacompactSpace ℕ :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℕ)))
theorem fact193 : ExtremallyDisconnected ℕ :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
theorem fact194 : T0Space ℕ :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact195 : TopologyByExample.FunctionallyHausdorffSpace ℕ :=
  propLogic3 _ _ _ fact185 fact194 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (ℕ)))
theorem fact196 : ¬(PreirreducibleSpace ℕ) :=
  propLogic9 _ _ _ fact191 fact189 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (ℕ)))
theorem fact197 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact198 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact199 : LocallyPathConnectedSpace ℕ :=
  propLogic2 _ _ fact197 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact200 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact201 : NormalSpace ℕ :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact202 : ParacompactSpace ℕ :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact203 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic1 _ _ fact186 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact204 : RegularSpace ℕ :=
  propLogic2 _ _ fact185 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact205 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic1 _ _ fact186 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
theorem fact206 : T2Space ℕ :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact207 : T1Space ℕ :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact208 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact209 : TotallySeparatedSpace ℕ :=
  propLogic5 _ _ _ fact208 fact194 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact210 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact211 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic4 _ _ _ fact187 fact207 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact212 : ¬(TopologyByExample.UltraconnectedSpace ℕ) :=
  propLogic10 _ _ _ fact197 fact180 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (ℕ)))
theorem fact213 : T25Space ℕ :=
  propLogic30 _ _ _ fact194 fact204 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact214 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
theorem fact215 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
theorem fact216 : T25Space TopologyByExample.HalfDisc :=
  propLogic2 _ _ fact215 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
theorem fact217 : T2Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
theorem fact218 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
theorem fact219 : TopologyByExample.ArcConnectedSpace TopologyByExample.HalfDisc :=
  propLogic6 _ _ _ fact217 fact218 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact220 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
theorem fact221 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact220 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
theorem fact222 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic15 _ _ _ fact218 fact221 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact223 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
theorem fact224 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ fact220 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
theorem fact225 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ fact224 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
theorem fact226 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
theorem fact227 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ fact226 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
theorem fact228 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ fact227 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact229 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ fact228 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
theorem fact230 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
theorem fact231 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic74 _ _ _ fact230 fact223 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
theorem fact232 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ fact231 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
theorem fact233 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ fact227 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact234 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact235 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.countablyMetacompactSpace
theorem fact236 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HalfDisc) :=
  propLogic74 _ _ _ fact230 fact223 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
theorem fact237 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic7 _ _ fact228 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
theorem fact238 : T1Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition239 : Nonempty TopologyByExample.HalfDisc := by
  have h417 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h417
theorem fact240 : TopologyByExample.HasClosedPoint TopologyByExample.HalfDisc :=
  have _h418 : Nonempty TopologyByExample.HalfDisc := condition239
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HalfDisc)))
theorem fact241 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.locallyArcConnectedSpace
theorem fact242 : LocallyPathConnectedSpace TopologyByExample.HalfDisc :=
  propLogic2 _ _ fact241 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact243 : LocallyConnectedSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact244 : ¬(ParacompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact236 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HalfDisc)))
theorem fact245 : ¬(PerfectlyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact236 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HalfDisc)))
theorem fact246 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HalfDisc) :=
  propLogic11 _ _ _ fact218 fact221 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact247 : T0Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
theorem fact248 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic12 _ _ _ fact234 fact237 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
theorem fact249 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic10 _ _ _ fact242 fact237 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
theorem fact250 : ¬(TotallySeparatedSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HalfDisc)))
theorem fact251 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact252 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.totallyPathDisconnectedSpace
theorem fact253 : ¬(Subsingleton TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_subsingleton
theorem fact254 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic13 _ _ _ fact252 fact253 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact255 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic7 _ _ fact254 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact256 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
theorem fact257 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact256 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact258 : ¬(CountablyCompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic7 _ _ fact257 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact259 : ¬(CompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic7 _ _ fact258 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact260 : LocallyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.locallyConnectedSpace
theorem fact261 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.stronglyConnectedSpace
theorem fact262 : PreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact263 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic11 _ _ _ fact262 fact254 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact264 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic15 _ _ _ fact260 fact263 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact265 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact254 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact266 : ¬(NormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic15 _ _ _ fact261 fact265 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact267 : ¬(CompletelyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic7 _ _ fact266 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact268 : T1Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact252 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact269 : T0Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact268 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact270 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic27 _ _ _ fact261 fact253 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact271 : ¬(CompletelyRegularSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic53 _ _ _ fact269 fact270 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact272 : ¬(DiscreteTopology TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic69 _ _ _ fact262 fact253 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition273 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := by
  have h473 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := inferInstance
  exact h473
theorem fact274 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTPDRudinBernstein.Space :=
  have _h474 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := condition273
  propLogic0 _ _ fact268 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact275 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic15 _ _ _ fact260 fact254 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact276 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic7 _ _ fact263 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact277 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact257 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact278 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic7 _ _ fact277 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact279 : ¬(ParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact257 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact280 : RegularSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.regularSpace
theorem fact281 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic12 _ _ _ fact262 fact253 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact282 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic15 _ _ _ fact268 fact281 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact283 : T25Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic30 _ _ _ fact269 fact280 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact284 : T2Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact283 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact285 : ¬(TotallySeparatedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact270 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact286 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic35 _ _ _ fact269 fact285 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact287 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact288 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition289 : Nonempty TopologyByExample.IntegerBroom := by
  have h500 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h500
theorem fact290 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h501 : Nonempty TopologyByExample.IntegerBroom := condition289
  propLogic3 _ _ _ fact287 fact288 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact291 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic18 _ _ fact290 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact292 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic115 _ _ _ fact290 fact287 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact293 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact294 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic140 _ _ _ fact290 fact293 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact295 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact296 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact295 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact297 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact296 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact298 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic140 _ _ _ fact290 fact297 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact299 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact300 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact301 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact302 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic115 _ _ _ fact290 fact301 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact303 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact304 : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact303 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact305 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact304 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact306 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic115 _ _ _ fact290 fact305 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact307 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact308 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic130 _ _ _ fact290 fact307 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact309 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic128 _ _ _ fact290 fact296 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact310 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic32 _ _ _ fact308 fact309 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact311 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact312 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic7 _ _ fact311 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact313 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic19 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact314 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact291 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact315 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact316 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic128 _ _ _ fact290 fact315 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact317 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact318 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic130 _ _ _ fact290 fact317 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact319 : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact320 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic130 _ _ _ fact290 fact319 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact321 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic47 _ _ fact290 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.IntegerBroom)))
theorem fact322 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact321 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact323 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact324 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact323 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact325 : T2Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact324 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact326 : T1Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact325 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition327 : Nonempty TopologyByExample.WarsawCircle := by
  have h566 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h566
theorem fact328 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h567 : Nonempty TopologyByExample.WarsawCircle := condition327
  propLogic0 _ _ fact326 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact329 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic18 _ _ fact328 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact330 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact331 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic115 _ _ _ fact328 fact330 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact332 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact324 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact333 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact332 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact334 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic115 _ _ _ fact328 fact333 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact335 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact324 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact336 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact330 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact337 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic8 _ _ _ fact335 fact336 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact338 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic115 _ _ _ fact328 fact337 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact339 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact340 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact339 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact341 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic115 _ _ _ fact328 fact340 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact342 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact330 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact343 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact342 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact344 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact343 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact345 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic115 _ _ _ fact328 fact344 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact346 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic47 _ _ fact328 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact347 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact346 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact348 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact347 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact349 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact348 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact350 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic7 _ _ fact349 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact351 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact352 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact353 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic128 _ _ _ fact328 fact352 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact354 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ _ fact330 fact325 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact355 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic130 _ _ _ fact328 fact354 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact356 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact330 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact357 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic130 _ _ _ fact328 fact356 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact358 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic130 _ _ _ fact328 fact335 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact359 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic19 _ («conditional_rule.wedge-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact360 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact361 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h630 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h629 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact360 h630
    exact h629
theorem fact362 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition363 : Nonempty TopologyByExample.OpenLongRay := by
  have h632 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h632
theorem fact364 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h633 : Nonempty TopologyByExample.OpenLongRay := condition363
  propLogic0 _ _ fact362 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact365 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic26 _ _ fact364 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact366 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact367 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h639 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h638 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact366 h639
    exact h638
theorem fact368 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact367 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition369 : Nonempty TopologyByExample.LongLine := by
  have h641 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h641
theorem fact370 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h642 : Nonempty TopologyByExample.LongLine := condition369
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact371 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact372 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact373 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogic6 _ _ _ fact367 fact372 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact374 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic100 _ _ _ _ _ fact365 fact370 fact371 fact373 («conditional_rule.wedge-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact375 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic46 _ _ _ fact359 fact374 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact376 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic18 _ _ fact359 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact377 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact378 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic97 _ _ _ _ _ fact365 fact370 fact377 («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact379 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic43 _ _ _ fact359 fact378 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact380 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact381 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact382 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact381 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact383 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact382 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact384 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic98 _ _ _ _ _ fact365 fact370 fact380 fact383 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact385 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact359 fact384 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact386 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact387 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic99 _ _ _ _ _ fact365 fact370 fact386 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact388 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic45 _ _ _ fact359 fact387 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact389 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic15 _ _ _ fact385 fact388 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact390 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h672 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h671 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact360 h672
    exact h671
theorem fact391 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact392 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ _ _ fact390 fact361 fact391 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact393 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h675 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h674 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact366 h675
    exact h674
theorem fact394 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic100 _ _ _ _ _ fact365 fact370 fact392 fact393 («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact395 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic46 _ _ _ fact359 fact394 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact396 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact397 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact396 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact398 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact399 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact398 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact400 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic24 _ _ _ fact397 fact399 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact401 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact372 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact402 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic100 _ _ _ _ _ fact365 fact370 fact400 fact401 («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact403 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic46 _ _ _ fact359 fact402 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact404 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic19 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact405 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact404 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact406 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact405 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact407 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact406 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact408 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact409 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact408 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact410 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact411 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact410 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact412 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic100 _ _ _ _ _ fact365 fact370 fact407 fact411 («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact413 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic46 _ _ _ fact359 fact412 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact414 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic47 _ _ fact359 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact415 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact414 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact416 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic47 _ _ fact359 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact417 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact416 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact418 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact417 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact419 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact418 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact420 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact419 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact421 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact376 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact422 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic47 _ _ fact359 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact423 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact424 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic21 _ _ fact423 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact425 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic99 _ _ _ _ _ fact365 fact370 fact424 («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact426 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic45 _ _ _ fact359 fact425 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact427 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact426 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact428 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic23 _ _ _ _ fact361 fact391 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact429 : NormalSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact430 : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic98 _ _ _ _ _ fact365 fact370 fact428 fact429 («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact431 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact359 fact430 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact432 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact409 fact377 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact433 : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic101 _ _ _ _ _ fact365 fact370 fact432 («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact434 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic45 _ _ _ fact359 fact433 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact435 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact371 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact436 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic98 _ _ _ _ _ fact365 fact370 fact435 fact372 («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact437 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact359 fact436 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact438 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact416 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact439 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic47 _ _ fact359 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact440 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic47 _ _ fact359 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact441 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact440 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact442 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact441 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact443 : TopologyByExample.ArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_arc
theorem fact444 : Cardinal.mk (WithTopology (ℝ) ⊤) = Cardinal.continuum := TopologyByExample.IndiscreteCardinality.real_continuum
theorem fact445 : ¬(Cardinal.mk (WithTopology (ℝ) ⊤) < Cardinal.continuum) :=
  propLogic42 _ _ fact444 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (WithTopology (ℝ) ⊤)) (h1 := h1))
theorem fact446 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact447 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact448 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact447 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact449 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h774 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h774
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h774
    exact (not_subsingleton X))
theorem fact450 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic12 _ _ _ fact448 fact449 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact451 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic7 _ _ fact450 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact452 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic7 _ _ fact451 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (WithTopology (ℝ) ⊤)))
theorem fact453 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact447 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact454 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact453 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact455 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact447 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact456 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact455 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact457 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact447 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact458 : ¬(Countable (WithTopology (ℝ) ⊤)) := TopologyByExample.IndiscreteCardinality.real_not_countable
theorem fact459 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact453 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact460 : TopologyByExample.CountablyMetacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact459 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact461 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic15 _ _ _ fact447 fact449 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact462 : TopologyByExample.StronglyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact463 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology (ℝ) ⊤)) :=
  propLogic27 _ _ _ fact462 fact449 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact464 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact465 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact464 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact466 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact465 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact467 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact447 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact468 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact467 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact469 : ParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact446 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact470 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact443 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact471 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact456 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact472 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact473 : ¬(TopologyByExample.ScatteredSpace (WithTopology (ℝ) ⊤)) :=
  propLogic14 _ _ _ fact472 fact458 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact474 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic12 _ _ _ fact447 fact449 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact475 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact474 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact476 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic12 _ _ _ fact457 fact461 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact477 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic10 _ _ _ fact465 fact461 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact478 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact450 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact479 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact450 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact480 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic18 _ _ fact365 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact481 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic18 _ _ fact365 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact482 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact365 fact380 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact483 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic45 _ _ _ fact365 fact386 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact484 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic15 _ _ _ fact482 fact483 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact485 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46 _ _ _ fact365 fact392 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact486 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic23 _ _ _ _ fact361 fact391 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact487 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46 _ _ _ fact365 fact486 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact488 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46 _ _ _ fact365 fact400 («conditional_rule.indiscrete-tail-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact489 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46 _ _ _ fact365 fact407 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact490 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic47 _ _ fact365 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact491 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact490 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact492 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact365 fact435 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact493 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic10 _ _ _ fact492 fact480 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact494 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact493 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact495 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact494 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact496 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic19 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact497 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact481 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact498 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic47 _ _ fact365 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact499 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic45 _ _ _ fact365 fact424 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact500 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact499 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact501 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact365 fact428 («conditional_rule.indiscrete-tail-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact502 : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact404 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact503 : ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact365 fact502 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact504 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic23 _ _ _ _ fact361 fact391 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact505 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact365 fact504 («conditional_rule.indiscrete-tail-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact506 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic47 _ _ fact365 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact507 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact506 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact508 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic47 _ _ fact365 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact509 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact506 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact510 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic47 _ _ fact365 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact511 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact510 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact512 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact493 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact513 : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.t25Space
theorem fact514 : T2Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact513 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact515 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
theorem fact516 : PreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact515 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact517 : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
theorem fact518 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic4 _ _ _ fact516 fact517 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact519 : TopologyByExample.ArcConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic6 _ _ _ fact514 fact518 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact520 : T1Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact514 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition521 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := by
  have h904 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
  exact h904
theorem fact522 : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittCorkscrew.Space :=
  have _h905 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := condition521
  propLogic0 _ _ fact520 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact523 : LocallyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact517 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact524 : T0Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact520 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact525 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact526 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact527 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact528 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact527 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact529 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic15 _ _ _ fact526 fact528 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact530 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact531 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic7 _ _ fact530 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact532 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic7 _ _ fact531 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact533 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact534 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact535 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact536 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ _ fact534 fact535 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact537 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact530 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact538 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic15 _ _ _ fact536 fact537 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact539 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic9 _ _ _ fact533 fact538 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact540 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic7 _ _ fact539 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact541 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic7 _ _ fact540 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact542 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic7 _ _ fact538 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact543 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact526 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact544 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyLine) :=
  propLogic27 _ _ _ fact536 fact528 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact545 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic53 _ _ _ fact543 fact544 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KhalimskyLine)))
theorem fact546 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact533 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact547 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact546 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact548 : ¬(DiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic69 _ _ _ fact534 fact528 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact549 : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.hasClosedPoint
theorem fact550 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact527 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact551 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic7 _ _ fact537 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact552 : LindelofSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact535 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KhalimskyLine)))
theorem fact553 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic32 _ _ _ fact526 fact548 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact554 : LocallyPathConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact525 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact555 : LocallyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact554 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact556 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ _ fact534 fact554 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact557 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact542 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact558 : ¬(RegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic35 _ _ _ fact552 fact538 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact559 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ _ fact534 fact528 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact560 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic11 _ _ _ fact526 fact559 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact561 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic10 _ _ _ fact554 fact548 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact562 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact559 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact563 : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact539 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact564 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ _ fact534 fact551 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact565 : ¬(AlexandrovDiscrete TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_alexandrovDiscrete
theorem fact566 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_biconnectedSpace
theorem fact567 : CompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.CompactParacompactProfiles.khalimskyOmegaOne_compactSpace
theorem fact568 : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
theorem fact569 : PreconnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
theorem fact570 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
theorem fact571 : ¬(LocallyPathConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic11 _ _ _ fact569 fact570 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact572 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic15 _ _ _ fact568 fact571 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact573 : ¬(NormalSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_normalSpace
theorem fact574 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact573 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact575 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.scatteredSpace
theorem fact576 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic80 _ _ _ _ fact567 fact569 fact575 (fun _ _ _ ↦ «conditional_rule.compact-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact577 : ¬(IndiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact570 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact578 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic13 _ _ _ fact576 fact577 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact579 : CountablyCompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.countablyCompactSpace
theorem fact580 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic2 _ _ fact579 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact581 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic0 _ _ fact580 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact582 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic9 _ _ _ fact568 fact565 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact583 : ¬(DiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact582 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact584 : ¬(Subsingleton TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact566 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact585 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic27 _ _ _ fact576 fact584 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact586 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact571 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact587 : ¬(T2Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic12 _ _ _ fact567 fact573 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact588 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact587 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact589 : ParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic2 _ _ fact567 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact590 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact574 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact591 : ¬(RegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic9 _ _ _ fact589 fact573 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact592 : T0Space TopologyByExample.KhalimskyOmegaOne :=
  propLogic2 _ _ fact575 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact593 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_totallyPathDisconnectedSpace
theorem fact594 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact593 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact595 : ¬(T1Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic11 _ _ _ fact575 fact594 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact596 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact587 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact597 : ¬(T25Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact587 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact598 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact599 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1024 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1023 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact598 h1024
    exact h1023
theorem fact600 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact599 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact601 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1029 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h1028 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact598 h1029
    exact h1028
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact602 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1030 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h1027 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact601 h1030
    exact h1027
theorem fact603 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact599 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact604 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact602 fact603 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact605 : BaireSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact600 fact604 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact606 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact607 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact606 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact608 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact609 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact610 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact609 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact611 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic61 _ _ _ _ fact607 fact608 fact610 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact612 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1042 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h1041 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact601 h1042
    exact h1041
theorem fact613 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact604 fact603 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact614 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact615 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact600 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact616 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact615 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact617 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact609 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact618 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic12 _ _ _ fact599 fact617 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact619 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic7 _ _ fact618 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact620 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact621 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact607 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact622 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ _ fact613 fact621 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition623 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h1060 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h1060
theorem fact624 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h1061 : Nonempty TopologyByExample.LexicographicHilbertCube := condition623
  propLogic0 _ _ fact607 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact625 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact611 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact626 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact611 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact627 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic66 _ _ _ _ fact614 fact607 fact626 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact628 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact609 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact629 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact599 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact630 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact629 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact631 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact612 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact632 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ _ fact630 fact628 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact633 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic12 _ _ _ fact614 fact619 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact634 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic30 _ _ _ fact621 fact604 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact635 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NaturalsContinuumPower := TopologyByExample.natPower_admitsTopologicalGroupStructure
theorem fact636 : ∃ s : Set TopologyByExample.NaturalsContinuumPower, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.NaturalsContinuumPower.closedDiscreteContinuum
theorem fact637 : ¬(FirstCountableTopology TopologyByExample.NaturalsContinuumPower) := TopologyByExample.NaturalsContinuumPower.not_firstCountableTopology
theorem fact638 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic1 _ _ fact637 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact639 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic7 _ _ fact638 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact640 : TopologicalSpace.SeparableSpace TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.separableSpace
theorem fact641 : ¬(NormalSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic74 _ _ _ fact640 fact636 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.NaturalsContinuumPower)) (h2 := h2))
theorem fact642 : ¬(CompletelyNormalSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic7 _ _ fact641 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact643 : ZeroDimensionalSpace TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.zeroDimensionalSpace
theorem fact644 : CompletelyRegularSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact643 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact645 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.NaturalsContinuumPower) := TopologyByExample.NaturalsPowerMetacompact.not_countablyMetacompactContinuum
theorem fact646 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic1 _ _ fact645 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact647 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NaturalsContinuumPower) := TopologyByExample.NaturalsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact648 : ¬(DiscreteTopology TopologyByExample.NaturalsContinuumPower) :=
  propLogic7 _ _ fact647 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact649 : T2Space TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.t2Space
theorem fact650 : T1Space TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact649 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact651 : T0Space TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact650 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact652 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic3 _ _ _ fact644 fact651 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.NaturalsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact653 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NaturalsContinuumPower) := by
  intro h
  exact TopologyByExample.NaturalsContinuumPower.no_isolated_point h.exists_isOpen_singleton
theorem fact654 : ¬(ParacompactSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic1 _ _ fact646 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact655 : ¬(PerfectlyNormalSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic1 _ _ fact646 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact656 : RegularSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic2 _ _ fact644 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact657 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic60 _ _ _ fact653 fact635 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (TopologyByExample.NaturalsContinuumPower)) (h2 := h2))
theorem fact658 : TotallySeparatedSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic5 _ _ _ fact643 fact651 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact659 : TotallyDisconnectedSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact658 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact660 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic2 _ _ fact659 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact661 : T25Space TopologyByExample.NaturalsContinuumPower :=
  propLogic30 _ _ _ fact651 fact656 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact662 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_biconnectedSpace
theorem fact663 : ¬(CompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_compactSpace
theorem fact664 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_completelyNormalSpace
theorem fact665 : ¬(RegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_regularSpace
theorem fact666 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic7 _ _ fact665 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact667 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.ultraconnectedSpace
theorem fact668 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact667 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact669 : PreconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact668 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact670 : CountablyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.countablyCompactSpace
theorem fact671 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic2 _ _ fact670 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact672 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact671 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact673 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.locallyConnectedSpace
theorem fact674 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_locallyPathConnectedSpace
theorem fact675 : NormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact667 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact676 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic10 _ _ _ fact670 fact663 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact677 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact664 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact678 : ¬(T0Space TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_t0Space
theorem fact679 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic7 _ _ fact678 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact680 : ¬(T1Space TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact678 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact681 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact680 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact682 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_biconnectedSpace
theorem fact683 : ¬(CompactSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_compactSpace
theorem fact684 : CountablyCompactSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.countablyCompactSpace
theorem fact685 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic10 _ _ _ fact684 fact683 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact686 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic7 _ _ fact685 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact687 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic7 _ _ fact686 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact688 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.ultraconnectedSpace
theorem fact689 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact688 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact690 : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact683 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact691 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic13 _ _ _ fact689 fact690 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact692 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact688 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact693 : PreconnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact692 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact694 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic2 _ _ fact684 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact695 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact694 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact696 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_locallyConnectedSpace
theorem fact697 : ¬(DiscreteTopology TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic7 _ _ fact696 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact698 : ¬(Subsingleton TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact682 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact699 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic27 _ _ _ fact689 fact698 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact700 : ¬(TopologyByExample.HasClosedPoint TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic14 _ _ _ fact688 fact683 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact701 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact696 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact702 : ¬(R0Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic14 _ _ _ fact688 fact690 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact703 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic7 _ _ fact702 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact704 : ¬(RegularSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact702 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact705 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.scatteredSpace
theorem fact706 : T0Space TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition707 : Nonempty TopologyByExample.OmegaOneTailOmegaOne := by
  have h1178 : Nonempty TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.nonempty
  exact h1178
theorem fact708 : ¬(T1Space TopologyByExample.OmegaOneTailOmegaOne) :=
  have _h1179 : Nonempty TopologyByExample.OmegaOneTailOmegaOne := condition707
  propLogic1 _ _ fact700 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact709 : ¬(T2Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact708 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact710 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact708 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact711 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic35 _ _ _ fact692 fact698 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact712 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact699 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact713 : ¬(T25Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact709 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact714 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact691 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact715 : CompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic19 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact716 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact717 : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact716 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact718 : ¬(PerfectlyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic21 _ _ fact717 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact719 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic7 _ _ fact718 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact720 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic7 _ _ fact719 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact721 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact722 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic35 _ _ _ fact721 fact716 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact723 : ¬(CompletelyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic21 _ _ fact722 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact724 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact725 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact726 : CompletelyRegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic23 _ _ _ _ fact724 fact725 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact727 : TopologicalSpace.SeparableSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact728 : ∀ S : Set (Set TopologyByExample.MADPsiSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact727 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MADPsiSpace)))
theorem fact729 : ∀ S : Set (Set (OnePoint (TopologyByExample.MADPsiSpace))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic20 _ _ fact728 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.MADPsiSpace)))
theorem fact730 : CountablyCompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic2 _ _ fact715 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact731 : TopologyByExample.CountablyParacompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic2 _ _ fact730 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact732 : TopologyByExample.CountablyMetacompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic0 _ _ fact731 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact733 : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyCompactSpace
theorem fact734 : ¬(CompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact733 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact735 : ¬(DiscreteTopology (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic25 _ _ fact734 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact736 : FirstCountableTopology TopologyByExample.MADPsiSpace := inferInstance
theorem fact737 : FrechetUrysohnSpace TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact736 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact738 : SequentialSpace TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact737 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.MADPsiSpace)))
theorem fact739 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact716 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact740 : ¬(DiscreteTopology TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact739 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MADPsiSpace)))
theorem fact741 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MADPsiSpace) :=
  propLogic9 _ _ _ fact738 fact740 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact742 : ¬(ExtremallyDisconnected TopologyByExample.MADPsiSpace) :=
  propLogic53 _ _ _ fact724 fact741 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact743 : ¬(ExtremallyDisconnected (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic21 _ _ fact742 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact744 : ¬(TopologyByExample.FSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic83 _ _ _ _ fact726 fact729 fact743 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (h3 := h3))
theorem fact745 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact746 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact745 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact747 : T0Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic20 _ _ fact746 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact748 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic3 _ _ _ fact726 fact747 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact749 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact750 : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic53 _ _ _ fact749 fact717 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact751 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact750 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact752 : ¬(LocallyPathConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic21 _ _ fact751 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact753 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic7 _ _ fact752 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact754 : ¬(LocallyConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic21 _ _ fact750 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact755 : NormalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic23 _ _ _ _ fact724 fact725 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact756 : RegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic23 _ _ _ _ fact724 fact725 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact757 : TopologyByExample.ScatteredSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic20 _ _ fact745 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.MADPsiSpace)))
theorem fact758 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic1 _ _ fact744 (fun _ ↦ «conditional_rule.strongly-connected-implies-f-space» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact759 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ fact724 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact760 : T1Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic20 _ _ fact759 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact761 : T2Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic28 _ _ _ fact724 fact725 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.MADPsiSpace)))
theorem fact762 : TotallyDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic4 _ _ _ fact757 fact760 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact763 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic2 _ _ fact762 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact764 : ZeroDimensionalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic124 _ _ _ fact749 fact725 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact765 : TotallySeparatedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic5 _ _ _ fact764 fact747 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact766 : T25Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic31 _ _ _ fact724 fact725 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact767 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.arcConnectedSpace
theorem fact768 : CompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic19 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact769 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact770 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact771 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact770 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact772 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact773 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic7 _ _ fact772 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact774 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic10 _ _ _ fact771 fact773 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact775 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic15 _ _ _ fact769 fact774 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact776 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic21 _ _ fact775 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact777 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact778 : PreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic0 _ _ fact777 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact779 : CountablyCompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact768 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact780 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact779 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact781 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic0 _ _ fact780 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact782 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact783 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact782 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition784 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h1303 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h1303
theorem fact785 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h1304 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition784
  propLogic0 _ _ fact783 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact786 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic112 _ _ fact785 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact787 : LocallyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact788 : ¬(LocallyPathConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic25 _ _ fact772 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact789 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic13 _ _ _ fact769 fact773 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact790 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic9 _ _ _ fact770 fact789 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact791 : ¬(NormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic109 _ _ _ _ fact783 fact790 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact792 : ParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact768 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact793 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact767 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact794 : ¬(RegularSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic109 _ _ _ _ fact783 fact790 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact795 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.arcConnectedSpace
theorem fact796 : CompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic19 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact797 : ¬(T2Space TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_t2Space
theorem fact798 : ¬(T2Space TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic148 _ _ _ fact797 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact799 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic7 _ _ fact798 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact800 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic7 _ _ fact799 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact801 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
theorem fact802 : T1Space TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition803 : Nonempty TopologyByExample.HewittStarDoubledCircle := by
  have h1333 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  exact h1333
theorem fact804 : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarDoubledCircle :=
  have _h1334 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition803
  propLogic0 _ _ fact802 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact805 : ¬(ParacompactSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
theorem fact806 : ¬(CompactSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic7 _ _ fact805 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact807 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic10 _ _ _ fact804 fact806 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact808 : ¬(NormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic15 _ _ _ fact801 fact807 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact809 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic21 _ _ fact808 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact810 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.arcConnectedSpace
theorem fact811 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact812 : ¬(IndiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic69 _ _ _ fact810 fact811 (fun _ _ ↦ «conditional_rule.indiscrete-arc-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact813 : ¬(CompletelyRegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic13 _ _ _ fact801 fact812 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact814 : ¬(CompletelyRegularSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact813 («conditional_rule.one-point-compactification-completely-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact815 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.stronglyConnectedSpace
theorem fact816 : PreconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic0 _ _ fact815 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact817 : CountablyCompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2 _ _ fact796 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact818 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2 _ _ fact817 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact819 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic0 _ _ fact818 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact820 : ¬(DiscreteTopology TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact806 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact821 : ¬(T25Space TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic148 _ _ _ fact797 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact822 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic7 _ _ fact821 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact823 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic112 _ _ fact804 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact824 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) := TopologyByExample.OpcHewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact825 : LocallyPathConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact826 : LocallyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic0 _ _ fact825 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact827 : ¬(NormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic149 _ _ _ _ fact802 fact797 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact828 : ParacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2 _ _ fact796 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact829 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2 _ _ fact795 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact830 : ¬(CompletelyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic7 _ _ fact808 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact831 : ¬(PerfectlyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact830 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact832 : ¬(PerfectlyNormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact831 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact833 : T0Space TopologyByExample.HewittStarDoubledCircle :=
  propLogic0 _ _ fact802 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact834 : ¬(T25Space TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact797 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact835 : ¬(RegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic27 _ _ _ fact833 fact834 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact836 : ¬(RegularSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact835 («conditional_rule.one-point-compactification-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact837 : PreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic0 _ _ fact801 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact838 : ¬(DiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic7 _ _ fact811 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact839 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic12 _ _ _ fact837 fact838 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact840 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic15 _ _ _ fact802 fact839 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact841 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic39 _ _ fact840 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact842 : T0Space TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic82 _ _ fact833 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact843 : T1Space TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic82 _ _ fact802 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact844 : ¬(TotallyDisconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact839 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact845 : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact846 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic10 _ _ _ fact845 fact838 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact847 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact846 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact848 : ¬(TotallySeparatedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact797 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact849 : ¬(TotallySeparatedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact848 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact850 : ¬(ZeroDimensionalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic35 _ _ _ fact833 fact848 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact851 : ¬(ZeroDimensionalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact850 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact852 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact853 : TopologyByExample.ArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic2 _ _ fact852 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact854 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact855 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact854 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact856 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact855 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact857 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic39 _ _ fact856 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact858 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic54 _ _ _ fact853 fact857 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact859 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact860 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact861 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact862 : TopologyByExample.LocallyArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic37 _ _ _ fact852 fact861 («conditional_rule.countable-power-arc-connected-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact863 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic56 _ _ _ fact862 fact858 («conditional_rule.open-extension-locally-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact864 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact865 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact864 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact866 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact852 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact867 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ fact866 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact868 : LocallyConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic38 _ _ _ fact865 fact867 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact869 : LocallyConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic20 _ _ fact868 («conditional_rule.open-extension-locally-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact870 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact861 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact871 : LocallyPathConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic31 _ _ _ fact870 fact866 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact872 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic20 _ _ fact871 («conditional_rule.open-extension-locally-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact873 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact874 : ¬(T0Space (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic39 _ _ fact854 («conditional_rule.countable-power-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact875 : ¬(T0Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogic17 _ _ fact874 («conditional_rule.open-extension-t0» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact876 : ¬(T1Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogic1 _ _ fact875 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))))
theorem fact877 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact878 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact877 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact879 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact880 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact879 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact881 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact880 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact882 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact881 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact883 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic32 _ _ _ fact878 fact882 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact884 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic39 _ _ fact883 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.IrregularLattice)))
theorem fact885 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact886 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic82 _ _ fact885 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.IrregularLattice)))
theorem fact887 : T0Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact885 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact888 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic82 _ _ fact887 («conditional_rule.open-extension-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact889 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact890 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact891 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact890 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact892 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ _ fact889 fact891 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition893 : Nonempty TopologyByExample.KirchSpace := by
  have h1478 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h1478
theorem fact894 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1479 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic18 _ _ fact892 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact895 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact896 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1484 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact897 : R0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact891 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact898 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact899 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact898 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact900 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact899 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact901 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic32 _ _ _ fact897 fact900 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact902 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact901 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact903 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic39 _ _ fact902 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact904 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1499 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact905 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact906 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem fact907 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic0 _ _ fact906 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))))
theorem fact908 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1508 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact909 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1511 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.KirchSpace)))
theorem fact910 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact911 : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogic0 _ _ fact889 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem fact912 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact913 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
theorem fact914 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1521 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic1 _ _ fact913 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact915 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic69 _ _ _ fact912 fact914 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact916 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic35 _ _ _ fact911 fact915 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact917 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic113 _ _ _ fact916 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact918 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact919 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic82 _ _ fact918 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact920 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic14 _ _ _ fact892 fact915 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact921 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic39 _ _ fact920 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact922 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1533 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact923 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact924 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem fact925 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact926 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1542 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact927 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1545 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact928 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic104 _ _ _ fact913 fact914 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact929 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic39 _ _ fact928 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.KirchSpace)))
theorem fact930 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact931 : T0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact891 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact932 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic82 _ _ fact931 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact933 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1558 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact934 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1561 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KirchSpace)))
theorem fact935 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1564 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact936 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1567 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact937 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1570 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.KirchSpace)))
theorem fact938 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1573 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact939 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1576 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KirchSpace)))
theorem fact940 : TopologyByExample.ArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.arcConnectedSpace
theorem fact941 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.locallyArcConnectedSpace
theorem fact942 : SecondCountableTopology TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instSecondCountableTopology
theorem fact943 : ¬(Countable TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_countable
theorem fact944 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OverlappingInterval) :=
  propLogic14 _ _ _ fact942 fact943 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact945 : ¬(DiscreteTopology TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact944 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.OverlappingInterval)))
theorem fact946 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic53 _ _ _ fact941 fact945 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.OverlappingInterval)))
theorem fact947 : CompactSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instCompactSpace
theorem fact948 : ¬(R0Space TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_r0Space
theorem fact949 : ¬(RegularSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact948 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact950 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact949 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem fact951 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact950 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact952 : PreirreducibleSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instPreirreducibleSpace
theorem fact953 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_ultraconnectedSpace
theorem fact954 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact953 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact955 : ¬(CompletelyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic13 _ _ _ fact952 fact954 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact956 : ¬(CompletelyRegularSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact949 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem fact957 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact940 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact958 : PreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic0 _ _ fact957 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact959 : CountablyCompactSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact947 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact960 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact959 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact961 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic0 _ _ fact960 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact962 : ¬(Finite TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact943 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact963 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact952 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact964 : ¬(Subsingleton TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact962 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.OverlappingInterval)))
theorem fact965 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OverlappingInterval) :=
  propLogic27 _ _ _ fact963 fact964 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OverlappingInterval)))
theorem fact966 : T0Space TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instT0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition967 : Nonempty TopologyByExample.OverlappingInterval := by
  have h1615 : Nonempty TopologyByExample.OverlappingInterval := inferInstance
  exact h1615
theorem fact968 : TopologyByExample.HasClosedPoint TopologyByExample.OverlappingInterval :=
  have _h1616 : Nonempty TopologyByExample.OverlappingInterval := condition967
  propLogic3 _ _ _ fact947 fact966 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OverlappingInterval)))
theorem fact969 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact946 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact970 : LocallyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact952 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact971 : LocallyPathConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact941 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact972 : ¬(NormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic15 _ _ _ fact963 fact953 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact973 : ParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact947 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact974 : ¬(PerfectlyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact948 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact975 : ¬(T1Space TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact948 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact976 : ¬(T2Space TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact975 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact977 : ¬(TotallyDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact975 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact978 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact975 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact979 : ¬(TotallySeparatedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact976 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact980 : ¬(T25Space TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact976 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact981 : ¬(ZeroDimensionalSpace TopologyByExample.OverlappingInterval) :=
  propLogic12 _ _ _ fact970 fact974 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.OverlappingInterval)))
theorem fact982 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact983 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact984 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact985 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact984 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact986 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic15 _ _ _ fact983 fact985 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact987 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact988 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact989 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact990 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact989 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact991 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic7 _ _ fact990 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact992 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic7 _ _ fact991 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact993 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact994 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact993 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact995 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic35 _ _ _ fact994 fact990 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact996 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic7 _ _ fact995 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact997 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact998 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact997 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact999 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact998 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1000 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact988 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1001 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1000 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1002 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1001 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1003 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact1004 : ¬(DiscreteTopology TopologyByExample.PosetTwoZeros) :=
  propLogic69 _ _ _ fact988 fact1003 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1005 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PosetTwoZeros) :=
  propLogic27 _ _ _ fact998 fact985 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1006 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact983 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1007 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1677 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1677
theorem fact1008 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h1678 : Nonempty TopologyByExample.PosetTwoZeros := condition1007
  propLogic3 _ _ _ fact988 fact1006 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1009 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact984 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1010 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact987 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1011 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic32 _ _ _ fact983 fact1004 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1012 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact997 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1013 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact982 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1014 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1015 : ParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact988 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1016 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ _ fact1014 fact998 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1017 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1016 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1018 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic83 _ _ _ _ fact993 fact1014 fact990 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1019 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact1010 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1020 : ¬(TotallyDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ _ fact1012 fact1004 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1021 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic10 _ _ _ fact1013 fact1004 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1022 : ¬(TotallySeparatedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact1019 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1023 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact1019 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1024 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact988 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1025 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic12 _ _ _ fact1012 fact990 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1026 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1027 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1026 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact1028 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact1029 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic7 _ _ fact1028 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact1030 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic7 _ _ fact1029 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact1031 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact382 fact1030 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact1032 : TopologyByExample.ArcConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic150 _ _ _ _ fact1027 fact373 fact1031 («conditional_rule.product-ultraconnected-arc-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1033 : Nonempty (WithTopology Bool ⊤) := by
  have h1725 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1725
  have h1724 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1725
    exact (inferInstance))
  exact h1724
theorem fact1034 : ¬(CompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1726 : Nonempty (WithTopology Bool ⊤) := condition1033
  have _h1727 : Nonempty TopologyByExample.LongLine := condition369
  propLogic77 _ _ _ fact377 («conditional_rule.product-compact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1035 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact1036 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1734 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1734
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1734
    exact (not_subsingleton X))
theorem fact1037 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact1026 fact1036 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1038 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ fact1037 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact1039 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic15 _ _ _ fact1035 fact1038 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact1040 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1738 : Nonempty (WithTopology Bool ⊤) := condition1033
  have _h1739 : Nonempty TopologyByExample.LongLine := condition369
  propLogic78 _ _ _ fact1039 («conditional_rule.product-completely-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1041 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1026 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact1042 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1041 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact1043 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1044 : RegularSpace TopologyByExample.LongLine :=
  propLogic8 _ _ _ fact367 fact1043 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1045 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic8 _ _ _ fact1044 fact1043 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1046 : CompletelyRegularSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact1042 fact1045 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1047 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1026 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact1048 : PreconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact1047 fact401 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1049 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1050 : TopologyByExample.CountablyMetacompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic118 _ _ _ _ _ fact1049 fact411 («conditional_rule.product-countably-metacompact-compact-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1051 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic15 _ _ _ fact1026 fact1036 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1052 : ¬(DiscreteTopology ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1761 : Nonempty TopologyByExample.LongLine := condition369
  propLogic21 _ _ fact1051 («conditional_rule.product-discrete-first-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1053 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1026 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact1054 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1053 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact1055 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic27 _ _ _ fact1054 fact1036 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1056 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1770 : Nonempty (WithTopology Bool ⊤) := condition1033
  have _h1771 : Nonempty TopologyByExample.LongLine := condition369
  propLogic78 _ _ _ fact1055 («conditional_rule.product-functionally-hausdorff» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1057 : Nontrivial TopologyByExample.LongLine := by
  have h1774 : Nontrivial TopologyByExample.LongLine := inferInstance
  exact h1774
theorem fact1058 : TopologyByExample.LocallyArcConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  have _h1775 : Nontrivial TopologyByExample.LongLine := condition1057
  propLogic151 _ _ _ _ fact373 fact381 fact1026 («conditional_rule.product-indiscrete-locally-arc-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1059 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1026 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1060 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1059 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact1061 : LocallyConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact1060 fact383 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1062 : LocallyPathConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact1059 fact382 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1063 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1026 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1064 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic27 _ _ _ fact1035 fact1036 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1065 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact1063 fact1064 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact1066 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ fact1065 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1067 : ¬(TopologicalSpace.MetrizableSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1794 : Nonempty (WithTopology Bool ⊤) := condition1033
  have _h1795 : Nonempty TopologyByExample.LongLine := condition369
  propLogic78 _ _ _ fact1066 («conditional_rule.product-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1068 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1042 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact1069 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1070 : NormalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic119 _ _ _ _ _ _ _ _ _ _ _ fact1049 fact1068 fact1069 fact429 fact410 («conditional_rule.product-normal-compact-regular-second-countable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1071 : ¬(ParacompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1803 : Nonempty (WithTopology Bool ⊤) := condition1033
  propLogic21 _ _ fact432 («conditional_rule.product-paracompact-second-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1072 : TopologyByExample.PathPreconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact1063 fact372 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1073 : ¬(PerfectlyNormalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1808 : Nonempty (WithTopology Bool ⊤) := condition1033
  propLogic21 _ _ fact1028 («conditional_rule.product-perfectly-normal-second-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1074 : RegularSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact1068 fact1044 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1075 : ¬(TopologyByExample.ScatteredSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1813 : Nonempty (WithTopology Bool ⊤) := condition1033
  have _h1814 : Nonempty TopologyByExample.LongLine := condition369
  propLogic78 _ _ _ fact1038 («conditional_rule.product-scattered» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1076 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic7 _ _ fact1028 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact1077 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLine) :=
  propLogic35 _ _ _ fact1045 fact1076 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact1078 : ¬(TopologyByExample.StronglyConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1821 : Nonempty (WithTopology Bool ⊤) := condition1033
  have _h1822 : Nonempty TopologyByExample.LongLine := condition369
  propLogic77 _ _ _ fact1077 («conditional_rule.product-strongly-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1079 : ¬(T0Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1825 : Nonempty (WithTopology Bool ⊤) := condition1033
  have _h1826 : Nonempty TopologyByExample.LongLine := condition369
  propLogic78 _ _ _ fact1037 («conditional_rule.product-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1080 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact1037 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact1081 : ¬(T1Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1831 : Nonempty (WithTopology Bool ⊤) := condition1033
  have _h1832 : Nonempty TopologyByExample.LongLine := condition369
  propLogic78 _ _ _ fact1080 («conditional_rule.product-t1» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1082 : ¬(T2Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1835 : Nonempty (WithTopology Bool ⊤) := condition1033
  have _h1836 : Nonempty TopologyByExample.LongLine := condition369
  propLogic78 _ _ _ fact1065 («conditional_rule.product-t2» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1083 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact1047 fact1051 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact1084 : ¬(TotallyDisconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1841 : Nonempty (WithTopology Bool ⊤) := condition1033
  have _h1842 : Nonempty TopologyByExample.LongLine := condition369
  propLogic78 _ _ _ fact1083 («conditional_rule.product-totally-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1085 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact1059 fact1051 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact1086 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1847 : Nonempty (WithTopology Bool ⊤) := condition1033
  have _h1848 : Nonempty TopologyByExample.LongLine := condition369
  propLogic78 _ _ _ fact1085 («conditional_rule.product-totally-path-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1087 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact1065 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1088 : ¬(TotallySeparatedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1853 : Nonempty (WithTopology Bool ⊤) := condition1033
  have _h1854 : Nonempty TopologyByExample.LongLine := condition369
  propLogic78 _ _ _ fact1087 («conditional_rule.product-totally-separated» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1089 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact1065 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1090 : ¬(T25Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1859 : Nonempty (WithTopology Bool ⊤) := condition1033
  have _h1860 : Nonempty TopologyByExample.LongLine := condition369
  propLogic78 _ _ _ fact1089 («conditional_rule.product-urysohn» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1091 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic12 _ _ _ fact401 fact1076 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact1092 : ¬(ZeroDimensionalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1865 : Nonempty (WithTopology Bool ⊤) := condition1033
  have _h1866 : Nonempty TopologyByExample.LongLine := condition369
  propLogic77 _ _ _ fact1091 («conditional_rule.product-zero-dimensional» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1093 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h1870 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h1870
  have h1871 : Countable ℕ := inferInstance
  let : Countable ℕ := h1871
  have h1872 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h1870
    let h_countable := h1871
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h1870
    let h_countable := h1871
    let h_countable_cofinal := h1872
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1094 : Nonempty (Topology.WithUpper ℕ) := by
  have h1874 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h1875 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h1874
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h1875
  have h1873 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h1874
    let h_nonempty := h1875
    exact (inferInstance))
  exact h1873
theorem fact1095 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have _h1876 : Nonempty (Topology.WithUpper ℕ) := condition1094
  propLogic7 _ _ fact1093 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
theorem fact1096 : CompactSpace (Topology.WithUpper ℕ) :=
  have h1879 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h1879
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1097 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1098 : CompletelyNormalSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1097 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1099 : CountablyCompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1096 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕ)))
theorem fact1100 : ¬(RegularSpace (Topology.WithUpper ℕ)) :=
  propLogic9 _ _ _ fact1099 fact1095 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1101 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕ)) :=
  propLogic7 _ _ fact1100 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕ)))
theorem fact1102 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1097 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1103 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1102 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1104 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1103 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1105 : Countable (Topology.WithUpper ℕ) :=
  have h1896 : Countable ℕ := inferInstance
  let : Countable ℕ := h1896
  (by
    let X := ℕ
    let h_countable := h1896
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1106 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) := TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
theorem fact1107 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1099 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1108 : TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1107 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕ)))
theorem fact1109 : ¬(DiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1106 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Topology.WithUpper ℕ)))
theorem fact1110 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1097 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1111 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1110 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1112 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h1909 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h1909
  (by
    let X := ℕ
    let h_nontrivial := h1909
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1113 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕ)) :=
  propLogic27 _ _ _ fact1111 fact1112 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1114 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1115 : TopologyByExample.HasClosedPoint (Topology.WithUpper ℕ) :=
  have _h1913 : Nonempty (Topology.WithUpper ℕ) := condition1094
  propLogic3 _ _ _ fact1096 fact1114 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpper ℕ)))
theorem fact1116 : NormalSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1098 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1117 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1097 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1118 : LocallyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1117 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1119 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1095 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1120 : ¬(TopologyByExample.HasDispersionPoint (Topology.WithUpper ℕ)) :=
  propLogic132 _ _ _ _ _ fact1114 fact1116 fact1118 fact1119 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (Topology.WithUpper ℕ)))
theorem fact1121 : ¬(IndiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic53 _ _ _ fact1114 fact1112 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1122 : ParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1096 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1123 : ¬(R0Space (Topology.WithUpper ℕ)) :=
  propLogic14 _ _ _ fact1102 fact1121 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (Topology.WithUpper ℕ)))
theorem fact1124 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕ)) :=
  propLogic7 _ _ fact1123 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpper ℕ)))
theorem fact1125 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic10 _ _ _ fact1117 fact1109 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℕ)))
theorem fact1126 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic11 _ _ _ fact1105 fact1125 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1127 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic12 _ _ _ fact1110 fact1112 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1128 : ¬(T25Space (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1127 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpper ℕ)))
theorem fact1129 : TotallySeparatedSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.totallySeparatedSpace
theorem fact1130 : T2Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1129 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SolomonScattered)))
theorem fact1131 : ¬(NormalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_normalSpace
theorem fact1132 : ¬(CompactSpace TopologyByExample.SolomonScattered) :=
  propLogic53 _ _ _ fact1130 fact1131 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1133 : TopologyByExample.ScatteredSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.scatteredSpace
theorem fact1134 : ¬(ZeroDimensionalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
theorem fact1135 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic27 _ _ _ fact1133 fact1134 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact1136 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic7 _ _ fact1135 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.SolomonScattered)))
theorem fact1137 : ¬(CompletelyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic7 _ _ fact1131 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1138 : CompletelyRegularSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.completelyRegularSpace
theorem fact1139 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
theorem fact1140 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1139 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact1141 : ¬(DiscreteTopology TopologyByExample.SolomonScattered) :=
  propLogic7 _ _ fact1134 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact1142 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1129 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.SolomonScattered)))
theorem fact1143 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic32 _ _ _ fact1133 fact1141 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact1144 : TotallyDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1129 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1145 : ¬(LocallyConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic32 _ _ _ fact1144 fact1141 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact1146 : ¬(LocallyPathConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1145 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1147 : ¬(ParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1140 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact1148 : ¬(PerfectlyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1137 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1149 : RegularSpace TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact1138 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SolomonScattered)))
theorem fact1150 : T0Space TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact1133 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SolomonScattered)))
theorem fact1151 : T1Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1130 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SolomonScattered)))
theorem fact1152 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact1144 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1153 : T25Space TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact1129 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.SolomonScattered)))
theorem fact1154 : ¬(T0Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic78 _ _ _ fact1037 («conditional_rule.sum-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1155 : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := (TopologyByExample.KirchSpace)))
theorem fact1156 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h1984 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact1157 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic25 _ _ fact902 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1158 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1159 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic0 _ _ fact1158 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1160 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic2 _ _ fact918 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1161 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic25 _ _ fact920 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1162 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic25 _ _ fact901 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1163 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h1999 : Nonempty TopologyByExample.KirchSpace := condition893
  propLogic16 _ («conditional_rule.uniform-cone-not-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1164 : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic1 _ _ fact1156 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1165 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic35 _ _ _ fact1158 fact1164 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1166 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact1167 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
theorem fact1168 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact352 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1169 : TopologyByExample.SubmetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact324 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact1170 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1169 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.WarsawCircle)))
theorem fact1171 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact1166 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1172 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact352 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1173 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  have _h2017 : Nonempty TopologyByExample.WarsawCircle := condition327
  propLogic12 _ _ _ fact330 fact1167 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact1174 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic34 _ _ _ _ fact1171 fact1172 fact1173 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.WarsawCircle)) (h3 := h3))
theorem fact1175 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact1172 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1176 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact1172 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1177 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h2026 : Nonempty TopologyByExample.WarsawCircle := condition327
  propLogic1 _ _ fact1167 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact1178 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic11 _ _ _ fact1166 fact1177 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1179 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic11 _ _ _ fact354 fact1173 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1180 : T0Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact326 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact1181 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic12 _ _ _ fact340 fact1168 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1182 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic35 _ _ _ fact1171 fact1177 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1183 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact1181 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1184 : T25Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact1170 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.WarsawCircle)))
theorem fact1185 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic12 _ _ _ fact340 fact1175 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1186 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact1187 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1186 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1188 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h2047 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h2047
theorem fact1189 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h2048 : Nonempty TopologyByExample.HewittCondensedRudinArc := condition1188
  propLogic0 _ _ fact1187 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1190 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact1191 : PreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact1190 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact1192 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact1193 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1192 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1194 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact1195 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic15 _ _ _ fact1194 fact772 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1196 : Nontrivial TopologyByExample.HewittCondensedRudinArc := by
  have h2056 : Nontrivial TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h2056
theorem fact1197 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  have _h2057 : Nontrivial TopologyByExample.HewittCondensedRudinArc := condition1196
  propLogic152 _ _ _ _ _ _ fact785 fact1189 fact1191 fact1193 fact1195 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1198 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic126 _ _ _ _ _ fact785 fact1189 fact1191 fact1193 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1199 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact1200 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic153 _ _ _ _ _ fact785 fact1189 fact1199 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1201 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic1 _ _ fact1197 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))))
theorem fact1202 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact1203 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1202 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1204 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic131 _ _ _ _ _ fact785 fact1189 fact1194 fact1203 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1205 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic127 _ _ _ _ _ fact785 fact1189 fact772 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1206 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic4 _ _ _ fact1193 fact1202 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1207 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic131 _ _ _ _ _ fact785 fact1189 fact1190 fact1206 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1208 : RegularSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.regularSpace
theorem fact1209 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic131 _ _ _ _ _ fact785 fact1189 fact770 fact1208 («conditional_rule.wedge-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1210 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic131 _ _ _ _ _ fact785 fact1189 fact769 fact1192 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1211 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact1212 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1211 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1213 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h2083 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h2083
theorem fact1214 : TopologyByExample.HasClosedPoint TopologyByExample.PseudoArcConstruction.Space :=
  have _h2084 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition1213
  propLogic0 _ _ fact1212 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1215 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1216 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h2086 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h2086
theorem fact1217 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  have _h2087 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition1216
  propLogic152 _ _ _ _ _ _ fact624 fact1214 fact614 fact1215 fact625 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1218 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1219 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1218 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1220 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1219 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1221 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic126 _ _ _ _ _ fact624 fact1214 fact612 fact1220 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1222 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1218 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1223 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1224 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1223 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1225 : CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic8 _ _ _ fact1222 fact1224 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1226 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic126 _ _ _ _ _ fact624 fact1214 fact613 fact1225 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1227 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic126 _ _ _ _ _ fact624 fact1214 fact614 fact1215 («conditional_rule.wedge-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1228 : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1218 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1229 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1228 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1230 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic126 _ _ _ _ _ fact624 fact1214 fact622 fact1229 («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1231 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic1 _ _ fact1217 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))))
theorem fact1232 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact1233 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic129 _ _ _ _ _ fact624 fact1214 fact1232 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1234 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1218 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1235 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ _ fact1223 fact1234 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1236 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic131 _ _ _ _ _ fact624 fact1214 fact631 fact1235 («conditional_rule.wedge-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1237 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic131 _ _ _ _ _ fact624 fact1214 fact604 fact1222 («conditional_rule.wedge-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1238 : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1212 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1239 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic131 _ _ _ _ _ fact624 fact1214 fact621 fact1238 («conditional_rule.wedge-t0» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1240 : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic131 _ _ _ _ _ fact624 fact1214 fact607 fact1212 («conditional_rule.wedge-t1» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1241 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic131 _ _ _ _ _ fact624 fact1214 fact602 fact1234 («conditional_rule.wedge-t2» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1242 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic131 _ _ _ _ _ fact624 fact1214 fact606 fact1211 («conditional_rule.wedge-totally-path-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1243 : T25Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1229 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1244 : T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic131 _ _ _ _ _ fact624 fact1214 fact634 fact1243 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared03
