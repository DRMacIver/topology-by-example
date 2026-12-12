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
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CofiniteWithDiscreteTail
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SolomonCovering
public import TopologyByExample.Spaces.SolomonFamilies
public import TopologyByExample.Spaces.SolomonScattered
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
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
public import TopologyByExample.Theorems.CountableDispersionSet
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
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerGroups
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SineCurveArcs
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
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
import TopologyByExample.Theorems.UniformCone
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
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared02
open TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Core
theorem fact0 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact1 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact2 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition3 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h6 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h6
theorem fact4 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h7 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition3
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact5 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic19 _ _ _ fact0 fact4 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact6 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact7 : ¬(BaireSpace TopologyByExample.BernsteinPlane.carrier) :=
  have _h12 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition3
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact8 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact9 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact10 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ fact7 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact11 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact12 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact13 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact14 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact15 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact16 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic9 _ _ _ fact14 fact15 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact17 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact18 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact19 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic9 _ _ _ fact16 fact18 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact20 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact21 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact22 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact23 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact24 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic27 _ _ _ fact23 fact8 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact25 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact24 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact26 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact27 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact28 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h47 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition3
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact29 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact30 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact31 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic115 _ _ _ _ _ fact29 fact16 fact30 fact24 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact32 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ fact9 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact33 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact34 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ _ fact0 fact25 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact35 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact36 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact37 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic47 _ _ _ fact27 fact4 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact38 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic18 _ _ _ fact20 fact25 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact39 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ fact38 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact40 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic7 _ _ fact27 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact41 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic18 _ _ _ fact33 fact8 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact42 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic18 _ _ _ fact20 fact32 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact43 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact44 : ¬(Subsingleton Bool) :=
  have h81 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h81
  (by
    let X := Bool
    let h_nontrivial := h81
    exact (not_subsingleton X))
theorem fact45 : ¬(PreconnectedSpace Bool) :=
  propLogic27 _ _ _ fact43 fact44 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact46 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact47 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic59 _ _ fact46 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact48 : ¬(TopologyByExample.ArcConnectedSpace (ℕ → Bool)) :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℕ → Bool)))
theorem fact49 : Finite Bool :=
  have h89 : Finite Bool := inferInstance
  let : Finite Bool := h89
  (by
    let X := Bool
    let h_finite := h89
    exact (inferInstance))
theorem fact50 : CompactSpace Bool :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact51 : CompactSpace (ℕ → Bool) :=
  propLogic67 _ _ fact50 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact52 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact53 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h93 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h92 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact52 h93
    exact h92
theorem fact54 : ZeroDimensionalSpace Bool :=
  propLogic7 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact55 : CompletelyRegularSpace Bool :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact56 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic67 _ _ fact55 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact57 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic59 _ _ fact45 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact58 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic116 _ _ fact50 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact59 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic7 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact60 : T2Space Bool :=
  propLogic7 _ _ fact59 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact61 : T2Space (ℕ → Bool) :=
  propLogic67 _ _ fact60 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact62 : TopologyByExample.MetacompactSpace (ℕ → Bool) :=
  propLogic9 _ _ _ fact58 fact61 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℕ → Bool)))
theorem fact63 : TopologyByExample.CountablyMetacompactSpace (ℕ → Bool) :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℕ → Bool)))
theorem fact64 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic117 _ _ fact44 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact65 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact66 : SecondCountableTopology Bool :=
  propLogic7 _ _ fact65 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact67 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact68 : FirstCountableTopology (ℕ → Bool) :=
  propLogic67 _ _ fact67 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact69 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic7 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact70 : TotallySeparatedSpace Bool :=
  propLogic118 _ _ _ fact69 fact45 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact71 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
theorem fact72 : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic67 _ _ fact71 («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
theorem fact73 : TopologyByExample.ScatteredSpace Bool :=
  propLogic7 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact74 : T0Space Bool :=
  propLogic7 _ _ fact73 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition75 : Nonempty Bool := by
  have h137 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h137
  have h136 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h137
    exact (inferInstance))
  exact h136
theorem fact76 : TopologyByExample.HasClosedPoint Bool :=
  have _h138 : Nonempty Bool := condition75
  propLogic4 _ _ _ fact50 fact74 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact77 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic57 _ _ fact76 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact78 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic17 _ _ _ fact43 fact44 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact79 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic53 _ _ fact78 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact80 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic119 _ _ _ fact46 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact81 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact82 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic120 _ _ _ fact45 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact83 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic67 _ _ fact59 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact84 : NormalSpace (ℕ → Bool) :=
  propLogic7 _ _ fact53 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact85 : ParacompactSpace (ℕ → Bool) :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact86 : RegularSpace Bool :=
  propLogic7 _ _ fact59 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact87 : RegularSpace (ℕ → Bool) :=
  propLogic67 _ _ fact86 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact88 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic117 _ _ fact44 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact89 : SecondCountableTopology (ℕ → Bool) :=
  propLogic67 _ _ fact66 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact90 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem fact91 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogic59 _ _ fact90 («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
theorem fact92 : T0Space (ℕ → Bool) :=
  propLogic67 _ _ fact74 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact93 : T1Space Bool :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact94 : T1Space (ℕ → Bool) :=
  propLogic67 _ _ fact93 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact95 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact96 : TotallyDisconnectedSpace Bool :=
  propLogic121 _ _ _ _ fact50 fact65 fact95 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact97 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic67 _ _ fact96 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact98 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic7 _ _ fact96 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact99 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic67 _ _ fact98 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact100 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic67 _ _ fact70 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact101 : T25Space Bool :=
  propLogic7 _ _ fact70 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact102 : T25Space (ℕ → Bool) :=
  propLogic67 _ _ fact101 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact103 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic67 _ _ fact54 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact104 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact105 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact106 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic24 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem fact107 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact108 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic54 _ _ fact107 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact109 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact108 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact110 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact111 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact112 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h205 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h204 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact111 h205
    exact h204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact113 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h207 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h206 : T2Space TopologyByExample.LongRay := propLogic7 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact111 h207
    exact h206
theorem fact114 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact115 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic36 _ _ _ _ fact112 fact113 fact114 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact116 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic37 _ _ _ _ fact113 fact114 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact117 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact118 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact119 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact120 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic38 _ _ _ fact117 fact119 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact121 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic7 _ _ fact106 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact122 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic7 _ _ fact121 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact123 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact124 : ¬(DiscreteTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic53 _ _ fact117 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.LongRay)))
theorem fact125 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact126 : T0Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact125 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact127 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic25 _ _ fact126 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact128 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ _ fact116 fact127 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition129 : Nonempty TopologyByExample.LongRay := by
  have h233 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h233
theorem fact130 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h234 : Nonempty TopologyByExample.LongRay := condition129
  propLogic0 _ _ fact125 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact131 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  propLogic35 _ _ fact130 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact132 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic25 _ _ fact125 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact133 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact134 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic7 _ _ fact133 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact135 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact136 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact137 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic16 _ _ _ fact134 fact136 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact138 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic54 _ _ fact137 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact139 : ¬(TopologyByExample.HasDispersionPoint (OnePoint TopologyByExample.LongRay)) :=
  propLogic27 _ _ _ fact132 fact138 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact140 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
theorem fact141 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic55 _ _ _ fact113 fact114 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact142 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic122 _ _ _ _ fact120 fact141 fact105 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact143 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h256 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h255 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic12 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact140 fact120 h256
    exact h255
theorem fact144 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic17 _ _ _ fact120 fact104 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact145 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic37 _ _ _ _ fact113 fact114 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact146 : ParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic7 _ _ fact106 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact147 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic37 _ _ _ _ fact113 fact114 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact148 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic15 _ _ _ fact133 fact136 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact149 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic22 _ _ fact148 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay)))
theorem fact150 : ¬(TopologyByExample.UltraconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic6 _ _ fact104 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact151 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic17 _ _ _ fact145 fact150 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact152 : ¬(Subsingleton (OnePoint TopologyByExample.LongRay)) :=
  propLogic6 _ _ fact124 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact153 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic18 _ _ _ fact119 fact136 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact154 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic54 _ _ fact153 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact155 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic6 _ _ fact153 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact156 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic54 _ _ fact155 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
theorem fact157 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic56 _ _ _ fact113 fact114 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact158 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact159 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic18 _ _ _ fact119 fact158 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact160 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic54 _ _ fact159 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact161 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.arcConnectedSpace
theorem fact162 : ¬(CompactSpace TopologyByExample.CofiniteRealChain) := TopologyByExample.CofiniteRealChain.not_compactSpace
theorem fact163 : ParacompactSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.paracompactSpace
theorem fact164 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.stronglyConnectedSpace
theorem fact165 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact166 : T1Space TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.t1Space
theorem fact167 : ¬(CountablyCompactSpace TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ _ fact163 fact162 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact168 : ¬(∀ s : Set TopologyByExample.CofiniteRealChain, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic5 _ _ _ fact166 fact167 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)) (h2 := h2))
theorem fact169 : ¬(NormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic11 _ _ _ fact165 fact168 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact170 : ¬(T2Space TopologyByExample.CofiniteRealChain) :=
  propLogic15 _ _ _ fact163 fact169 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact171 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact172 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact173 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact169 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact174 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact175 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic81 _ _ _ _ fact165 fact174 fact167 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact176 : PreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact177 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact178 : ¬(IndiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact179 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic18 _ _ _ fact176 fact178 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact180 : ¬(DiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact181 : ¬(Finite TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact182 : ¬(Subsingleton TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact181 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact183 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRealChain) :=
  propLogic27 _ _ _ fact164 fact182 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition184 : Nonempty TopologyByExample.CofiniteRealChain := by
  have h328 : Nonempty TopologyByExample.CofiniteRealChain := inferInstance
  exact h328
theorem fact185 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRealChain :=
  have _h329 : Nonempty TopologyByExample.CofiniteRealChain := condition184
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact186 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic7 _ _ fact161 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact187 : ¬(PreirreducibleSpace TopologyByExample.CofiniteRealChain) :=
  propLogic15 _ _ _ fact174 fact167 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact188 : TopologyByExample.MetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact189 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic16 _ _ _ fact188 fact162 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact190 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteRealChain) :=
  propLogic123 _ _ _ _ fact186 fact187 fact189 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRealChain)) (h3 := h3))
theorem fact191 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.locallyArcConnectedSpace
theorem fact192 : LocallyPathConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic7 _ _ fact191 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact193 : LocallyConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact194 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact195 : ¬(RegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic15 _ _ _ fact163 fact169 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact196 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteRealChain) :=
  propLogic17 _ _ _ fact161 fact182 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact197 : T0Space TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact198 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic18 _ _ _ fact176 fact182 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact199 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic42 _ _ _ fact186 fact182 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact200 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact198 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact201 : ¬(T25Space TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact170 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact202 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.arcConnectedSpace
theorem fact203 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.locallyArcConnectedSpace
theorem fact204 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteWithDiscreteTail) := TopologyByExample.CofiniteWithDiscreteTail.not_countablyMetacompactSpace
theorem fact205 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact204 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact206 : ¬(TopologyByExample.FullyT4Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact205 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact207 : ¬(DiscreteTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact206 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact208 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic2 _ _ _ fact203 fact207 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact209 : ¬(CountablyCompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact210 : ¬(CompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact209 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact211 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact205 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact212 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact213 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact212 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact214 : PreirreducibleSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.preirreducibleSpace
theorem fact215 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic7 _ _ fact214 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact216 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact217 : T1Space TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.t1Space
theorem fact218 : ¬(∀ s : Set TopologyByExample.CofiniteWithDiscreteTail, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic5 _ _ _ fact217 fact209 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)) (h2 := h2))
theorem fact219 : ¬(NormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic11 _ _ _ fact216 fact218 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact220 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact219 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact221 : ¬(IndiscreteTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact222 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic19 _ _ _ fact215 fact221 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact223 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic7 _ _ fact202 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact224 : PreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact225 : ¬(Subsingleton TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact207 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact226 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic27 _ _ _ fact215 fact225 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition227 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := by
  have h402 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := inferInstance
  exact h402
theorem fact228 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteWithDiscreteTail :=
  have _h403 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := condition227
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact229 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact208 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact230 : LocallyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic7 _ _ fact214 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact231 : LocallyPathConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic7 _ _ fact203 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact232 : ¬(ParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact205 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact233 : ¬(RegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic18 _ _ _ fact214 fact221 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact234 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic15 _ _ _ fact203 fact207 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact235 : ¬(T2Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic18 _ _ _ fact214 fact225 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact236 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic18 _ _ _ fact224 fact207 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact237 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic16 _ _ _ fact231 fact207 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact238 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact239 : ¬(T25Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact240 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic18 _ _ _ fact230 fact211 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact241 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
theorem fact242 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact243 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact244 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic7 _ _ fact243 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
theorem fact245 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic7 _ _ fact244 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact246 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact245 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact247 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic7 _ _ fact244 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact248 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact249 : T2Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact248 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
theorem fact250 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic9 _ _ _ fact247 fact249 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact251 : T1Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact249 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
theorem fact252 : R0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact251 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CompleteErdos)))
theorem fact253 : CompletelyRegularSpace TopologyByExample.CompleteErdos :=
  propLogic9 _ _ _ fact250 fact252 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact254 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact248 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact255 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
theorem fact256 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact257 : ¬(PreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic2 _ _ _ fact254 fact256 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact258 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact245 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact259 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact258 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact260 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact248 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.CompleteErdos)))
theorem fact261 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_hasIsolatedPoint
theorem fact262 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic11 _ _ _ fact254 fact256 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact263 : ¬(LocallyPathConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic6 _ _ fact262 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact264 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact263 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact265 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic6 _ _ fact257 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact266 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic7 _ _ fact244 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact267 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdos) :=
  propLogic47 _ _ _ fact244 fact255 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition268 : Nonempty TopologyByExample.CompleteErdos := by
  have h475 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  exact h475
theorem fact269 : ¬(Subsingleton TopologyByExample.CompleteErdos) :=
  have _h476 : Nonempty TopologyByExample.CompleteErdos := condition268
  propLogic6 _ _ fact261 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompleteErdos)))
theorem fact270 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic47 _ _ _ fact260 fact269 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CompleteErdos)))
theorem fact271 : T0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact251 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompleteErdos)))
theorem fact272 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic7 _ _ fact254 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact273 : T25Space TopologyByExample.CompleteErdos :=
  propLogic7 _ _ fact248 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CompleteErdos)))
theorem fact274 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact275 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h489 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h488 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic7 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact43 h489
    exact h488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact276 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h490 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h487 : CompletelyNormalSpace Bool := propLogic0 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact275 h490
    exact h487
theorem fact277 : TopologyByExample.FullyT4Space Bool :=
  propLogic7 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact278 : TopologyByExample.CountablyParacompactSpace Bool :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (Bool)))
theorem fact279 : TopologyByExample.CountablyMetacompactSpace Bool :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Bool)))
theorem fact280 : ExtremallyDisconnected Bool :=
  propLogic7 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Bool)))
theorem fact281 : ¬(PreirreducibleSpace Bool) :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Bool)))
theorem fact282 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic7 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact283 : LocallyConnectedSpace Bool :=
  propLogic7 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact284 : LocallyPathConnectedSpace Bool :=
  propLogic7 _ _ fact282 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact285 : NormalSpace Bool :=
  propLogic7 _ _ fact277 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact286 : ParacompactSpace Bool :=
  propLogic7 _ _ fact59 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (Bool)))
theorem fact287 : ¬(TopologyByExample.UltraconnectedSpace Bool) :=
  propLogic6 _ _ fact46 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Bool)))
theorem fact288 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition289 : Nonempty TopologyByExample.Gao.Space := by
  have h514 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h514
theorem fact290 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h515 : Nonempty TopologyByExample.Gao.Space := condition289
  propLogic1 _ _ fact288 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
theorem fact291 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_biconnected
theorem fact292 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
theorem fact293 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ fact292 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact294 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact293 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact295 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact294 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact296 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
theorem fact297 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic7 _ _ fact296 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact298 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
theorem fact299 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic20 _ _ _ fact297 fact298 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact300 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact298 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact301 : ¬(CompletelyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic19 _ _ _ fact296 fact300 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact302 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic7 _ _ fact296 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact303 : ¬(IndiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact298 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact304 : ¬(CompletelyRegularSpace TopologyByExample.Gao.Space) :=
  propLogic19 _ _ _ fact302 fact303 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Gao.Space)))
theorem fact305 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
theorem fact306 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact305 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact307 : PreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact308 : Countable TopologyByExample.Gao.Space := inferInstance
theorem fact309 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_fullyT4Space
theorem fact310 : ¬(DiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact309 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Gao.Space)))
theorem fact311 : ¬(Subsingleton TopologyByExample.Gao.Space) :=
  propLogic6 _ _ fact291 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Gao.Space)))
theorem fact312 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Gao.Space) :=
  propLogic27 _ _ _ fact302 fact311 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem fact313 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact298 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact314 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ fact292 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact315 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic7 _ _ fact308 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact316 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic15 _ _ _ fact315 fact314 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact317 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact316 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact318 : NormalSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact305 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.Gao.Space)))
theorem fact319 : ¬(ParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ fact293 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact320 : ¬(PerfectlyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ fact293 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact321 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
theorem fact322 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Gao.Space :=
  propLogic7 _ _ fact321 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Gao.Space)))
theorem fact323 : ¬(RegularSpace TopologyByExample.Gao.Space) :=
  propLogic11 _ _ _ fact322 fact293 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact324 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ fact290 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Gao.Space)))
theorem fact325 : T0Space TopologyByExample.Gao.Space := inferInstance
theorem fact326 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic18 _ _ _ fact308 fact314 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact327 : ¬(TotallyDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic15 _ _ _ fact297 fact310 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Gao.Space)))
theorem fact328 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic42 _ _ _ fact306 fact311 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem fact329 : ¬(TotallySeparatedSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ fact316 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact330 : ¬(T25Space TopologyByExample.Gao.Space) :=
  propLogic6 _ _ fact316 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact331 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic18 _ _ _ fact297 fact298 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact332 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.totallyPathDisconnectedSpace
theorem fact333 : ¬(Subsingleton TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_subsingleton
theorem fact334 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic19 _ _ _ fact332 fact333 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact335 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact334 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact336 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
theorem fact337 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact336 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact338 : ¬(CountablyCompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact337 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact339 : ¬(CompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact340 : LocallyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.locallyConnectedSpace
theorem fact341 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.stronglyConnectedSpace
theorem fact342 : PreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact341 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact343 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic17 _ _ _ fact342 fact334 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact344 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic20 _ _ _ fact340 fact343 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact345 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact334 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact346 : ¬(NormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic20 _ _ _ fact341 fact345 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact347 : ¬(CompletelyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact346 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact348 : T1Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact332 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact349 : T0Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact350 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic27 _ _ _ fact341 fact333 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact351 : ¬(CompletelyRegularSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic2 _ _ _ fact349 fact350 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact352 : ¬(DiscreteTopology TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic47 _ _ _ fact342 fact333 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition353 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := by
  have h614 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := inferInstance
  exact h614
theorem fact354 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTPDRudinBernstein.Space :=
  have _h615 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := condition353
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact355 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic20 _ _ _ fact340 fact334 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact356 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact343 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact357 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact337 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact358 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact357 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact359 : ¬(ParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact337 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact360 : RegularSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.regularSpace
theorem fact361 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic18 _ _ _ fact342 fact333 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact362 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic20 _ _ _ fact348 fact361 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact363 : T25Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic12 _ _ _ fact349 fact360 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact364 : T2Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact365 : ¬(TotallySeparatedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact350 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact366 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic42 _ _ _ fact349 fact365 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact367 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact368 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact367 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition369 : Nonempty TopologyByExample.ContinuumCube := by
  have h643 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h643
theorem fact370 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h644 : Nonempty TopologyByExample.ContinuumCube := condition369
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact371 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact372 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic33 _ _ _ fact370 fact371 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact373 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact374 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic30 _ _ _ fact370 fact373 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact375 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic34 _ _ fact370 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact376 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact377 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic7 _ _ fact376 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact378 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact377 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact379 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic31 _ _ _ fact370 fact378 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact380 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic31 _ _ _ fact370 fact377 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact381 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic34 _ _ fact370 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact382 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))))
theorem fact383 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic34 _ _ fact370 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact384 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact385 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition386 : Nonempty TopologyByExample.IntegerBroom := by
  have h667 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h667
theorem fact387 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h668 : Nonempty TopologyByExample.IntegerBroom := condition386
  propLogic4 _ _ _ fact384 fact385 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact388 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic23 _ _ fact387 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact389 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic39 _ _ _ fact387 fact384 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact390 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact391 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic92 _ _ _ fact387 fact390 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact392 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact393 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact392 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact394 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact393 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact395 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic92 _ _ _ fact387 fact394 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact396 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact397 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact398 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact399 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic39 _ _ _ fact387 fact398 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact400 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic7 _ _ fact384 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact401 : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic7 _ _ fact400 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact402 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact401 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact403 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic39 _ _ _ fact387 fact402 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact404 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic7 _ _ fact384 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact405 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic41 _ _ _ fact387 fact404 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact406 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic40 _ _ _ fact387 fact393 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact407 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic11 _ _ _ fact405 fact406 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact408 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact409 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact408 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact410 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic24 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact411 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic6 _ _ fact388 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact412 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact413 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic40 _ _ _ fact387 fact412 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact414 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact415 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic41 _ _ _ fact387 fact414 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact416 : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic7 _ _ fact384 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact417 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic41 _ _ _ fact387 fact416 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact418 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic34 _ _ fact387 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.IntegerBroom)))
theorem fact419 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic6 _ _ fact418 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact420 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic24 _ («conditional_rule.wedge-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact421 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact422 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h733 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h732 : T2Space TopologyByExample.OpenLongRay := propLogic7 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact421 h733
    exact h732
theorem fact423 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact422 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition424 : Nonempty TopologyByExample.OpenLongRay := by
  have h735 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h735
theorem fact425 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h736 : Nonempty TopologyByExample.OpenLongRay := condition424
  propLogic0 _ _ fact423 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact426 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic35 _ _ fact425 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact427 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact428 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h742 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h741 : T2Space TopologyByExample.LongLine := propLogic7 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact427 h742
    exact h741
theorem fact429 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact428 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition430 : Nonempty TopologyByExample.LongLine := by
  have h744 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h744
theorem fact431 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h745 : Nonempty TopologyByExample.LongLine := condition430
  propLogic0 _ _ fact429 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact432 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact433 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact434 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogic14 _ _ _ fact428 fact433 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact435 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic124 _ _ _ _ _ fact426 fact431 fact432 fact434 («conditional_rule.wedge-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact436 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic33 _ _ _ fact420 fact435 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact437 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic23 _ _ fact420 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact438 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact439 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic125 _ _ _ _ _ fact426 fact431 fact438 («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact440 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic30 _ _ _ fact420 fact439 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact441 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact442 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact443 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic7 _ _ fact442 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact444 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact443 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact445 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic126 _ _ _ _ _ fact426 fact431 fact441 fact444 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact446 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic31 _ _ _ fact420 fact445 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact447 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact448 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic127 _ _ _ _ _ fact426 fact431 fact447 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact449 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic32 _ _ _ fact420 fact448 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact450 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic20 _ _ _ fact446 fact449 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact451 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h775 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h774 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact421 h775
    exact h774
theorem fact452 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact453 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic36 _ _ _ _ fact451 fact422 fact452 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact454 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h778 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h777 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact427 h778
    exact h777
theorem fact455 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic124 _ _ _ _ _ fact426 fact431 fact453 fact454 («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact456 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic33 _ _ _ fact420 fact455 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact457 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact458 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact457 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact459 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact460 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact459 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact461 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic38 _ _ _ fact458 fact460 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact462 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact433 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact463 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic124 _ _ _ _ _ fact426 fact431 fact461 fact462 («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact464 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic33 _ _ _ fact420 fact463 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact465 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic24 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact466 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact465 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact467 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact466 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact468 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact467 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact469 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact470 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact471 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic7 _ _ fact470 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact472 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact471 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact473 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic124 _ _ _ _ _ fact426 fact431 fact468 fact472 («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact474 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic33 _ _ _ fact420 fact473 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact475 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic34 _ _ fact420 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact476 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact475 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact477 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic34 _ _ fact420 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact478 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic6 _ _ fact477 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact479 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic6 _ _ fact478 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact480 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic6 _ _ fact479 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact481 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact480 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact482 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic6 _ _ fact437 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact483 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic34 _ _ fact420 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact484 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact485 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic54 _ _ fact484 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact486 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic127 _ _ _ _ _ fact426 fact431 fact485 («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact487 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic32 _ _ _ fact420 fact486 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact488 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact487 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact489 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic37 _ _ _ _ fact422 fact452 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact490 : NormalSpace TopologyByExample.LongLine :=
  propLogic7 _ _ fact454 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact491 : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic126 _ _ _ _ _ fact426 fact431 fact489 fact490 («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact492 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic31 _ _ _ fact420 fact491 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact493 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic16 _ _ _ fact470 fact438 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact494 : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic128 _ _ _ _ _ fact426 fact431 fact493 («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact495 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic32 _ _ _ fact420 fact494 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact496 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact432 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact497 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic126 _ _ _ _ _ fact426 fact431 fact496 fact433 («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact498 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic31 _ _ _ fact420 fact497 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact499 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact477 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact500 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic34 _ _ fact420 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact501 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic34 _ _ fact420 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact502 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact501 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact503 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic6 _ _ fact502 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact504 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic23 _ _ fact426 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact505 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic23 _ _ fact426 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact506 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic31 _ _ _ fact426 fact441 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact507 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic32 _ _ _ fact426 fact447 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact508 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic20 _ _ _ fact506 fact507 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact509 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic33 _ _ _ fact426 fact453 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact510 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic37 _ _ _ _ fact422 fact452 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact511 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic33 _ _ _ fact426 fact510 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact512 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic33 _ _ _ fact426 fact461 («conditional_rule.indiscrete-tail-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact513 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic33 _ _ _ fact426 fact468 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact514 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ fact426 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact515 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact514 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact516 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic31 _ _ _ fact426 fact496 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact517 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic16 _ _ _ fact516 fact504 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact518 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact517 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact519 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact518 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact520 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact521 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact505 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact522 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ fact426 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact523 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic32 _ _ _ fact426 fact485 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact524 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact523 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact525 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic31 _ _ _ fact426 fact489 («conditional_rule.indiscrete-tail-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact526 : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact465 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact527 : ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic31 _ _ _ fact426 fact526 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact528 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic37 _ _ _ _ fact422 fact452 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact529 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic31 _ _ _ fact426 fact528 («conditional_rule.indiscrete-tail-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact530 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ fact426 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact531 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact530 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact532 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ fact426 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact533 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact530 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact534 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ fact426 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact535 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact534 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact536 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact517 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact537 : ¬(AlexandrovDiscrete TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_alexandrovDiscrete
theorem fact538 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_biconnectedSpace
theorem fact539 : CompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.CompactParacompactProfiles.khalimskyOmegaOne_compactSpace
theorem fact540 : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
theorem fact541 : PreconnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
theorem fact542 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
theorem fact543 : ¬(LocallyPathConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic17 _ _ _ fact541 fact542 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact544 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic20 _ _ _ fact540 fact543 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact545 : ¬(NormalSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_normalSpace
theorem fact546 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact545 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact547 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.scatteredSpace
theorem fact548 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic129 _ _ _ _ fact539 fact541 fact547 (fun _ _ _ ↦ «conditional_rule.compact-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact549 : ¬(IndiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact542 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact550 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic19 _ _ _ fact548 fact549 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact551 : CountablyCompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.countablyCompactSpace
theorem fact552 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic7 _ _ fact551 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact553 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic0 _ _ fact552 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact554 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic15 _ _ _ fact540 fact537 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact555 : ¬(DiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact554 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact556 : ¬(Subsingleton TopologyByExample.KhalimskyOmegaOne) :=
  propLogic6 _ _ fact538 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact557 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic27 _ _ _ fact548 fact556 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact558 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact559 : ¬(T2Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic18 _ _ _ fact539 fact545 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact560 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact559 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact561 : ParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic7 _ _ fact539 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact562 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic6 _ _ fact546 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact563 : ¬(RegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic15 _ _ _ fact561 fact545 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact564 : T0Space TopologyByExample.KhalimskyOmegaOne :=
  propLogic7 _ _ fact547 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact565 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_totallyPathDisconnectedSpace
theorem fact566 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact565 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact567 : ¬(T1Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic17 _ _ _ fact547 fact566 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact568 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic6 _ _ fact559 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact569 : ¬(T25Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic6 _ _ fact559 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact570 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.hasDispersionPoint
theorem fact571 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact570 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact572 : ¬(ParacompactSpace TopologyByExample.KnasterBingHBouquet) := TopologyByExample.KnasterBingHBouquet.not_paracompactSpace
theorem fact573 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic1 _ _ fact572 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact574 : ¬(DiscreteTopology TopologyByExample.KnasterBingHBouquet) :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact575 : ¬(Subsingleton TopologyByExample.KnasterBingHBouquet) :=
  propLogic6 _ _ fact574 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact576 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic27 _ _ _ fact571 fact575 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact577 : ¬(CompactSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic1 _ _ fact572 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact578 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact579 : PerfectlyNormalSpace TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.perfectlyNormalSpace
theorem fact580 : CompletelyNormalSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact579 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact581 : NormalSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic7 _ _ fact580 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact582 : R0Space TopologyByExample.KnasterBingHBouquet :=
  propLogic7 _ _ fact579 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact583 : CompletelyRegularSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic9 _ _ _ fact581 fact582 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact584 : PreconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic7 _ _ fact571 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact585 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact579 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact586 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact585 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact587 : T2Space TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.t2Space
theorem fact588 : T1Space TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact587 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact589 : T0Space TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact588 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact590 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ _ fact583 fact589 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterBingHBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition591 : Nonempty TopologyByExample.KnasterBingHBouquet := by
  have h1014 : Nonempty TopologyByExample.KnasterBingHBouquet := inferInstance
  exact h1014
theorem fact592 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterBingHBouquet :=
  have _h1015 : Nonempty TopologyByExample.KnasterBingHBouquet := condition591
  propLogic0 _ _ fact588 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact593 : ¬(IndiscreteTopology TopologyByExample.KnasterBingHBouquet) :=
  propLogic6 _ _ fact577 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact594 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic18 _ _ _ fact571 fact574 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact595 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic12 _ _ _ fact588 fact571 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact596 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic5 _ _ _ fact595 fact574 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact597 : ¬(LocallyConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic17 _ _ _ fact570 fact596 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact598 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic16 _ _ _ fact570 fact577 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact599 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic17 _ _ _ fact581 fact598 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact600 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic17 _ _ _ fact571 fact599 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact601 : RegularSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic7 _ _ fact583 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact602 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic18 _ _ _ fact584 fact574 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact603 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic20 _ _ _ fact588 fact602 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact604 : ¬(TotallySeparatedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic6 _ _ fact602 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact605 : T25Space TopologyByExample.KnasterBingHBouquet :=
  propLogic7 _ _ fact590 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact606 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic18 _ _ _ fact584 fact593 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact607 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterKuratowskiFan := TopologyByExample.DispersionExamples.knasterKuratowski_hasDispersionPoint
theorem fact608 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact607 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact609 : ¬(LocallyConnectedSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_locallyConnectedSpace
theorem fact610 : ¬(DiscreteTopology TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact609 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact611 : ¬(Subsingleton TopologyByExample.KnasterKuratowskiFan) :=
  propLogic6 _ _ fact610 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact612 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic27 _ _ _ fact608 fact611 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact613 : ¬(SigmaCompactSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_sigmaCompactSpace
theorem fact614 : ¬(CompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact613 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact615 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_isCompletelyMetrizableSpace
theorem fact616 : TopologicalSpace.MetrizableSpace TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem fact617 : PerfectlyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic7 _ _ fact616 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact618 : CompletelyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact617 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact619 : ParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic7 _ _ fact616 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact620 : T2Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic7 _ _ fact616 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact621 : NormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic9 _ _ _ fact619 fact620 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact622 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.totallyPathDisconnectedSpace
theorem fact623 : T1Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact622 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact624 : R0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact623 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact625 : CompletelyRegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic9 _ _ _ fact621 fact624 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact626 : PreconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.preconnectedSpace
theorem fact627 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact617 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact628 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact627 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact629 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.KnasterKuratowskiFan) :=
  propLogic17 _ _ _ fact626 fact609 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact630 : TopologyByExample.SubmetrizableSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic7 _ _ fact616 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact631 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact630 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterKuratowskiFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition632 : Nonempty TopologyByExample.KnasterKuratowskiFan := by
  have h1082 : Nonempty TopologyByExample.KnasterKuratowskiFan := inferInstance
  exact h1082
theorem fact633 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterKuratowskiFan :=
  have _h1083 : Nonempty TopologyByExample.KnasterKuratowskiFan := condition632
  propLogic0 _ _ fact623 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact634 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic6 _ _ fact609 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact635 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact634 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact636 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic16 _ _ _ fact607 fact614 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact637 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic50 _ _ _ _ fact607 fact634 fact636 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)) (h3 := h3))
theorem fact638 : RegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic7 _ _ fact616 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact639 : SecondCountableTopology TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem fact640 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic27 _ _ _ fact639 fact613 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact641 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic17 _ _ _ fact621 fact636 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact642 : T0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact623 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact643 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic18 _ _ _ fact626 fact610 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact644 : ¬(TotallySeparatedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic6 _ _ fact643 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact645 : T25Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic7 _ _ fact631 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact646 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic15 _ _ _ fact616 fact615 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact647 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic130 _ _ _ _ fact639 fact623 fact629 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact648 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NaturalsContinuumPower := TopologyByExample.natPower_admitsTopologicalGroupStructure
theorem fact649 : ∃ s : Set TopologyByExample.NaturalsContinuumPower, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.NaturalsContinuumPower.closedDiscreteContinuum
theorem fact650 : ¬(FirstCountableTopology TopologyByExample.NaturalsContinuumPower) := TopologyByExample.NaturalsContinuumPower.not_firstCountableTopology
theorem fact651 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic6 _ _ fact650 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact652 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic1 _ _ fact651 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact653 : TopologicalSpace.SeparableSpace TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.separableSpace
theorem fact654 : ¬(NormalSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic70 _ _ _ fact653 fact649 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.NaturalsContinuumPower)) (h2 := h2))
theorem fact655 : ¬(CompletelyNormalSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic1 _ _ fact654 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact656 : ZeroDimensionalSpace TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.zeroDimensionalSpace
theorem fact657 : CompletelyRegularSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact656 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact658 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.NaturalsContinuumPower) := TopologyByExample.NaturalsPowerMetacompact.not_countablyMetacompactContinuum
theorem fact659 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic6 _ _ fact658 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact660 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NaturalsContinuumPower) := TopologyByExample.NaturalsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact661 : ¬(DiscreteTopology TopologyByExample.NaturalsContinuumPower) :=
  propLogic1 _ _ fact660 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact662 : T2Space TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.t2Space
theorem fact663 : T1Space TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact662 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact664 : T0Space TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact663 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact665 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic4 _ _ _ fact657 fact664 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.NaturalsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact666 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NaturalsContinuumPower) := by
  intro h
  exact TopologyByExample.NaturalsContinuumPower.no_isolated_point h.exists_isOpen_singleton
theorem fact667 : ¬(ParacompactSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic6 _ _ fact659 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact668 : ¬(PerfectlyNormalSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic6 _ _ fact659 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact669 : RegularSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic7 _ _ fact657 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact670 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic69 _ _ _ fact666 fact648 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (TopologyByExample.NaturalsContinuumPower)) (h2 := h2))
theorem fact671 : TotallySeparatedSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic29 _ _ _ fact656 fact664 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact672 : TotallyDisconnectedSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact671 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact673 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic7 _ _ fact672 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact674 : T25Space TopologyByExample.NaturalsContinuumPower :=
  propLogic12 _ _ _ fact664 fact669 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact675 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_biconnectedSpace
theorem fact676 : ¬(CompactSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_compactSpace
theorem fact677 : CountablyCompactSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.countablyCompactSpace
theorem fact678 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic16 _ _ _ fact677 fact676 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact679 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact678 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact680 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact679 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact681 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.ultraconnectedSpace
theorem fact682 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact681 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact683 : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic6 _ _ fact676 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact684 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic19 _ _ _ fact682 fact683 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact685 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact681 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact686 : PreconnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact685 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact687 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic7 _ _ fact677 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact688 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact687 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact689 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_locallyConnectedSpace
theorem fact690 : ¬(DiscreteTopology TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact689 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact691 : ¬(Subsingleton TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic6 _ _ fact675 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact692 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic27 _ _ _ fact682 fact691 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact693 : ¬(TopologyByExample.HasClosedPoint TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic5 _ _ _ fact681 fact676 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact694 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic6 _ _ fact689 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact695 : ¬(R0Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic5 _ _ _ fact681 fact683 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact696 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact695 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact697 : ¬(RegularSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic6 _ _ fact695 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact698 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.scatteredSpace
theorem fact699 : T0Space TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition700 : Nonempty TopologyByExample.OmegaOneTailOmegaOne := by
  have h1184 : Nonempty TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.nonempty
  exact h1184
theorem fact701 : ¬(T1Space TopologyByExample.OmegaOneTailOmegaOne) :=
  have _h1185 : Nonempty TopologyByExample.OmegaOneTailOmegaOne := condition700
  propLogic6 _ _ fact693 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact702 : ¬(T2Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic6 _ _ fact701 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact703 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic6 _ _ fact701 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact704 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic42 _ _ _ fact685 fact691 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact705 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic6 _ _ fact692 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact706 : ¬(T25Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic6 _ _ fact702 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact707 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic6 _ _ fact684 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact708 : CompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic24 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact709 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact710 : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic6 _ _ fact709 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact711 : ¬(PerfectlyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic54 _ _ fact710 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact712 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic1 _ _ fact711 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact713 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic1 _ _ fact712 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact714 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact715 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic42 _ _ _ fact714 fact709 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact716 : ¬(CompletelyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic54 _ _ fact715 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact717 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact718 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact719 : CompletelyRegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic37 _ _ _ _ fact717 fact718 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact720 : TopologicalSpace.SeparableSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact721 : ∀ S : Set (Set TopologyByExample.MADPsiSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact720 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MADPsiSpace)))
theorem fact722 : ∀ S : Set (Set (OnePoint (TopologyByExample.MADPsiSpace))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic25 _ _ fact721 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.MADPsiSpace)))
theorem fact723 : CountablyCompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic7 _ _ fact708 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact724 : TopologyByExample.CountablyParacompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic7 _ _ fact723 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact725 : TopologyByExample.CountablyMetacompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic0 _ _ fact724 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact726 : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyCompactSpace
theorem fact727 : ¬(CompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact726 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact728 : ¬(DiscreteTopology (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic53 _ _ fact727 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact729 : FirstCountableTopology TopologyByExample.MADPsiSpace := inferInstance
theorem fact730 : FrechetUrysohnSpace TopologyByExample.MADPsiSpace :=
  propLogic7 _ _ fact729 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact731 : SequentialSpace TopologyByExample.MADPsiSpace :=
  propLogic7 _ _ fact730 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.MADPsiSpace)))
theorem fact732 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MADPsiSpace) :=
  propLogic6 _ _ fact709 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact733 : ¬(DiscreteTopology TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact732 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MADPsiSpace)))
theorem fact734 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MADPsiSpace) :=
  propLogic15 _ _ _ fact731 fact733 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact735 : ¬(ExtremallyDisconnected TopologyByExample.MADPsiSpace) :=
  propLogic2 _ _ _ fact717 fact734 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact736 : ¬(ExtremallyDisconnected (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic54 _ _ fact735 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact737 : ¬(TopologyByExample.FSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic108 _ _ _ _ fact719 fact722 fact736 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (h3 := h3))
theorem fact738 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact739 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic7 _ _ fact738 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact740 : T0Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic25 _ _ fact739 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact741 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic4 _ _ _ fact719 fact740 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact742 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact743 : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic2 _ _ _ fact742 fact710 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact744 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic6 _ _ fact743 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact745 : ¬(LocallyPathConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic54 _ _ fact744 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact746 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic1 _ _ fact745 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact747 : ¬(LocallyConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic54 _ _ fact743 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact748 : NormalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic37 _ _ _ _ fact717 fact718 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact749 : RegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic37 _ _ _ _ fact717 fact718 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact750 : TopologyByExample.ScatteredSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic25 _ _ fact738 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.MADPsiSpace)))
theorem fact751 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic6 _ _ fact737 (fun _ ↦ «conditional_rule.strongly-connected-implies-f-space» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact752 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ fact717 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact753 : T1Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic25 _ _ fact752 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact754 : T2Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic55 _ _ _ fact717 fact718 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.MADPsiSpace)))
theorem fact755 : TotallyDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic13 _ _ _ fact750 fact753 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact756 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic7 _ _ fact755 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact757 : ZeroDimensionalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic131 _ _ _ fact742 fact718 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact758 : TotallySeparatedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic29 _ _ _ fact757 fact740 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact759 : T25Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic56 _ _ _ fact717 fact718 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact760 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.arcConnectedSpace
theorem fact761 : CompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic24 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact762 : ¬(T2Space TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_t2Space
theorem fact763 : ¬(T2Space TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic132 _ _ _ fact762 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact764 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic1 _ _ fact763 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact765 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic1 _ _ fact764 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact766 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
theorem fact767 : T1Space TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition768 : Nonempty TopologyByExample.HewittStarDoubledCircle := by
  have h1297 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  exact h1297
theorem fact769 : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarDoubledCircle :=
  have _h1298 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition768
  propLogic0 _ _ fact767 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact770 : ¬(ParacompactSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
theorem fact771 : ¬(CompactSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact770 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact772 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic16 _ _ _ fact769 fact771 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact773 : ¬(NormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic20 _ _ _ fact766 fact772 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact774 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic54 _ _ fact773 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact775 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.arcConnectedSpace
theorem fact776 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact777 : ¬(IndiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic47 _ _ _ fact775 fact776 (fun _ _ ↦ «conditional_rule.indiscrete-arc-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact778 : ¬(CompletelyRegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic19 _ _ _ fact766 fact777 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact779 : ¬(CompletelyRegularSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic53 _ _ fact778 («conditional_rule.one-point-compactification-completely-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact780 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.stronglyConnectedSpace
theorem fact781 : PreconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic0 _ _ fact780 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact782 : CountablyCompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic7 _ _ fact761 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact783 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic7 _ _ fact782 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact784 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic0 _ _ fact783 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact785 : ¬(DiscreteTopology TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic53 _ _ fact771 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact786 : ¬(T25Space TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic132 _ _ _ fact762 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact787 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic1 _ _ fact786 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact788 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic57 _ _ fact769 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact789 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) := TopologyByExample.OpcHewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact790 : LocallyPathConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact791 : LocallyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic0 _ _ fact790 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact792 : ¬(NormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic133 _ _ _ _ fact767 fact762 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact793 : ParacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic7 _ _ fact761 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact794 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic7 _ _ fact760 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact795 : ¬(CompletelyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact773 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact796 : ¬(PerfectlyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic6 _ _ fact795 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact797 : ¬(PerfectlyNormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic53 _ _ fact796 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact798 : T0Space TopologyByExample.HewittStarDoubledCircle :=
  propLogic0 _ _ fact767 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact799 : ¬(T25Space TopologyByExample.HewittStarDoubledCircle) :=
  propLogic6 _ _ fact762 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact800 : ¬(RegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic27 _ _ _ fact798 fact799 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact801 : ¬(RegularSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic53 _ _ fact800 («conditional_rule.one-point-compactification-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact802 : PreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic0 _ _ fact766 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact803 : ¬(DiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact776 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact804 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic18 _ _ _ fact802 fact803 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact805 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic20 _ _ _ fact767 fact804 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact806 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic59 _ _ fact805 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact807 : T0Space TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic67 _ _ fact798 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact808 : T1Space TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic67 _ _ fact767 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact809 : ¬(TotallyDisconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic53 _ _ fact804 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact810 : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact811 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic16 _ _ _ fact810 fact803 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact812 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic53 _ _ fact811 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact813 : ¬(TotallySeparatedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic6 _ _ fact762 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact814 : ¬(TotallySeparatedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic53 _ _ fact813 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact815 : ¬(ZeroDimensionalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic42 _ _ _ fact798 fact813 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact816 : ¬(ZeroDimensionalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic53 _ _ fact815 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact817 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact818 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact819 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact818 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact820 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic13 _ _ _ fact817 fact819 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition821 : Nonempty TopologyByExample.KirchSpace := by
  have h1382 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h1382
theorem fact822 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1383 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic23 _ _ fact820 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact823 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact824 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1388 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic21 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact825 : R0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact819 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact826 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact827 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact826 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact828 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact827 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact829 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact825 fact828 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact830 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact829 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact831 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic59 _ _ fact830 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact832 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1403 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic21 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact833 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact834 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem fact835 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic0 _ _ fact834 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))))
theorem fact836 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1412 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic21 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact837 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1415 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic21 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.KirchSpace)))
theorem fact838 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact839 : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogic0 _ _ fact817 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem fact840 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact841 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
theorem fact842 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1425 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic6 _ _ fact841 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact843 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic47 _ _ _ fact840 fact842 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact844 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic42 _ _ _ fact839 fact843 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact845 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic134 _ _ _ fact844 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact846 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact847 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic67 _ _ fact846 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact848 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ _ fact820 fact843 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact849 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic59 _ _ fact848 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact850 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1437 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic21 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact851 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact852 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem fact853 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact854 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1446 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic21 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact855 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1449 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic21 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact856 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic48 _ _ _ fact841 fact842 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact857 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic59 _ _ fact856 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.KirchSpace)))
theorem fact858 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact859 : T0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact819 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact860 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic67 _ _ fact859 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact861 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1462 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact862 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1465 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KirchSpace)))
theorem fact863 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1468 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic21 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact864 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1471 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact865 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1474 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic21 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.KirchSpace)))
theorem fact866 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1477 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic21 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact867 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1480 : Nonempty TopologyByExample.KirchSpace := condition821
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KirchSpace)))
theorem fact868 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic24 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact869 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic24 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact870 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic24 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact871 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic0 _ _ fact870 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)))))
theorem fact872 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact873 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact874 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact873 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact875 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact876 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact875 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact877 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact876 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact878 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact877 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact879 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic11 _ _ _ fact874 fact878 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact880 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic59 _ _ fact879 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.IrregularLattice)))
theorem fact881 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)))) :=
  propLogic59 _ _ fact880 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact882 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic24 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact883 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact884 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic67 _ _ fact883 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.IrregularLattice)))
theorem fact885 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic67 _ _ fact884 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact886 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic24 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact887 : T0Space TopologyByExample.IrregularLattice :=
  propLogic7 _ _ fact883 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact888 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic67 _ _ fact887 («conditional_rule.open-extension-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact889 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic67 _ _ fact888 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact890 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact891 : TopologyByExample.ArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_arc
theorem fact892 : TopologyByExample.ArcConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) :=
  propLogic9 _ _ _ fact890 fact891 (fun _ _ ↦ «conditional_rule.product-arc-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact893 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact894 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic7 _ _ fact893 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact895 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact896 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h1530 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1530
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1530
    exact (not_subsingleton X))
theorem fact897 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic20 _ _ _ fact895 fact896 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact898 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic16 _ _ _ fact894 fact897 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition899 : Nonempty TopologyByExample.WarsawCircle := by
  have h1533 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h1533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition900 : Nonempty (WithTopology (ℝ) ⊤) := by
  have h1536 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1536
  have h1535 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1536
    exact (inferInstance))
  exact h1535
theorem fact901 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1534 : Nonempty TopologyByExample.WarsawCircle := condition899
  have _h1537 : Nonempty (WithTopology (ℝ) ⊤) := condition900
  propLogic101 _ _ _ fact898 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact902 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic94 _ _ _ fact892 fact901 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact903 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact904 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact903 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact905 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact904 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact906 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact905 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact907 : CompletelyNormalSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) :=
  have _h1548 : Nonempty (WithTopology (ℝ) ⊤) := condition900
  propLogic39 _ _ _ fact895 fact906 («conditional_rule.product-indiscrete-completely-normal» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact908 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic67 _ _ fact907 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition909 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := by
  have h1553 : Nonempty TopologyByExample.WarsawCircle := condition899
  let : Nonempty TopologyByExample.WarsawCircle := h1553
  have h1554 : Nonempty (WithTopology (ℝ) ⊤) := condition900
  let : Nonempty (WithTopology (ℝ) ⊤) := h1554
  have h1552 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := inferInstance
  exact h1552
theorem fact910 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1555 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition909
  propLogic21 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact911 : PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic24 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact912 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact913 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact914 : ¬(LocallyConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1563 : Nonempty TopologyByExample.WarsawCircle := condition899
  have _h1564 : Nonempty (WithTopology (ℝ) ⊤) := condition900
  propLogic104 _ _ _ fact913 («conditional_rule.product-locally-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact915 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  propLogic59 _ _ fact914 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact916 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact913 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact917 : ¬(LocallyPathConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1571 : Nonempty TopologyByExample.WarsawCircle := condition899
  have _h1572 : Nonempty (WithTopology (ℝ) ⊤) := condition900
  propLogic104 _ _ _ fact916 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact918 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  propLogic59 _ _ fact917 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact919 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact920 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic24 _ («conditional_rule.open-extension-path-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact921 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1580 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition909
  propLogic21 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact922 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1583 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition909
  propLogic21 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact923 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact924 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact923 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact925 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact926 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact925 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact927 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic1 _ _ fact926 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact928 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic16 _ _ _ fact443 fact927 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact929 : TopologyByExample.ArcConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic135 _ _ _ _ fact924 fact434 fact928 («conditional_rule.product-ultraconnected-arc-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition930 : Nonempty (WithTopology Bool ⊤) := by
  have h1598 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1598
  have h1597 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1598
    exact (inferInstance))
  exact h1597
theorem fact931 : ¬(CompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1599 : Nonempty (WithTopology Bool ⊤) := condition930
  have _h1600 : Nonempty TopologyByExample.LongLine := condition430
  propLogic136 _ _ _ fact438 («conditional_rule.product-compact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact932 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact933 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1607 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1607
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1607
    exact (not_subsingleton X))
theorem fact934 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic18 _ _ _ fact923 fact933 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact935 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact934 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact936 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact932 fact935 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact937 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1611 : Nonempty (WithTopology Bool ⊤) := condition930
  have _h1612 : Nonempty TopologyByExample.LongLine := condition430
  propLogic73 _ _ _ fact936 («conditional_rule.product-completely-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact938 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact923 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact939 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact938 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact940 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact941 : RegularSpace TopologyByExample.LongLine :=
  propLogic9 _ _ _ fact428 fact940 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact942 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic9 _ _ _ fact941 fact940 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact943 : CompletelyRegularSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic14 _ _ _ fact939 fact942 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact944 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact923 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact945 : PreconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic14 _ _ _ fact944 fact462 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact946 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact947 : TopologyByExample.CountablyMetacompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic137 _ _ _ _ _ fact946 fact472 («conditional_rule.product-countably-metacompact-compact-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact948 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact923 fact933 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact949 : ¬(DiscreteTopology ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1634 : Nonempty TopologyByExample.LongLine := condition430
  propLogic54 _ _ fact948 («conditional_rule.product-discrete-first-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact950 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact923 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact951 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact950 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact952 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic27 _ _ _ fact951 fact933 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact953 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1643 : Nonempty (WithTopology Bool ⊤) := condition930
  have _h1644 : Nonempty TopologyByExample.LongLine := condition430
  propLogic73 _ _ _ fact952 («conditional_rule.product-functionally-hausdorff» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition954 : Nontrivial TopologyByExample.LongLine := by
  have h1647 : Nontrivial TopologyByExample.LongLine := inferInstance
  exact h1647
theorem fact955 : TopologyByExample.LocallyArcConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  have _h1648 : Nontrivial TopologyByExample.LongLine := condition954
  propLogic138 _ _ _ _ fact434 fact442 fact923 («conditional_rule.product-indiscrete-locally-arc-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact956 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact923 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact957 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact956 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact958 : LocallyConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic14 _ _ _ fact957 fact444 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact959 : LocallyPathConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic14 _ _ _ fact956 fact443 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact960 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact923 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact961 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic27 _ _ _ fact932 fact933 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact962 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic16 _ _ _ fact960 fact961 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact963 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact962 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact964 : ¬(TopologicalSpace.MetrizableSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1667 : Nonempty (WithTopology Bool ⊤) := condition930
  have _h1668 : Nonempty TopologyByExample.LongLine := condition430
  propLogic73 _ _ _ fact963 («conditional_rule.product-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact965 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact939 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact966 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact967 : NormalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ fact946 fact965 fact966 fact490 fact471 («conditional_rule.product-normal-compact-regular-second-countable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact968 : ¬(ParacompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1676 : Nonempty (WithTopology Bool ⊤) := condition930
  propLogic54 _ _ fact493 («conditional_rule.product-paracompact-second-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact969 : TopologyByExample.PathPreconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic14 _ _ _ fact960 fact433 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact970 : ¬(PerfectlyNormalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1681 : Nonempty (WithTopology Bool ⊤) := condition930
  propLogic54 _ _ fact925 («conditional_rule.product-perfectly-normal-second-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact971 : RegularSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic14 _ _ _ fact965 fact941 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact972 : ¬(TopologyByExample.ScatteredSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1686 : Nonempty (WithTopology Bool ⊤) := condition930
  have _h1687 : Nonempty TopologyByExample.LongLine := condition430
  propLogic73 _ _ _ fact935 («conditional_rule.product-scattered» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact973 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic1 _ _ fact925 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact974 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLine) :=
  propLogic42 _ _ _ fact942 fact973 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact975 : ¬(TopologyByExample.StronglyConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1694 : Nonempty (WithTopology Bool ⊤) := condition930
  have _h1695 : Nonempty TopologyByExample.LongLine := condition430
  propLogic136 _ _ _ fact974 («conditional_rule.product-strongly-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact976 : ¬(T0Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1698 : Nonempty (WithTopology Bool ⊤) := condition930
  have _h1699 : Nonempty TopologyByExample.LongLine := condition430
  propLogic73 _ _ _ fact934 («conditional_rule.product-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact977 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact934 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact978 : ¬(T1Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1704 : Nonempty (WithTopology Bool ⊤) := condition930
  have _h1705 : Nonempty TopologyByExample.LongLine := condition430
  propLogic73 _ _ _ fact977 («conditional_rule.product-t1» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact979 : ¬(T2Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1708 : Nonempty (WithTopology Bool ⊤) := condition930
  have _h1709 : Nonempty TopologyByExample.LongLine := condition430
  propLogic73 _ _ _ fact962 («conditional_rule.product-t2» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact980 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic18 _ _ _ fact944 fact948 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact981 : ¬(TotallyDisconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1714 : Nonempty (WithTopology Bool ⊤) := condition930
  have _h1715 : Nonempty TopologyByExample.LongLine := condition430
  propLogic73 _ _ _ fact980 («conditional_rule.product-totally-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact982 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic16 _ _ _ fact956 fact948 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact983 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1720 : Nonempty (WithTopology Bool ⊤) := condition930
  have _h1721 : Nonempty TopologyByExample.LongLine := condition430
  propLogic73 _ _ _ fact982 («conditional_rule.product-totally-path-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact984 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact962 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact985 : ¬(TotallySeparatedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1726 : Nonempty (WithTopology Bool ⊤) := condition930
  have _h1727 : Nonempty TopologyByExample.LongLine := condition430
  propLogic73 _ _ _ fact984 («conditional_rule.product-totally-separated» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact986 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact962 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact987 : ¬(T25Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1732 : Nonempty (WithTopology Bool ⊤) := condition930
  have _h1733 : Nonempty TopologyByExample.LongLine := condition430
  propLogic73 _ _ _ fact986 («conditional_rule.product-urysohn» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact988 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic18 _ _ _ fact462 fact973 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact989 : ¬(ZeroDimensionalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1738 : Nonempty (WithTopology Bool ⊤) := condition930
  have _h1739 : Nonempty TopologyByExample.LongLine := condition430
  propLogic136 _ _ _ fact988 («conditional_rule.product-zero-dimensional» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact990 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem fact991 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact992 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact993 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic7 _ _ fact991 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact994 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact992 fact993 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact995 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic7 _ _ fact992 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact996 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact995 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact997 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic7 _ _ fact992 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact998 : CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact997 fact993 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact999 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1000 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact995 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1001 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1000 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1002 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact1003 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact1002 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1004 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
theorem fact1005 : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic7 _ _ fact992 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1006 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1005 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1007 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact1008 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1007 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1009 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h1766 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h1766
theorem fact1010 : TopologyByExample.HasClosedPoint TopologyByExample.PseudoArcConstruction.Space :=
  have _h1767 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition1009
  propLogic0 _ _ fact1008 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1011 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact1012 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact990 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1013 : ¬(LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact1002 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1014 : ¬(IndiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact1013 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1015 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact1013 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1016 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic7 _ _ fact992 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1017 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ _ fact991 fact1016 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1018 : ParacompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic7 _ _ fact992 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1019 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact990 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1020 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic19 _ _ _ fact1007 fact1019 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1021 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact1011 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1022 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic20 _ _ _ fact1008 fact1021 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1023 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1024 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic42 _ _ _ fact998 fact1014 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1025 : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1008 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1026 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact1021 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1027 : T25Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic7 _ _ fact1006 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1028 : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic130 _ _ _ _ fact1023 fact1008 fact1004 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1029 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h1803 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h1803
  have h1804 : Countable ℕ := inferInstance
  let : Countable ℕ := h1804
  have h1805 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h1803
    let h_countable := h1804
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h1803
    let h_countable := h1804
    let h_countable_cofinal := h1805
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1030 : Nonempty (Topology.WithUpper ℕ) := by
  have h1807 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h1808 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h1807
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h1808
  have h1806 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h1807
    let h_nonempty := h1808
    exact (inferInstance))
  exact h1806
theorem fact1031 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have _h1809 : Nonempty (Topology.WithUpper ℕ) := condition1030
  propLogic1 _ _ fact1029 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
theorem fact1032 : CompactSpace (Topology.WithUpper ℕ) :=
  have h1812 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h1812
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1033 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1034 : CompletelyNormalSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1033 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1035 : CountablyCompactSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1032 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕ)))
theorem fact1036 : ¬(RegularSpace (Topology.WithUpper ℕ)) :=
  propLogic15 _ _ _ fact1035 fact1031 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1037 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1036 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕ)))
theorem fact1038 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1033 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1039 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1038 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1040 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1039 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1041 : Countable (Topology.WithUpper ℕ) :=
  have h1829 : Countable ℕ := inferInstance
  let : Countable ℕ := h1829
  (by
    let X := ℕ
    let h_countable := h1829
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1042 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) := TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
theorem fact1043 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1035 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1044 : TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1043 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕ)))
theorem fact1045 : ¬(DiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic6 _ _ fact1042 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Topology.WithUpper ℕ)))
theorem fact1046 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1033 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1047 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1046 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1048 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h1842 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h1842
  (by
    let X := ℕ
    let h_nontrivial := h1842
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1049 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕ)) :=
  propLogic27 _ _ _ fact1047 fact1048 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1050 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1051 : TopologyByExample.HasClosedPoint (Topology.WithUpper ℕ) :=
  have _h1846 : Nonempty (Topology.WithUpper ℕ) := condition1030
  propLogic4 _ _ _ fact1032 fact1050 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpper ℕ)))
theorem fact1052 : NormalSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1034 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1053 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1033 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1054 : LocallyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1053 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1055 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic6 _ _ fact1031 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1056 : ¬(TopologyByExample.HasDispersionPoint (Topology.WithUpper ℕ)) :=
  propLogic115 _ _ _ _ _ fact1050 fact1052 fact1054 fact1055 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (Topology.WithUpper ℕ)))
theorem fact1057 : ¬(IndiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ _ fact1050 fact1048 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1058 : ParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1032 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1059 : ¬(R0Space (Topology.WithUpper ℕ)) :=
  propLogic5 _ _ _ fact1038 fact1057 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (Topology.WithUpper ℕ)))
theorem fact1060 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1059 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpper ℕ)))
theorem fact1061 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic16 _ _ _ fact1053 fact1045 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℕ)))
theorem fact1062 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic17 _ _ _ fact1041 fact1061 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1063 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic18 _ _ _ fact1046 fact1048 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1064 : ¬(T25Space (Topology.WithUpper ℕ)) :=
  propLogic6 _ _ fact1063 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpper ℕ)))
theorem fact1065 : T2Space TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact1066 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
theorem fact1067 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic6 _ _ fact1066 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1068 : ¬(SigmaCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic11 _ _ _ fact1065 fact1067 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1069 : ¬(CompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact1068 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1070 : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
theorem fact1071 : ¬(PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic6 _ _ fact1070 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1072 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact1071 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1073 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact1072 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1074 : NormalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact1075 : T1Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact1065 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1076 : R0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact1075 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1077 : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic9 _ _ _ fact1074 fact1076 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1078 : PreconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact1079 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic6 _ _ fact1066 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1080 : ¬(CountablyCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact1079 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1081 : ¬(∃ o : LinearOrder TopologyByExample.RudinBernsteinSpace, @OrderTopology TopologyByExample.RudinBernsteinSpace _ o.toPreorder) := by
  have h1898 : (∃ o : LinearOrder TopologyByExample.RudinBernsteinSpace, @OrderTopology TopologyByExample.RudinBernsteinSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinBernsteinSpace
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace)
  have h1897 : ¬(∃ o : LinearOrder TopologyByExample.RudinBernsteinSpace, @OrderTopology TopologyByExample.RudinBernsteinSpace _ o.toPreorder) := propLogic6 (CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) (∃ o : LinearOrder TopologyByExample.RudinBernsteinSpace, @OrderTopology TopologyByExample.RudinBernsteinSpace _ o.toPreorder) fact1070 h1898
  exact h1897
theorem fact1082 : ¬(DiscreteTopology TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact1081 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1083 : T0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact1075 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1084 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic4 _ _ _ fact1077 fact1083 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1085 : Nonempty TopologyByExample.RudinBernsteinSpace := by
  have h1905 : Nonempty TopologyByExample.RudinBernsteinSpace := inferInstance
  exact h1905
theorem fact1086 : TopologyByExample.HasClosedPoint TopologyByExample.RudinBernsteinSpace :=
  have _h1906 : Nonempty TopologyByExample.RudinBernsteinSpace := condition1085
  propLogic0 _ _ fact1075 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1087 : ¬(IndiscreteTopology TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact1071 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1088 : ¬(∀ s : Set TopologyByExample.RudinBernsteinSpace, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic5 _ _ _ fact1075 fact1080 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.RudinBernsteinSpace)) (h2 := h2))
theorem fact1089 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact1090 : ¬(LocallyPathConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic5 _ _ _ fact1089 fact1082 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1091 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact1090 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1092 : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact1093 : ¬(ParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic6 _ _ fact1079 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1094 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic15 _ _ _ fact1074 fact1088 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1095 : RegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic7 _ _ fact1077 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1096 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic18 _ _ _ fact1078 fact1082 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1097 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic20 _ _ _ fact1075 fact1096 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1098 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic16 _ _ _ fact1076 fact1087 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1099 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic17 _ _ _ fact1074 fact1098 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1100 : ¬(TotallySeparatedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic6 _ _ fact1096 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1101 : T25Space TopologyByExample.RudinBernsteinSpace :=
  propLogic7 _ _ fact1084 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1102 : ¬(ZeroDimensionalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic18 _ _ _ fact1092 fact1071 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1103 : TotallySeparatedSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.totallySeparatedSpace
theorem fact1104 : T2Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1103 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SolomonScattered)))
theorem fact1105 : ¬(NormalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_normalSpace
theorem fact1106 : ¬(CompactSpace TopologyByExample.SolomonScattered) :=
  propLogic2 _ _ _ fact1104 fact1105 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1107 : TopologyByExample.ScatteredSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.scatteredSpace
theorem fact1108 : ¬(ZeroDimensionalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
theorem fact1109 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic27 _ _ _ fact1107 fact1108 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact1110 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1109 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.SolomonScattered)))
theorem fact1111 : ¬(CompletelyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1105 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1112 : CompletelyRegularSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.completelyRegularSpace
theorem fact1113 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
theorem fact1114 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic6 _ _ fact1113 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact1115 : ¬(DiscreteTopology TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1108 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact1116 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1103 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.SolomonScattered)))
theorem fact1117 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic11 _ _ _ fact1107 fact1115 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact1118 : TotallyDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1103 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1119 : ¬(LocallyConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic11 _ _ _ fact1118 fact1115 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact1120 : ¬(LocallyPathConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic6 _ _ fact1119 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1121 : ¬(ParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic6 _ _ fact1114 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact1122 : ¬(PerfectlyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic6 _ _ fact1111 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1123 : RegularSpace TopologyByExample.SolomonScattered :=
  propLogic7 _ _ fact1112 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SolomonScattered)))
theorem fact1124 : T0Space TopologyByExample.SolomonScattered :=
  propLogic7 _ _ fact1107 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SolomonScattered)))
theorem fact1125 : T1Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1104 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SolomonScattered)))
theorem fact1126 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic7 _ _ fact1118 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1127 : T25Space TopologyByExample.SolomonScattered :=
  propLogic7 _ _ fact1103 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.SolomonScattered)))
theorem fact1128 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1129 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1128 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1130 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1129 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact1131 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic101 _ _ _ fact1130 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1132 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact1133 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic7 _ _ fact1132 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1134 : ParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic7 _ _ fact1133 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1135 : T2Space TopologyByExample.ErdosNormExtension :=
  propLogic7 _ _ fact1133 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1136 : NormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic9 _ _ _ fact1134 fact1135 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1137 : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact1138 : T1Space TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact1137 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1139 : R0Space TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact1138 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1140 : CompletelyRegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic9 _ _ _ fact1136 fact1139 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1141 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1142 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1998 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1997 : T2Space TopologyByExample.OmegaOne := propLogic7 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1141 h1998
    exact h1997
theorem fact1143 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1144 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic9 _ _ _ fact1142 fact1143 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1145 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic9 _ _ _ fact1144 fact1143 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1146 : CompletelyRegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic140 _ _ _ fact1140 fact1145 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1147 : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic7 _ _ fact1133 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1148 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact1147 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1149 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact1148 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1150 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1151 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1150 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact1152 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ fact1151 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1153 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1152 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1154 : TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic140 _ _ _ fact1149 fact1153 («conditional_rule.sum-countably-metacompact» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1155 : TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic7 _ _ fact1133 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1156 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact1155 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1157 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1158 : T0Space TopologyByExample.OmegaOne :=
  propLogic7 _ _ fact1157 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1159 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ _ fact1145 fact1158 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact1160 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic140 _ _ _ fact1156 fact1159 («conditional_rule.sum-functionally-hausdorff» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1161 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic101 _ _ _ fact1129 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1162 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2031 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h2030 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact1141 h2031
    exact h2030
theorem fact1163 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ fact1162 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1164 : NormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic140 _ _ _ fact1136 fact1163 («conditional_rule.sum-normal» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1165 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1166 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic16 _ _ _ fact1151 fact1165 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1167 : ¬(ParacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic101 _ _ _ fact1166 («conditional_rule.sum-paracompact» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1168 : ¬(PerfectlyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic101 _ _ _ fact1128 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1169 : RegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic7 _ _ fact1133 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1170 : RegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic140 _ _ _ fact1169 fact1144 («conditional_rule.sum-regular» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1171 : T0Space TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact1138 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1172 : T0Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic140 _ _ _ fact1171 fact1158 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1173 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1142 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1174 : T1Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic140 _ _ _ fact1138 fact1173 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1175 : T2Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic140 _ _ _ fact1135 fact1142 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1176 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic13 _ _ _ fact1157 fact1173 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1177 : TotallyDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic140 _ _ _ fact1137 fact1176 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1178 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension :=
  propLogic7 _ _ fact1137 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1179 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ fact1176 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1180 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic140 _ _ _ fact1178 fact1179 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1181 : ¬(TotallySeparatedSpace TopologyByExample.ErdosNormExtension) := TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
theorem fact1182 : ¬(TotallySeparatedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic104 _ _ _ fact1181 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1183 : T25Space TopologyByExample.ErdosNormExtension :=
  propLogic12 _ _ _ fact1171 fact1169 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1184 : T25Space TopologyByExample.OmegaOne :=
  propLogic12 _ _ _ fact1158 fact1144 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1185 : T25Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic140 _ _ _ fact1183 fact1184 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1186 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) :=
  propLogic42 _ _ _ fact1171 fact1181 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1187 : ¬(ZeroDimensionalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic104 _ _ _ fact1186 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1188 : ¬(CompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic136 _ _ _ fact1165 («conditional_rule.sum-compact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1189 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic73 _ _ _ fact936 («conditional_rule.sum-completely-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1190 : CompletelyRegularSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic141 _ _ _ fact939 fact1145 («conditional_rule.sum-completely-regular» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1191 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact923 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact1192 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1191 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact1193 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1192 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact1194 : TopologyByExample.CountablyMetacompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic141 _ _ _ fact1193 fact1153 («conditional_rule.sum-countably-metacompact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1195 : ¬(DiscreteTopology ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic73 _ _ _ fact948 («conditional_rule.sum-discrete» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1196 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic73 _ _ _ fact952 («conditional_rule.sum-functionally-hausdorff» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1197 : ¬(TopologicalSpace.MetrizableSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic73 _ _ _ fact963 («conditional_rule.sum-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1198 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact924 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact1199 : NormalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic141 _ _ _ fact1198 fact1163 («conditional_rule.sum-normal» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1200 : ¬(ParacompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic136 _ _ _ fact1166 («conditional_rule.sum-paracompact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1201 : ¬(PerfectlyNormalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic136 _ _ _ fact1128 («conditional_rule.sum-perfectly-normal» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1202 : RegularSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic141 _ _ _ fact965 fact1144 («conditional_rule.sum-regular» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1203 : ¬(T0Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic73 _ _ _ fact934 («conditional_rule.sum-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1204 : ¬(T1Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic73 _ _ _ fact977 («conditional_rule.sum-t1» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1205 : ¬(T2Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic73 _ _ _ fact962 («conditional_rule.sum-t2» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1206 : ¬(TotallyDisconnectedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic73 _ _ _ fact980 («conditional_rule.sum-totally-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1207 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic73 _ _ _ fact982 («conditional_rule.sum-totally-path-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1208 : ¬(TotallySeparatedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic73 _ _ _ fact984 («conditional_rule.sum-totally-separated» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1209 : ¬(T25Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic73 _ _ _ fact986 («conditional_rule.sum-urysohn» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1210 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic129 _ _ _ _ fact1142 fact1176 fact1143 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1211 : ZeroDimensionalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic141 _ _ _ fact938 fact1210 («conditional_rule.sum-zero-dimensional» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1212 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic7 _ _ fact895 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact1213 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact1212 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact1214 : CompletelyNormalSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic141 _ _ _ fact1213 fact454 («conditional_rule.sum-completely-normal» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1215 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic7 _ _ fact895 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact1216 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact1215 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact1217 : CompletelyRegularSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic141 _ _ _ fact1216 fact942 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1218 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact895 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1219 : TopologyByExample.StronglyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic7 _ _ fact1218 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1220 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology (ℝ) ⊤)) :=
  propLogic27 _ _ _ fact1219 fact896 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact1221 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ _ fact1220 («conditional_rule.sum-functionally-hausdorff» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1222 : TopologyByExample.LocallyArcConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic141 _ _ _ fact893 fact442 («conditional_rule.sum-locally-arc-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1223 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact894 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1224 : LocallyConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic141 _ _ _ fact1223 fact444 («conditional_rule.sum-locally-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1225 : LocallyPathConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic141 _ _ _ fact894 fact443 («conditional_rule.sum-locally-path-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1226 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic7 _ _ fact895 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1227 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact1226 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact1228 : NormalSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic141 _ _ _ fact1227 fact490 («conditional_rule.sum-normal» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1229 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic7 _ _ fact1216 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact1230 : RegularSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic141 _ _ _ fact1229 fact941 («conditional_rule.sum-regular» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1231 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic18 _ _ _ fact895 fact896 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact1232 : ¬(T0Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ _ fact1231 («conditional_rule.sum-t0» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1233 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ fact1231 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact1234 : ¬(T1Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ _ fact1233 («conditional_rule.sum-t1» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1235 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic18 _ _ _ fact1218 fact896 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact1236 : ¬(T2Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ _ fact1235 («conditional_rule.sum-t2» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1237 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ fact1235 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact1238 : ¬(T25Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic73 _ _ _ fact1237 («conditional_rule.sum-urysohn» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1239 : ¬(CompletelyNormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic104 _ _ _ fact716 («conditional_rule.sum-completely-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1240 : ZeroDimensionalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1241 : CompletelyRegularSpace TopologyByExample.Balogh.Space :=
  propLogic0 _ _ fact1240 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact1242 : CompletelyRegularSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic140 _ _ _ fact719 fact1241 («conditional_rule.sum-completely-regular» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1243 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space) := TopologyByExample.Balogh.not_countablyMetacompactSpace
theorem fact1244 : ¬(TopologyByExample.CountablyMetacompactSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic101 _ _ _ fact1243 («conditional_rule.sum-countably-metacompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1245 : TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1246 : T0Space TopologyByExample.Balogh.Space :=
  propLogic7 _ _ fact1245 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Balogh.Space)))
theorem fact1247 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Space :=
  propLogic4 _ _ _ fact1241 fact1246 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Space)))
theorem fact1248 : TopologyByExample.FunctionallyHausdorffSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic140 _ _ _ fact741 fact1247 («conditional_rule.sum-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1249 : CompletelyNormalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1250 : NormalSpace TopologyByExample.Balogh.Space :=
  propLogic7 _ _ fact1249 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Space)))
theorem fact1251 : NormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic140 _ _ _ fact748 fact1250 («conditional_rule.sum-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1252 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space) :=
  propLogic6 _ _ fact1243 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact1253 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Space) :=
  propLogic6 _ _ fact1252 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact1254 : ¬(PerfectlyNormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic101 _ _ _ fact1253 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1255 : RegularSpace TopologyByExample.Balogh.Space :=
  propLogic7 _ _ fact1241 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact1256 : RegularSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic140 _ _ _ fact749 fact1255 («conditional_rule.sum-regular» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1257 : TopologyByExample.ScatteredSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic140 _ _ _ fact750 fact1245 («conditional_rule.sum-scattered» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1258 : T0Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic140 _ _ _ fact740 fact1246 («conditional_rule.sum-t0» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1259 : T2Space TopologyByExample.Balogh.Space := inferInstance
theorem fact1260 : T1Space TopologyByExample.Balogh.Space :=
  propLogic0 _ _ fact1259 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Space)))
theorem fact1261 : T1Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic140 _ _ _ fact753 fact1260 («conditional_rule.sum-t1» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1262 : T2Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic140 _ _ _ fact754 fact1259 («conditional_rule.sum-t2» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1263 : TotallyDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic13 _ _ _ fact1245 fact1260 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact1264 : TotallyDisconnectedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic140 _ _ _ fact755 fact1263 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1265 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic7 _ _ fact1263 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact1266 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic140 _ _ _ fact756 fact1265 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1267 : TotallySeparatedSpace TopologyByExample.Balogh.Space :=
  propLogic29 _ _ _ fact1240 fact1246 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Balogh.Space)))
theorem fact1268 : TotallySeparatedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic140 _ _ _ fact758 fact1267 («conditional_rule.sum-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1269 : T25Space TopologyByExample.Balogh.Space :=
  propLogic7 _ _ fact1267 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Balogh.Space)))
theorem fact1270 : T25Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic140 _ _ _ fact759 fact1269 («conditional_rule.sum-urysohn» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1271 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_semiregularSpace
theorem fact1272 : ¬(RegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1271 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1273 : ¬(CompletelyRegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1272 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1274 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact1275 : ¬(T25Space TopologyByExample.TwoLimitSequence) :=
  propLogic6 _ _ fact1274 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1276 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1275 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1277 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact1278 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact1279 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact1278 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1280 : TotallyDisconnectedSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instTotallyDisconnectedSpace
theorem fact1281 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TwoLimitSequence :=
  propLogic7 _ _ fact1280 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1282 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic6 _ _ fact1274 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared02
