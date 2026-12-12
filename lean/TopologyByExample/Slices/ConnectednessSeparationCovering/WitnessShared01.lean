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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteWithDiscreteTail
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
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterRudinBouquet
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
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
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SolomonCovering
public import TopologyByExample.Spaces.SolomonFamilies
public import TopologyByExample.Spaces.SolomonScattered
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.UnitInterval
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
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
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
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared01
open TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Core
theorem fact0 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact1 : T2Space TopologyByExample.Appert :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact2 : T1Space TopologyByExample.Appert :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact3 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact4 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic7 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact5 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic37 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact6 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact7 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact8 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic90 _ _ _ _ fact7 fact2 fact4 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact9 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact10 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic3 _ _ _ fact7 fact2 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact11 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic14 _ _ _ fact10 fact4 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact12 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact13 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact14 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Appert) :=
  propLogic7 _ _ fact13 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Appert)))
theorem fact15 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact16 : NormalSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact17 : Countable TopologyByExample.Appert := inferInstance
theorem fact18 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact19 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact20 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic91 _ _ _ _ _ fact16 fact1 fact18 fact19 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact21 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact22 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic37 _ _ _ fact19 fact4 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact23 : TopologyByExample.MetacompactSpace TopologyByExample.Appert :=
  propLogic8 _ _ _ fact18 fact1 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Appert)))
theorem fact24 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Appert)))
theorem fact25 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogic92 _ _ _ _ fact17 fact2 fact16 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact26 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact27 : ¬(Finite TopologyByExample.Appert) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact28 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Appert)))
theorem fact29 : LindelofSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact30 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact31 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Appert) :=
  propLogic32 _ _ _ fact30 fact4 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact32 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic32 _ _ _ fact19 fact4 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact33 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact34 : ParacompactSpace TopologyByExample.Appert :=
  propLogic30 _ _ _ fact29 fact26 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.Appert)))
theorem fact35 : RegularSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact36 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.Appert)))
theorem fact37 : T0Space TopologyByExample.Appert :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact38 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact19 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Appert)))
theorem fact39 : T25Space TopologyByExample.Appert :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Appert)))
theorem fact40 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact41 : ¬(Subsingleton Bool) :=
  have h77 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h77
  (by
    let X := Bool
    let h_nontrivial := h77
    exact (not_subsingleton X))
theorem fact42 : ¬(PreconnectedSpace Bool) :=
  propLogic27 _ _ _ fact40 fact41 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact43 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact44 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic41 _ _ fact43 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact45 : ¬(TopologyByExample.ArcConnectedSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact44 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℕ → Bool)))
theorem fact46 : Finite Bool :=
  have h85 : Finite Bool := inferInstance
  let : Finite Bool := h85
  (by
    let X := Bool
    let h_finite := h85
    exact (inferInstance))
theorem fact47 : CompactSpace Bool :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact48 : CompactSpace (ℕ → Bool) :=
  propLogic81 _ _ fact47 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact49 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact50 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h89 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h88 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact49 h89
    exact h88
theorem fact51 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact52 : CompletelyRegularSpace Bool :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact53 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic81 _ _ fact52 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact54 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic41 _ _ fact42 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact55 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic93 _ _ fact47 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact56 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact57 : T2Space Bool :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact58 : T2Space (ℕ → Bool) :=
  propLogic81 _ _ fact57 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact59 : TopologyByExample.MetacompactSpace (ℕ → Bool) :=
  propLogic8 _ _ _ fact55 fact58 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℕ → Bool)))
theorem fact60 : TopologyByExample.CountablyMetacompactSpace (ℕ → Bool) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℕ → Bool)))
theorem fact61 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic94 _ _ fact41 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact62 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact63 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact64 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact65 : FirstCountableTopology (ℕ → Bool) :=
  propLogic81 _ _ fact64 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact66 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact67 : TotallySeparatedSpace Bool :=
  propLogic95 _ _ _ fact66 fact42 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact68 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
theorem fact69 : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic81 _ _ fact68 («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
theorem fact70 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact71 : T0Space Bool :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition72 : Nonempty Bool := by
  have h131 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h131
  have h130 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h131
    exact (inferInstance))
  exact h130
theorem fact73 : TopologyByExample.HasClosedPoint Bool :=
  have _h132 : Nonempty Bool := condition72
  propLogic3 _ _ _ fact47 fact71 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact74 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic96 _ _ fact73 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact75 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic11 _ _ _ fact40 fact41 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact76 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic25 _ _ fact75 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact77 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic97 _ _ _ fact43 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact78 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact77 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact79 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic98 _ _ _ fact42 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact80 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic81 _ _ fact56 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact81 : NormalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact82 : ParacompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact83 : RegularSpace Bool :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact84 : RegularSpace (ℕ → Bool) :=
  propLogic81 _ _ fact83 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact85 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic94 _ _ fact41 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact86 : SecondCountableTopology (ℕ → Bool) :=
  propLogic81 _ _ fact63 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact87 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem fact88 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogic41 _ _ fact87 («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
theorem fact89 : T0Space (ℕ → Bool) :=
  propLogic81 _ _ fact71 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact90 : T1Space Bool :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact91 : T1Space (ℕ → Bool) :=
  propLogic81 _ _ fact90 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact92 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact93 : TotallyDisconnectedSpace Bool :=
  propLogic99 _ _ _ _ fact47 fact62 fact92 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact94 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic81 _ _ fact93 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact95 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic2 _ _ fact93 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact96 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic81 _ _ fact95 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact97 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic81 _ _ fact67 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact98 : T25Space Bool :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact99 : T25Space (ℕ → Bool) :=
  propLogic81 _ _ fact98 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact100 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact101 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic81 _ _ fact100 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact102 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h191 : Countable ℕ := inferInstance
  let : Countable ℕ := h191
  have h192 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h192
  (by
    let X := ℕ
    let h_countable := h191
    let h_infinite := h192
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact103 : ¬(TopologyByExample.ArcConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ fact102 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact104 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℕ)) :=
  have h195 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h195
  (by
    let X := ℕ
    let h_infinite := h195
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact105 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact106 : TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_slh
theorem fact107 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact108 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic37 _ _ _ fact106 fact107 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (CofiniteTopology ℕ)))
theorem fact109 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h203 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h203
  (by
    let X := ℕ
    let h_infinite := h203
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact110 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact109 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact111 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact102 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact112 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic15 _ _ _ fact110 fact111 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact113 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ fact112 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact114 : Countable (CofiniteTopology ℕ) :=
  have h211 : Countable ℕ := inferInstance
  let : Countable ℕ := h211
  (by
    let X := ℕ
    let h_countable := h211
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact115 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h214 : Countable ℕ := inferInstance
  let : Countable ℕ := h214
  (by
    let X := ℕ
    let h_countable := h214
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact116 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact117 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h217 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h217
  (by
    let X := ℕ
    let h_infinite := h217
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition118 : Nonempty (CofiniteTopology ℕ) := by
  have h219 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h219
  have h218 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h219
    exact (inferInstance))
  exact h218
theorem fact119 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h220 : Nonempty (CofiniteTopology ℕ) := condition118
  propLogic100 _ _ _ _ _ _ fact105 fact115 fact116 fact117 fact107 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact120 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic27 _ _ _ fact114 fact119 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact121 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h224 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h224
  (by
    let X := ℕ
    let h_infinite := h224
    exact (inferInstance))
theorem fact122 : TopologyByExample.MetacompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ _ fact114 fact116 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (CofiniteTopology ℕ)))
theorem fact123 : TopologyByExample.CountablyMetacompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (CofiniteTopology ℕ)))
theorem fact124 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact125 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h234 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h234
  (by
    let X := ℕ
    let h_infinite := h234
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact126 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact127 : ¬(TopologyByExample.FunctionallyHausdorffSpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ fact126 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact128 : TopologyByExample.HasClosedPoint (CofiniteTopology ℕ) :=
  have _h238 : Nonempty (CofiniteTopology ℕ) := condition118
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact129 : ¬(TopologyByExample.HasDispersionPoint (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (CofiniteTopology ℕ)))
theorem fact130 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic11 _ _ _ fact121 fact102 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact131 : ¬(TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ fact130 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact132 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact133 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ fact125 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact134 : ParacompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact135 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact113 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact136 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact137 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic27 _ _ _ fact136 fact126 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact138 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact139 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ fact138 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact140 : ¬(TopologyByExample.ScatteredSpace (CofiniteTopology ℕ)) :=
  propLogic37 _ _ _ fact136 fact139 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact141 : ¬(Subsingleton (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℕ)))
theorem fact142 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic12 _ _ _ fact121 fact124 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact143 : TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ _ fact114 fact116 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact144 : ¬(TotallySeparatedSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact145 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.arcConnectedSpace
theorem fact146 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.locallyArcConnectedSpace
theorem fact147 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteWithDiscreteTail) := TopologyByExample.CofiniteWithDiscreteTail.not_countablyMetacompactSpace
theorem fact148 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact149 : ¬(TopologyByExample.FullyT4Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact150 : ¬(DiscreteTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic7 _ _ fact149 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact151 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic37 _ _ _ fact146 fact150 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact152 : ¬(CountablyCompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic7 _ _ fact148 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact153 : ¬(CompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic7 _ _ fact152 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact154 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact155 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic7 _ _ fact154 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact156 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic7 _ _ fact155 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact157 : PreirreducibleSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.preirreducibleSpace
theorem fact158 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic2 _ _ fact157 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact159 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact160 : T1Space TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.t1Space
theorem fact161 : ¬(∀ s : Set TopologyByExample.CofiniteWithDiscreteTail, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic14 _ _ _ fact160 fact152 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)) (h2 := h2))
theorem fact162 : ¬(NormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic32 _ _ _ fact159 fact161 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact163 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic7 _ _ fact162 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact164 : ¬(IndiscreteTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic7 _ _ fact154 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact165 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic13 _ _ _ fact158 fact164 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact166 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic2 _ _ fact145 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact167 : PreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact168 : ¬(Subsingleton TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact169 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic27 _ _ _ fact158 fact168 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition170 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := by
  have h310 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := inferInstance
  exact h310
theorem fact171 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteWithDiscreteTail :=
  have _h311 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := condition170
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact172 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact173 : LocallyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic2 _ _ fact157 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact174 : LocallyPathConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic2 _ _ fact146 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact175 : ¬(ParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact176 : ¬(RegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic12 _ _ _ fact157 fact164 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact177 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic9 _ _ _ fact146 fact150 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact178 : ¬(T2Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic12 _ _ _ fact157 fact168 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact179 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic12 _ _ _ fact167 fact150 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact180 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic10 _ _ _ fact174 fact150 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact181 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact182 : ¬(T25Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact178 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact183 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic12 _ _ _ fact173 fact154 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact184 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
theorem fact185 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic7 _ _ fact184 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact186 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact187 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
theorem fact188 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact187 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact189 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact190 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact187 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact191 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact192 : T2Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
theorem fact193 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic8 _ _ _ fact190 fact192 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact194 : T1Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
theorem fact195 : R0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CompleteErdos)))
theorem fact196 : CompletelyRegularSpace TopologyByExample.CompleteErdos :=
  propLogic8 _ _ _ fact193 fact195 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact197 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact198 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
theorem fact199 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic7 _ _ fact198 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact200 : ¬(PreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic37 _ _ _ fact197 fact199 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact201 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact202 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact203 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.CompleteErdos)))
theorem fact204 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_hasIsolatedPoint
theorem fact205 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic32 _ _ _ fact197 fact199 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact206 : ¬(LocallyPathConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact207 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic7 _ _ fact206 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact208 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact200 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact209 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact187 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact210 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdos) :=
  propLogic49 _ _ _ fact187 fact198 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition211 : Nonempty TopologyByExample.CompleteErdos := by
  have h383 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  exact h383
theorem fact212 : ¬(Subsingleton TopologyByExample.CompleteErdos) :=
  have _h384 : Nonempty TopologyByExample.CompleteErdos := condition211
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompleteErdos)))
theorem fact213 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic49 _ _ _ fact203 fact212 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CompleteErdos)))
theorem fact214 : T0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompleteErdos)))
theorem fact215 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact197 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact216 : T25Space TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CompleteErdos)))
theorem fact217 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact218 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact219 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact220 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact219 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact221 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ fact220 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact222 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ fact221 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact223 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact224 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ _ fact218 fact223 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact225 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact226 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact217 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact227 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact226 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact228 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact229 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact228 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact230 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact229 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact231 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact232 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact218 fact231 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact233 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ fact232 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact234 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact235 : T0Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact236 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ _ fact225 fact235 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition237 : Nonempty TopologyByExample.ContinuumCube := by
  have h424 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h424
theorem fact238 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h425 : Nonempty TopologyByExample.ContinuumCube := condition237
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact239 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact240 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact239 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact241 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact242 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ _ fact218 fact223 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact243 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact218 fact231 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact244 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact242 fact243 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact245 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ContinuumCube) :=
  propLogic15 _ _ _ fact241 fact244 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact246 : ParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact247 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact248 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic8 _ _ _ fact223 fact247 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact249 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact227 fact233 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact250 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic10 _ _ _ fact240 fact233 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact251 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact249 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact252 : T25Space TopologyByExample.ContinuumCube :=
  propLogic30 _ _ _ fact235 fact248 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact253 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact241 fact220 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact254 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.totallyPathDisconnectedSpace
theorem fact255 : ¬(Subsingleton TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_subsingleton
theorem fact256 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic13 _ _ _ fact254 fact255 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact257 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic7 _ _ fact256 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact258 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
theorem fact259 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact258 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact260 : ¬(CountablyCompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic7 _ _ fact259 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact261 : ¬(CompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic7 _ _ fact260 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact262 : LocallyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.locallyConnectedSpace
theorem fact263 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.stronglyConnectedSpace
theorem fact264 : PreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact265 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic11 _ _ _ fact264 fact256 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact266 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic15 _ _ _ fact262 fact265 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact267 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact256 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact268 : ¬(NormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic15 _ _ _ fact263 fact267 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact269 : ¬(CompletelyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic7 _ _ fact268 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact270 : T1Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact254 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact271 : T0Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact272 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic27 _ _ _ fact263 fact255 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact273 : ¬(CompletelyRegularSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic37 _ _ _ fact271 fact272 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact274 : ¬(DiscreteTopology TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic49 _ _ _ fact264 fact255 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition275 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := by
  have h488 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := inferInstance
  exact h488
theorem fact276 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTPDRudinBernstein.Space :=
  have _h489 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := condition275
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact277 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic15 _ _ _ fact262 fact256 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact278 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic7 _ _ fact265 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact279 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact280 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic7 _ _ fact279 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact281 : ¬(ParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact282 : RegularSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.regularSpace
theorem fact283 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic12 _ _ _ fact264 fact255 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact284 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic15 _ _ _ fact270 fact283 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact285 : T25Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic30 _ _ _ fact271 fact282 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact286 : T2Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact287 : ¬(TotallySeparatedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact272 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact288 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic35 _ _ _ fact271 fact287 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact289 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact238 fact217 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact290 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic50 _ _ _ fact238 fact219 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact291 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ fact238 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact292 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic51 _ _ _ fact238 fact241 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact293 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic51 _ _ _ fact238 fact240 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact294 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ fact238 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact295 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic7 _ _ fact294 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))))
theorem fact296 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ fact238 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact297 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact298 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition299 : Nonempty TopologyByExample.IntegerBroom := by
  have h531 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h531
theorem fact300 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h532 : Nonempty TopologyByExample.IntegerBroom := condition299
  propLogic3 _ _ _ fact297 fact298 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact301 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic18 _ _ fact300 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact302 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic101 _ _ _ fact300 fact297 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact303 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact304 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic102 _ _ _ fact300 fact303 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact305 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact306 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact305 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact307 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact306 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact308 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic102 _ _ _ fact300 fact307 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact309 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact310 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact309 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact311 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact310 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact312 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic101 _ _ _ fact300 fact311 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact313 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact297 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact314 : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact313 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact315 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact314 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact316 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic101 _ _ _ fact300 fact315 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact317 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact297 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact318 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic103 _ _ _ fact300 fact317 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact319 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic104 _ _ _ fact300 fact306 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact320 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic32 _ _ _ fact318 fact319 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact321 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact320 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact322 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic7 _ _ fact321 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact323 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic19 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact324 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact301 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact325 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact326 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic104 _ _ _ fact300 fact325 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact327 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact309 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact328 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic103 _ _ _ fact300 fact327 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact329 : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact297 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact330 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic103 _ _ _ fact300 fact329 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact331 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic54 _ _ fact300 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.IntegerBroom)))
theorem fact332 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact331 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact333 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic19 _ («conditional_rule.wedge-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact334 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact335 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h597 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h596 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact334 h597
    exact h596
theorem fact336 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition337 : Nonempty TopologyByExample.OpenLongRay := by
  have h599 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h599
theorem fact338 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h600 : Nonempty TopologyByExample.OpenLongRay := condition337
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact339 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic26 _ _ fact338 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact340 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact341 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h606 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h605 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact340 h606
    exact h605
theorem fact342 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact341 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition343 : Nonempty TopologyByExample.LongLine := by
  have h608 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h608
theorem fact344 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h609 : Nonempty TopologyByExample.LongLine := condition343
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact345 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact346 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact347 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogic6 _ _ _ fact341 fact346 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact348 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic105 _ _ _ _ _ fact339 fact344 fact345 fact347 («conditional_rule.wedge-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact349 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ fact333 fact348 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact350 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic18 _ _ fact333 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact351 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact352 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic106 _ _ _ _ _ fact339 fact344 fact351 («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact353 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic50 _ _ _ fact333 fact352 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact354 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact355 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact356 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact355 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact357 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact356 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact358 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic107 _ _ _ _ _ fact339 fact344 fact354 fact357 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact359 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic51 _ _ _ fact333 fact358 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact360 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact361 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic108 _ _ _ _ _ fact339 fact344 fact360 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact362 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic52 _ _ _ fact333 fact361 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact363 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic15 _ _ _ fact359 fact362 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact364 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h639 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h638 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact334 h639
    exact h638
theorem fact365 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact366 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ _ _ fact364 fact335 fact365 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact367 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h642 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h641 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact340 h642
    exact h641
theorem fact368 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic105 _ _ _ _ _ fact339 fact344 fact366 fact367 («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact369 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ fact333 fact368 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact370 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact371 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact370 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact372 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact373 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact372 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact374 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic24 _ _ _ fact371 fact373 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact375 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact346 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact376 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic105 _ _ _ _ _ fact339 fact344 fact374 fact375 («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact377 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ fact333 fact376 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact378 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic19 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact379 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact378 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact380 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact379 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact381 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact380 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact382 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact383 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact382 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact384 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact383 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact385 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact384 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact386 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic105 _ _ _ _ _ fact339 fact344 fact381 fact385 («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact387 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic53 _ _ _ fact333 fact386 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact388 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic54 _ _ fact333 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact389 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact388 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact390 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic54 _ _ fact333 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact391 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact390 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact392 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact391 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact393 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact392 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact394 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact393 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact395 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact350 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact396 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic54 _ _ fact333 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact397 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact398 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic21 _ _ fact397 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact399 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic108 _ _ _ _ _ fact339 fact344 fact398 («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact400 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic52 _ _ _ fact333 fact399 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact401 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact400 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact402 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic23 _ _ _ _ fact335 fact365 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact403 : NormalSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact367 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact404 : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic107 _ _ _ _ _ fact339 fact344 fact402 fact403 («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact405 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic51 _ _ _ fact333 fact404 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact406 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact383 fact351 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact407 : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic109 _ _ _ _ _ fact339 fact344 fact406 («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact408 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic52 _ _ _ fact333 fact407 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact409 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact345 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact410 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic107 _ _ _ _ _ fact339 fact344 fact409 fact346 («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact411 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic51 _ _ _ fact333 fact410 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact412 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact390 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact413 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic54 _ _ fact333 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact414 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic54 _ _ fact333 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact415 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact414 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact416 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact415 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact417 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact418 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h733 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h733
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h733
    exact (not_subsingleton X))
theorem fact419 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic27 _ _ _ fact417 fact418 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact420 : Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic0 _ _ fact417 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (WithTopology Bool ⊤)))
theorem fact421 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact422 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact423 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact422 fact418 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact424 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ fact423 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact425 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic15 _ _ _ fact417 fact424 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact426 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact422 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact427 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact426 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact428 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact422 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact429 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact428 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact430 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact422 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact431 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact432 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact426 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact433 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact432 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact434 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic15 _ _ _ fact422 fact418 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact435 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact422 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact436 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact435 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact437 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic27 _ _ _ fact436 fact418 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact438 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact422 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact439 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic14 _ _ _ fact438 fact419 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact440 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact422 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact441 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact440 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact442 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact422 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact443 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact442 fact419 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact444 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ fact443 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact445 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact438 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact446 : ParacompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact447 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact429 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact448 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact449 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact423 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact450 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact430 fact434 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact451 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact440 fact434 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact452 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact443 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact453 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact443 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact454 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic18 _ _ fact339 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact455 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic18 _ _ fact339 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact456 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic51 _ _ _ fact339 fact354 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact457 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic52 _ _ _ fact339 fact360 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact458 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic15 _ _ _ fact456 fact457 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact459 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic53 _ _ _ fact339 fact366 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact460 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic23 _ _ _ _ fact335 fact365 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact461 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic53 _ _ _ fact339 fact460 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact462 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic53 _ _ _ fact339 fact374 («conditional_rule.indiscrete-tail-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact463 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic53 _ _ _ fact339 fact381 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact464 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic54 _ _ fact339 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact465 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact464 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact466 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic51 _ _ _ fact339 fact409 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact467 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic10 _ _ _ fact466 fact454 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact468 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact469 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact468 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact470 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic19 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact471 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact455 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact472 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic54 _ _ fact339 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact473 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic52 _ _ _ fact339 fact398 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact474 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact473 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact475 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic51 _ _ _ fact339 fact402 («conditional_rule.indiscrete-tail-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact476 : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact378 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact477 : ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic51 _ _ _ fact339 fact476 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact478 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic23 _ _ _ _ fact335 fact365 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact479 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic51 _ _ _ fact339 fact478 («conditional_rule.indiscrete-tail-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact480 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic54 _ _ fact339 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact481 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact480 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact482 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic54 _ _ fact339 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact483 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact480 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact484 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic54 _ _ fact339 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact485 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact484 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact486 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact487 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact488 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_biconnected
theorem fact489 : ¬(Subsingleton TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact488 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact490 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic27 _ _ _ fact487 fact489 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact491 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.IntegerBroom)) := TopologyByExample.IntegerBroom.not_not_isMeagre_univ
theorem fact492 : ¬(BaireSpace TopologyByExample.IntegerBroom) :=
  have _h871 : Nonempty TopologyByExample.IntegerBroom := condition299
  propLogic7 _ _ fact491 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.IntegerBroom)))
theorem fact493 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.IntegerBroom)))
theorem fact494 : ¬(DiscreteTopology TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact325 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact495 : TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact309 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact496 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom) :=
  propLogic27 _ _ _ fact495 fact489 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact497 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact488 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact498 : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact325 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact499 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact498 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact500 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact306 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact501 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact303 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact502 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IntegerBroom)))
theorem fact503 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic82 _ _ _ _ fact487 fact327 fact501 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact504 : ¬(T2Space TopologyByExample.IntegerBroom) :=
  propLogic32 _ _ _ fact317 fact306 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact505 : ¬(TotallyDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.IntegerBroom)))
theorem fact506 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic35 _ _ _ fact310 fact489 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact507 : ¬(TotallySeparatedSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact504 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact508 : ¬(T25Space TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact504 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact509 : ¬(ZeroDimensionalSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact307 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact510 : ¬(AlexandrovDiscrete TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_alexandrovDiscrete
theorem fact511 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_biconnectedSpace
theorem fact512 : CompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.CompactParacompactProfiles.khalimskyOmegaOne_compactSpace
theorem fact513 : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
theorem fact514 : PreconnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
theorem fact515 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
theorem fact516 : ¬(LocallyPathConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic11 _ _ _ fact514 fact515 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact517 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic15 _ _ _ fact513 fact516 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact518 : ¬(NormalSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_normalSpace
theorem fact519 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact518 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact520 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.scatteredSpace
theorem fact521 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic110 _ _ _ _ fact512 fact514 fact520 (fun _ _ _ ↦ «conditional_rule.compact-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact522 : ¬(IndiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact515 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact523 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic13 _ _ _ fact521 fact522 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact524 : CountablyCompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.countablyCompactSpace
theorem fact525 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact526 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic0 _ _ fact525 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact527 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic9 _ _ _ fact513 fact510 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact528 : ¬(DiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact527 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact529 : ¬(Subsingleton TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact511 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact530 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic27 _ _ _ fact521 fact529 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact531 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact516 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact532 : ¬(T2Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic12 _ _ _ fact512 fact518 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact533 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact532 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact534 : ParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic2 _ _ fact512 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact535 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact519 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact536 : ¬(RegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic9 _ _ _ fact534 fact518 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact537 : T0Space TopologyByExample.KhalimskyOmegaOne :=
  propLogic2 _ _ fact520 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact538 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_totallyPathDisconnectedSpace
theorem fact539 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact538 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact540 : ¬(T1Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic11 _ _ _ fact520 fact539 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact541 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact532 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact542 : ¬(T25Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact532 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact543 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.hasDispersionPoint
theorem fact544 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact543 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact545 : ¬(CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) := TopologyByExample.KnasterRudinBouquet.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact546 : ¬(∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) := by
  have h959 : (∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) := by
    clear * -
    let X : Type _ := TopologyByExample.KnasterRudinBouquet
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet)
  have h958 : ¬(∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) := propLogic1 (CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) (∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) fact545 h959
  exact h958
theorem fact547 : ¬(DiscreteTopology TopologyByExample.KnasterRudinBouquet) :=
  propLogic7 _ _ fact546 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact548 : ¬(Subsingleton TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact547 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact549 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic27 _ _ _ fact544 fact548 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact550 : T2Space TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.t2Space
theorem fact551 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterRudinBouquet) := TopologyByExample.KnasterRudinBouquet.not_countablyMetacompactSpace
theorem fact552 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact551 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact553 : ¬(SigmaCompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic32 _ _ _ fact550 fact552 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact554 : ¬(CompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic7 _ _ fact553 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact555 : ¬(PerfectlyNormalSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact545 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact556 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic7 _ _ fact555 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact557 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic7 _ _ fact556 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact558 : NormalSpace TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.normalSpace
theorem fact559 : T1Space TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact550 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact560 : R0Space TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact559 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact561 : CompletelyRegularSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic8 _ _ _ fact558 fact560 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact562 : PreconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic2 _ _ fact544 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact563 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact551 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact564 : T0Space TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact559 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact565 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic3 _ _ _ fact561 fact564 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterRudinBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition566 : Nonempty TopologyByExample.KnasterRudinBouquet := by
  have h990 : Nonempty TopologyByExample.KnasterRudinBouquet := inferInstance
  exact h990
theorem fact567 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterRudinBouquet :=
  have _h991 : Nonempty TopologyByExample.KnasterRudinBouquet := condition566
  propLogic0 _ _ fact559 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact568 : ¬(IndiscreteTopology TopologyByExample.KnasterRudinBouquet) :=
  propLogic7 _ _ fact555 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact569 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic12 _ _ _ fact544 fact547 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact570 : ¬(LocallyConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic111 _ _ _ _ _ fact564 fact558 fact543 fact545 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact571 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic30 _ _ _ fact559 fact544 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact572 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic14 _ _ _ fact571 fact547 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact573 : ¬(ParacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact563 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact574 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic10 _ _ _ fact560 fact568 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact575 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic44 _ _ _ _ fact543 fact572 fact574 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterRudinBouquet)) (h3 := h3))
theorem fact576 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic12 _ _ _ fact562 fact547 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact577 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic15 _ _ _ fact559 fact576 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact578 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic11 _ _ _ fact558 fact574 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact579 : ¬(TotallySeparatedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact576 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact580 : T25Space TopologyByExample.KnasterRudinBouquet :=
  propLogic2 _ _ fact565 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact581 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic12 _ _ _ fact562 fact568 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact582 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact583 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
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
    have h1023 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact582 h1024
    exact h1023
theorem fact584 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact583 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact585 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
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
    have h1028 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact582 h1029
    exact h1028
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact586 : T2Space TopologyByExample.LexicographicHilbertCube := by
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
    have h1027 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact585 h1030
    exact h1027
theorem fact587 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact583 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact588 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact586 fact587 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact589 : BaireSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact584 fact588 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact590 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact591 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact590 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact592 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact593 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact594 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact593 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact595 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic48 _ _ _ _ fact591 fact592 fact594 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact596 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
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
    have h1041 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact585 h1042
    exact h1041
theorem fact597 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact588 fact587 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact598 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact599 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact584 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact600 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact599 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact601 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact593 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact602 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic12 _ _ _ fact583 fact601 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact603 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic7 _ _ fact602 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact604 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact605 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact591 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact606 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ _ fact597 fact605 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition607 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h1060 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h1060
theorem fact608 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h1061 : Nonempty TopologyByExample.LexicographicHilbertCube := condition607
  propLogic0 _ _ fact591 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact609 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact595 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact610 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact595 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact611 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic71 _ _ _ _ fact598 fact591 fact610 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact612 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact593 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact613 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact583 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact614 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact613 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact615 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact596 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact616 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ _ fact614 fact612 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact617 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic12 _ _ _ fact598 fact603 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact618 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic30 _ _ _ fact605 fact588 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact619 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact620 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic7 _ _ fact619 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact621 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic7 _ _ fact620 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact622 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLine) :=
  propLogic37 _ _ _ fact355 fact621 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact623 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongLine) :=
  propLogic7 _ _ fact620 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact624 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact625 : RegularSpace TopologyByExample.LongLine :=
  propLogic8 _ _ _ fact341 fact624 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact626 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic8 _ _ _ fact625 fact624 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact627 : ¬(Finite TopologyByExample.LongLine) :=
  propLogic1 _ _ fact351 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact628 : T0Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact629 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLine :=
  propLogic3 _ _ _ fact626 fact628 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LongLine)))
theorem fact630 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LongLine) :=
  propLogic1 _ _ fact622 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LongLine)))
theorem fact631 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic7 _ _ fact619 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact632 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLine) :=
  propLogic9 _ _ _ fact355 fact621 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact633 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLine) :=
  propLogic35 _ _ _ fact626 fact631 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact634 : ¬(Subsingleton TopologyByExample.LongLine) :=
  propLogic1 _ _ fact627 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.LongLine)))
theorem fact635 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic12 _ _ _ fact375 fact621 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact636 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact356 fact621 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact637 : ¬(TotallySeparatedSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact635 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact638 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact344 fact351 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact639 : T25Space TopologyByExample.LongLine :=
  propLogic30 _ _ _ fact628 fact625 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact640 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic12 _ _ _ fact375 fact631 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact641 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NaturalsContinuumPower := TopologyByExample.natPower_admitsTopologicalGroupStructure
theorem fact642 : ∃ s : Set TopologyByExample.NaturalsContinuumPower, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.NaturalsContinuumPower.closedDiscreteContinuum
theorem fact643 : ¬(FirstCountableTopology TopologyByExample.NaturalsContinuumPower) := TopologyByExample.NaturalsContinuumPower.not_firstCountableTopology
theorem fact644 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic1 _ _ fact643 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact645 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic7 _ _ fact644 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact646 : TopologicalSpace.SeparableSpace TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.separableSpace
theorem fact647 : ¬(NormalSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic46 _ _ _ fact646 fact642 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.NaturalsContinuumPower)) (h2 := h2))
theorem fact648 : ¬(CompletelyNormalSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic7 _ _ fact647 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact649 : ZeroDimensionalSpace TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.zeroDimensionalSpace
theorem fact650 : CompletelyRegularSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact649 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact651 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.NaturalsContinuumPower) := TopologyByExample.NaturalsPowerMetacompact.not_countablyMetacompactContinuum
theorem fact652 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic1 _ _ fact651 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact653 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NaturalsContinuumPower) := TopologyByExample.NaturalsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact654 : ¬(DiscreteTopology TopologyByExample.NaturalsContinuumPower) :=
  propLogic7 _ _ fact653 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact655 : T2Space TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.t2Space
theorem fact656 : T1Space TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact655 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact657 : T0Space TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact656 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact658 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic3 _ _ _ fact650 fact657 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.NaturalsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact659 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NaturalsContinuumPower) := by
  intro h
  exact TopologyByExample.NaturalsContinuumPower.no_isolated_point h.exists_isOpen_singleton
theorem fact660 : ¬(ParacompactSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic1 _ _ fact652 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact661 : ¬(PerfectlyNormalSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic1 _ _ fact652 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact662 : RegularSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic2 _ _ fact650 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact663 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic66 _ _ _ fact659 fact641 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (TopologyByExample.NaturalsContinuumPower)) (h2 := h2))
theorem fact664 : TotallySeparatedSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic5 _ _ _ fact649 fact657 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact665 : TotallyDisconnectedSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact664 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact666 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic2 _ _ fact665 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact667 : T25Space TopologyByExample.NaturalsContinuumPower :=
  propLogic30 _ _ _ fact657 fact662 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact668 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_biconnectedSpace
theorem fact669 : ¬(CompactSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_compactSpace
theorem fact670 : CountablyCompactSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.countablyCompactSpace
theorem fact671 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic10 _ _ _ fact670 fact669 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact672 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic7 _ _ fact671 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact673 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic7 _ _ fact672 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact674 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.ultraconnectedSpace
theorem fact675 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact674 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact676 : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact669 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact677 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic13 _ _ _ fact675 fact676 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact678 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact674 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact679 : PreconnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact678 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact680 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic2 _ _ fact670 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact681 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact680 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact682 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_locallyConnectedSpace
theorem fact683 : ¬(DiscreteTopology TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic7 _ _ fact682 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact684 : ¬(Subsingleton TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact668 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact685 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic27 _ _ _ fact675 fact684 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact686 : ¬(TopologyByExample.HasClosedPoint TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic14 _ _ _ fact674 fact669 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact687 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact682 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact688 : ¬(R0Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic14 _ _ _ fact674 fact676 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact689 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic7 _ _ fact688 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact690 : ¬(RegularSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact688 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact691 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.scatteredSpace
theorem fact692 : T0Space TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition693 : Nonempty TopologyByExample.OmegaOneTailOmegaOne := by
  have h1196 : Nonempty TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.nonempty
  exact h1196
theorem fact694 : ¬(T1Space TopologyByExample.OmegaOneTailOmegaOne) :=
  have _h1197 : Nonempty TopologyByExample.OmegaOneTailOmegaOne := condition693
  propLogic1 _ _ fact686 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact695 : ¬(T2Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact694 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact696 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact694 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact697 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic35 _ _ _ fact678 fact684 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact698 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact685 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact699 : ¬(T25Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact695 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact700 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact677 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact701 : CompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic19 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact702 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact703 : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact702 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact704 : ¬(PerfectlyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic21 _ _ fact703 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact705 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic7 _ _ fact704 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact706 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic7 _ _ fact705 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact707 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact708 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic35 _ _ _ fact707 fact702 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact709 : ¬(CompletelyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic21 _ _ fact708 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact710 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact711 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact712 : CompletelyRegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic23 _ _ _ _ fact710 fact711 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact713 : TopologicalSpace.SeparableSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact714 : ∀ S : Set (Set TopologyByExample.MADPsiSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact713 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MADPsiSpace)))
theorem fact715 : ∀ S : Set (Set (OnePoint (TopologyByExample.MADPsiSpace))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic20 _ _ fact714 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.MADPsiSpace)))
theorem fact716 : CountablyCompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic2 _ _ fact701 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact717 : TopologyByExample.CountablyParacompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic2 _ _ fact716 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact718 : TopologyByExample.CountablyMetacompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic0 _ _ fact717 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact719 : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyCompactSpace
theorem fact720 : ¬(CompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact719 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact721 : ¬(DiscreteTopology (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic25 _ _ fact720 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact722 : FirstCountableTopology TopologyByExample.MADPsiSpace := inferInstance
theorem fact723 : FrechetUrysohnSpace TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact722 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact724 : SequentialSpace TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact723 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.MADPsiSpace)))
theorem fact725 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact702 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact726 : ¬(DiscreteTopology TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact725 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MADPsiSpace)))
theorem fact727 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MADPsiSpace) :=
  propLogic9 _ _ _ fact724 fact726 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact728 : ¬(ExtremallyDisconnected TopologyByExample.MADPsiSpace) :=
  propLogic37 _ _ _ fact710 fact727 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact729 : ¬(ExtremallyDisconnected (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic21 _ _ fact728 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact730 : ¬(TopologyByExample.FSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic82 _ _ _ _ fact712 fact715 fact729 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (h3 := h3))
theorem fact731 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact732 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact731 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact733 : T0Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic20 _ _ fact732 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact734 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic3 _ _ _ fact712 fact733 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact735 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact736 : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic37 _ _ _ fact735 fact703 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact737 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact736 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact738 : ¬(LocallyPathConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic21 _ _ fact737 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact739 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic7 _ _ fact738 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact740 : ¬(LocallyConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic21 _ _ fact736 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact741 : NormalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic23 _ _ _ _ fact710 fact711 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact742 : RegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic23 _ _ _ _ fact710 fact711 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact743 : TopologyByExample.ScatteredSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic20 _ _ fact731 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.MADPsiSpace)))
theorem fact744 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic1 _ _ fact730 (fun _ ↦ «conditional_rule.strongly-connected-implies-f-space» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact745 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ fact710 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact746 : T1Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic20 _ _ fact745 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact747 : T2Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic28 _ _ _ fact710 fact711 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.MADPsiSpace)))
theorem fact748 : TotallyDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic4 _ _ _ fact743 fact746 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact749 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic2 _ _ fact748 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact750 : ZeroDimensionalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic112 _ _ _ fact735 fact711 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact751 : TotallySeparatedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic5 _ _ _ fact750 fact733 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact752 : T25Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic31 _ _ _ fact710 fact711 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact753 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.arcConnectedSpace
theorem fact754 : CompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic19 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact755 : ¬(T2Space TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_t2Space
theorem fact756 : ¬(T2Space TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic113 _ _ _ fact755 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact757 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic7 _ _ fact756 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact758 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic7 _ _ fact757 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact759 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
theorem fact760 : T1Space TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition761 : Nonempty TopologyByExample.HewittStarDoubledCircle := by
  have h1309 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  exact h1309
theorem fact762 : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarDoubledCircle :=
  have _h1310 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition761
  propLogic0 _ _ fact760 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact763 : ¬(ParacompactSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
theorem fact764 : ¬(CompactSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic7 _ _ fact763 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact765 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic10 _ _ _ fact762 fact764 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact766 : ¬(NormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic15 _ _ _ fact759 fact765 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact767 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic21 _ _ fact766 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact768 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.arcConnectedSpace
theorem fact769 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact770 : ¬(IndiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic49 _ _ _ fact768 fact769 (fun _ _ ↦ «conditional_rule.indiscrete-arc-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact771 : ¬(CompletelyRegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic13 _ _ _ fact759 fact770 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact772 : ¬(CompletelyRegularSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact771 («conditional_rule.one-point-compactification-completely-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact773 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.stronglyConnectedSpace
theorem fact774 : PreconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic0 _ _ fact773 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact775 : CountablyCompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2 _ _ fact754 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact776 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2 _ _ fact775 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact777 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic0 _ _ fact776 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact778 : ¬(DiscreteTopology TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact764 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact779 : ¬(T25Space TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic113 _ _ _ fact755 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact780 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic7 _ _ fact779 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact781 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic96 _ _ fact762 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact782 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) := TopologyByExample.OpcHewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact783 : LocallyPathConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact784 : LocallyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic0 _ _ fact783 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact785 : ¬(NormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic114 _ _ _ _ fact760 fact755 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact786 : ParacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2 _ _ fact754 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact787 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2 _ _ fact753 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact788 : ¬(CompletelyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic7 _ _ fact766 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact789 : ¬(PerfectlyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact788 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact790 : ¬(PerfectlyNormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact789 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact791 : T0Space TopologyByExample.HewittStarDoubledCircle :=
  propLogic0 _ _ fact760 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact792 : ¬(T25Space TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact755 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact793 : ¬(RegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic27 _ _ _ fact791 fact792 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact794 : ¬(RegularSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact793 («conditional_rule.one-point-compactification-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact795 : PreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic0 _ _ fact759 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact796 : ¬(DiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic7 _ _ fact769 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact797 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic12 _ _ _ fact795 fact796 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact798 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic15 _ _ _ fact760 fact797 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact799 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic41 _ _ fact798 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact800 : T0Space TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic81 _ _ fact791 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact801 : T1Space TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic81 _ _ fact760 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact802 : ¬(TotallyDisconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact797 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact803 : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact804 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic10 _ _ _ fact803 fact796 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact805 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact804 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact806 : ¬(TotallySeparatedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact755 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact807 : ¬(TotallySeparatedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact806 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact808 : ¬(ZeroDimensionalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic35 _ _ _ fact791 fact806 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact809 : ¬(ZeroDimensionalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic25 _ _ fact808 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact810 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact811 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact812 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact811 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact813 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ _ fact810 fact812 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition814 : Nonempty TopologyByExample.KirchSpace := by
  have h1394 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h1394
theorem fact815 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1395 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic18 _ _ fact813 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact816 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact817 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1400 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic16 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact818 : R0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact812 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact819 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact820 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact819 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact821 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact820 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact822 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic32 _ _ _ fact818 fact821 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact823 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact822 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact824 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic41 _ _ fact823 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact825 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1415 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic16 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact826 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact827 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem fact828 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic0 _ _ fact827 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))))
theorem fact829 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1424 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic16 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact830 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1427 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic16 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.KirchSpace)))
theorem fact831 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact832 : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogic0 _ _ fact810 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem fact833 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact834 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
theorem fact835 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1437 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic1 _ _ fact834 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact836 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic49 _ _ _ fact833 fact835 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact837 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic35 _ _ _ fact832 fact836 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact838 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic115 _ _ _ fact837 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact839 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact840 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic81 _ _ fact839 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact841 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic14 _ _ _ fact813 fact836 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact842 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic41 _ _ fact841 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact843 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1449 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic16 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact844 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact845 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem fact846 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact847 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1458 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic16 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact848 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1461 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic16 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact849 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic59 _ _ _ fact834 fact835 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact850 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic41 _ _ fact849 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.KirchSpace)))
theorem fact851 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic19 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact852 : T0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact812 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact853 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic81 _ _ fact852 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact854 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1474 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact855 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1477 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KirchSpace)))
theorem fact856 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1480 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic16 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact857 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1483 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact858 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1486 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic16 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.KirchSpace)))
theorem fact859 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1489 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic16 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact860 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1492 : Nonempty TopologyByExample.KirchSpace := condition814
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KirchSpace)))
theorem fact861 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact862 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact863 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic19 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact864 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic0 _ _ fact863 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)))))
theorem fact865 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact866 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact867 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact866 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact868 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact869 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact868 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact870 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact869 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact871 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact870 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact872 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic32 _ _ _ fact867 fact871 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact873 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic41 _ _ fact872 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.IrregularLattice)))
theorem fact874 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)))) :=
  propLogic41 _ _ fact873 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact875 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic19 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact876 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact877 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic81 _ _ fact876 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.IrregularLattice)))
theorem fact878 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic81 _ _ fact877 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact879 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic19 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact880 : T0Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact876 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact881 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic81 _ _ fact880 («conditional_rule.open-extension-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact882 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic81 _ _ fact881 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact883 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact884 : TopologyByExample.ArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_arc
theorem fact885 : TopologyByExample.ArcConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ _ fact883 fact884 (fun _ _ ↦ «conditional_rule.product-arc-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact886 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact887 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact886 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact888 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact889 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h1542 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1542
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1542
    exact (not_subsingleton X))
theorem fact890 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic15 _ _ _ fact888 fact889 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact891 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic10 _ _ _ fact887 fact890 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition892 : Nonempty TopologyByExample.WarsawCircle := by
  have h1545 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h1545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition893 : Nonempty (WithTopology (ℝ) ⊤) := by
  have h1548 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1548
  have h1547 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1548
    exact (inferInstance))
  exact h1547
theorem fact894 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1546 : Nonempty TopologyByExample.WarsawCircle := condition892
  have _h1549 : Nonempty (WithTopology (ℝ) ⊤) := condition893
  propLogic73 _ _ _ fact891 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact895 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic116 _ _ _ fact885 fact894 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact896 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact897 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact896 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact898 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact897 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact899 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact898 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact900 : CompletelyNormalSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) :=
  have _h1560 : Nonempty (WithTopology (ℝ) ⊤) := condition893
  propLogic101 _ _ _ fact888 fact899 («conditional_rule.product-indiscrete-completely-normal» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact901 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic81 _ _ fact900 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition902 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := by
  have h1565 : Nonempty TopologyByExample.WarsawCircle := condition892
  let : Nonempty TopologyByExample.WarsawCircle := h1565
  have h1566 : Nonempty (WithTopology (ℝ) ⊤) := condition893
  let : Nonempty (WithTopology (ℝ) ⊤) := h1566
  have h1564 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := inferInstance
  exact h1564
theorem fact903 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1567 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition902
  propLogic16 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact904 : PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact905 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact906 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact907 : ¬(LocallyConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1575 : Nonempty TopologyByExample.WarsawCircle := condition892
  have _h1576 : Nonempty (WithTopology (ℝ) ⊤) := condition893
  propLogic76 _ _ _ fact906 («conditional_rule.product-locally-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact908 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  propLogic41 _ _ fact907 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact909 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact906 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact910 : ¬(LocallyPathConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1583 : Nonempty TopologyByExample.WarsawCircle := condition892
  have _h1584 : Nonempty (WithTopology (ℝ) ⊤) := condition893
  propLogic76 _ _ _ fact909 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact911 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  propLogic41 _ _ fact910 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact912 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact913 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact914 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1592 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition902
  propLogic16 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact915 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1595 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition902
  propLogic16 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact916 : TopologyByExample.ArcConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic117 _ _ _ _ fact438 fact347 fact636 («conditional_rule.product-ultraconnected-arc-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition917 : Nonempty (WithTopology Bool ⊤) := by
  have h1601 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1601
  have h1600 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1601
    exact (inferInstance))
  exact h1600
theorem fact918 : ¬(CompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1602 : Nonempty (WithTopology Bool ⊤) := condition917
  have _h1603 : Nonempty TopologyByExample.LongLine := condition343
  propLogic118 _ _ _ fact351 («conditional_rule.product-compact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact919 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1606 : Nonempty (WithTopology Bool ⊤) := condition917
  have _h1607 : Nonempty TopologyByExample.LongLine := condition343
  propLogic119 _ _ _ fact425 («conditional_rule.product-completely-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact920 : CompletelyRegularSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact429 fact626 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact921 : PreconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact430 fact375 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact922 : TopologyByExample.CountablyMetacompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic120 _ _ _ _ _ fact421 fact385 («conditional_rule.product-countably-metacompact-compact-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact923 : ¬(DiscreteTopology ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1616 : Nonempty TopologyByExample.LongLine := condition343
  propLogic21 _ _ fact434 («conditional_rule.product-discrete-first-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact924 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1619 : Nonempty (WithTopology Bool ⊤) := condition917
  have _h1620 : Nonempty TopologyByExample.LongLine := condition343
  propLogic119 _ _ _ fact437 («conditional_rule.product-functionally-hausdorff» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition925 : Nontrivial TopologyByExample.LongLine := by
  have h1623 : Nontrivial TopologyByExample.LongLine := inferInstance
  exact h1623
theorem fact926 : TopologyByExample.LocallyArcConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  have _h1624 : Nontrivial TopologyByExample.LongLine := condition925
  propLogic121 _ _ _ _ fact347 fact355 fact422 («conditional_rule.product-indiscrete-locally-arc-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact927 : LocallyConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact441 fact357 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact928 : LocallyPathConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact440 fact356 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact929 : ¬(TopologicalSpace.MetrizableSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1631 : Nonempty (WithTopology Bool ⊤) := condition917
  have _h1632 : Nonempty TopologyByExample.LongLine := condition343
  propLogic119 _ _ _ fact444 («conditional_rule.product-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact930 : NormalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic122 _ _ _ _ _ _ _ _ _ _ _ fact421 fact447 fact448 fact403 fact384 («conditional_rule.product-normal-compact-regular-second-countable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact931 : ¬(ParacompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1637 : Nonempty (WithTopology Bool ⊤) := condition917
  propLogic21 _ _ fact406 («conditional_rule.product-paracompact-second-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact932 : TopologyByExample.PathPreconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact442 fact346 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact933 : ¬(PerfectlyNormalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1642 : Nonempty (WithTopology Bool ⊤) := condition917
  propLogic21 _ _ fact619 («conditional_rule.product-perfectly-normal-second-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact934 : RegularSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact447 fact625 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact935 : ¬(TopologyByExample.ScatteredSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1647 : Nonempty (WithTopology Bool ⊤) := condition917
  have _h1648 : Nonempty TopologyByExample.LongLine := condition343
  propLogic119 _ _ _ fact424 («conditional_rule.product-scattered» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact936 : ¬(TopologyByExample.StronglyConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1651 : Nonempty (WithTopology Bool ⊤) := condition917
  have _h1652 : Nonempty TopologyByExample.LongLine := condition343
  propLogic118 _ _ _ fact633 («conditional_rule.product-strongly-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact937 : ¬(T0Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1655 : Nonempty (WithTopology Bool ⊤) := condition917
  have _h1656 : Nonempty TopologyByExample.LongLine := condition343
  propLogic119 _ _ _ fact423 («conditional_rule.product-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact938 : ¬(T1Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1659 : Nonempty (WithTopology Bool ⊤) := condition917
  have _h1660 : Nonempty TopologyByExample.LongLine := condition343
  propLogic119 _ _ _ fact449 («conditional_rule.product-t1» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact939 : ¬(T2Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1663 : Nonempty (WithTopology Bool ⊤) := condition917
  have _h1664 : Nonempty TopologyByExample.LongLine := condition343
  propLogic119 _ _ _ fact443 («conditional_rule.product-t2» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact940 : ¬(TotallyDisconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1667 : Nonempty (WithTopology Bool ⊤) := condition917
  have _h1668 : Nonempty TopologyByExample.LongLine := condition343
  propLogic119 _ _ _ fact450 («conditional_rule.product-totally-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact941 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1671 : Nonempty (WithTopology Bool ⊤) := condition917
  have _h1672 : Nonempty TopologyByExample.LongLine := condition343
  propLogic119 _ _ _ fact451 («conditional_rule.product-totally-path-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact942 : ¬(TotallySeparatedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1675 : Nonempty (WithTopology Bool ⊤) := condition917
  have _h1676 : Nonempty TopologyByExample.LongLine := condition343
  propLogic119 _ _ _ fact452 («conditional_rule.product-totally-separated» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact943 : ¬(T25Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1679 : Nonempty (WithTopology Bool ⊤) := condition917
  have _h1680 : Nonempty TopologyByExample.LongLine := condition343
  propLogic119 _ _ _ fact453 («conditional_rule.product-urysohn» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact944 : ¬(ZeroDimensionalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1683 : Nonempty (WithTopology Bool ⊤) := condition917
  have _h1684 : Nonempty TopologyByExample.LongLine := condition343
  propLogic118 _ _ _ fact640 («conditional_rule.product-zero-dimensional» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact945 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h1688 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h1688
  have h1689 : Countable ℕ := inferInstance
  let : Countable ℕ := h1689
  have h1690 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h1688
    let h_countable := h1689
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h1688
    let h_countable := h1689
    let h_countable_cofinal := h1690
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition946 : Nonempty (Topology.WithUpper ℕ) := by
  have h1692 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h1693 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h1692
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h1693
  have h1691 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h1692
    let h_nonempty := h1693
    exact (inferInstance))
  exact h1691
theorem fact947 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have _h1694 : Nonempty (Topology.WithUpper ℕ) := condition946
  propLogic7 _ _ fact945 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
theorem fact948 : CompactSpace (Topology.WithUpper ℕ) :=
  have h1697 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h1697
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact949 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact950 : CompletelyNormalSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact949 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕ)))
theorem fact951 : CountablyCompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact948 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕ)))
theorem fact952 : ¬(RegularSpace (Topology.WithUpper ℕ)) :=
  propLogic9 _ _ _ fact951 fact947 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact953 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕ)) :=
  propLogic7 _ _ fact952 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕ)))
theorem fact954 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact949 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
theorem fact955 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact954 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact956 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact955 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
theorem fact957 : Countable (Topology.WithUpper ℕ) :=
  have h1714 : Countable ℕ := inferInstance
  let : Countable ℕ := h1714
  (by
    let X := ℕ
    let h_countable := h1714
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact958 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) := TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
theorem fact959 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact951 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact960 : TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact959 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕ)))
theorem fact961 : ¬(DiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact958 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Topology.WithUpper ℕ)))
theorem fact962 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact949 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
theorem fact963 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact962 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕ)))
theorem fact964 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h1727 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h1727
  (by
    let X := ℕ
    let h_nontrivial := h1727
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact965 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕ)) :=
  propLogic27 _ _ _ fact963 fact964 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact966 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact967 : TopologyByExample.HasClosedPoint (Topology.WithUpper ℕ) :=
  have _h1731 : Nonempty (Topology.WithUpper ℕ) := condition946
  propLogic3 _ _ _ fact948 fact966 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpper ℕ)))
theorem fact968 : NormalSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact950 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕ)))
theorem fact969 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact949 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact970 : LocallyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact969 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕ)))
theorem fact971 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact947 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact972 : ¬(TopologyByExample.HasDispersionPoint (Topology.WithUpper ℕ)) :=
  propLogic123 _ _ _ _ _ fact966 fact968 fact970 fact971 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (Topology.WithUpper ℕ)))
theorem fact973 : ¬(IndiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic37 _ _ _ fact966 fact964 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact974 : ParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact948 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact975 : ¬(R0Space (Topology.WithUpper ℕ)) :=
  propLogic14 _ _ _ fact954 fact973 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (Topology.WithUpper ℕ)))
theorem fact976 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕ)) :=
  propLogic7 _ _ fact975 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpper ℕ)))
theorem fact977 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic10 _ _ _ fact969 fact961 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℕ)))
theorem fact978 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic11 _ _ _ fact957 fact977 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper ℕ)))
theorem fact979 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic12 _ _ _ fact962 fact964 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact980 : ¬(T25Space (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact979 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpper ℕ)))
theorem fact981 : TotallySeparatedSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.totallySeparatedSpace
theorem fact982 : T2Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact981 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SolomonScattered)))
theorem fact983 : ¬(NormalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_normalSpace
theorem fact984 : ¬(CompactSpace TopologyByExample.SolomonScattered) :=
  propLogic37 _ _ _ fact982 fact983 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact985 : TopologyByExample.ScatteredSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.scatteredSpace
theorem fact986 : ¬(ZeroDimensionalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
theorem fact987 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic27 _ _ _ fact985 fact986 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact988 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic7 _ _ fact987 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.SolomonScattered)))
theorem fact989 : ¬(CompletelyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic7 _ _ fact983 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact990 : CompletelyRegularSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.completelyRegularSpace
theorem fact991 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
theorem fact992 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact991 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact993 : ¬(DiscreteTopology TopologyByExample.SolomonScattered) :=
  propLogic7 _ _ fact986 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact994 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact981 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.SolomonScattered)))
theorem fact995 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic32 _ _ _ fact985 fact993 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact996 : TotallyDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact981 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact997 : ¬(LocallyConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic32 _ _ _ fact996 fact993 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact998 : ¬(LocallyPathConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact997 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SolomonScattered)))
theorem fact999 : ¬(ParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact992 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact1000 : ¬(PerfectlyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact989 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1001 : RegularSpace TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact990 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SolomonScattered)))
theorem fact1002 : T0Space TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact985 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SolomonScattered)))
theorem fact1003 : T1Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact982 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SolomonScattered)))
theorem fact1004 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact996 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1005 : T25Space TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact981 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.SolomonScattered)))
theorem fact1006 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1007 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic7 _ _ fact1006 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1008 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic7 _ _ fact1007 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact1009 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic73 _ _ _ fact1008 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1010 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact1011 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact1010 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1012 : ParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact1011 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1013 : T2Space TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact1011 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1014 : NormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic8 _ _ _ fact1012 fact1013 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1015 : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact1016 : T1Space TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact1015 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1017 : R0Space TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact1016 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1018 : CompletelyRegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic8 _ _ _ fact1014 fact1017 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1019 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1020 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1821 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1820 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1019 h1821
    exact h1820
theorem fact1021 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1022 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic8 _ _ _ fact1020 fact1021 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1023 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic8 _ _ _ fact1022 fact1021 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1024 : CompletelyRegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic124 _ _ _ fact1018 fact1023 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1025 : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact1011 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1026 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact1025 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1027 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact1026 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1028 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1029 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1028 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact1030 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1029 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1031 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1030 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1032 : TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic124 _ _ _ fact1027 fact1031 («conditional_rule.sum-countably-metacompact» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1033 : TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact1011 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1034 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact1033 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1035 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1036 : T0Space TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1035 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1037 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ _ fact1023 fact1036 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact1038 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic124 _ _ _ fact1034 fact1037 («conditional_rule.sum-functionally-hausdorff» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1039 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic73 _ _ _ fact1007 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1040 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1854 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1853 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact1019 h1854
    exact h1853
theorem fact1041 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1040 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1042 : NormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic124 _ _ _ fact1014 fact1041 («conditional_rule.sum-normal» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1043 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1044 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ fact1029 fact1043 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1045 : ¬(ParacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic73 _ _ _ fact1044 («conditional_rule.sum-paracompact» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1046 : ¬(PerfectlyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic73 _ _ _ fact1006 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1047 : RegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact1011 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1048 : RegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic124 _ _ _ fact1047 fact1022 («conditional_rule.sum-regular» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1049 : T0Space TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact1016 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1050 : T0Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic124 _ _ _ fact1049 fact1036 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1051 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1020 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1052 : T1Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic124 _ _ _ fact1016 fact1051 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1053 : T2Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic124 _ _ _ fact1013 fact1020 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1054 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ _ fact1035 fact1051 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1055 : TotallyDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic124 _ _ _ fact1015 fact1054 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1056 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact1015 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1057 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1054 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1058 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic124 _ _ _ fact1056 fact1057 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1059 : ¬(TotallySeparatedSpace TopologyByExample.ErdosNormExtension) := TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
theorem fact1060 : ¬(TotallySeparatedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic76 _ _ _ fact1059 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1061 : T25Space TopologyByExample.ErdosNormExtension :=
  propLogic30 _ _ _ fact1049 fact1047 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1062 : T25Space TopologyByExample.OmegaOne :=
  propLogic30 _ _ _ fact1036 fact1022 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1063 : T25Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic124 _ _ _ fact1061 fact1062 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1064 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) :=
  propLogic35 _ _ _ fact1049 fact1059 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1065 : ¬(ZeroDimensionalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic76 _ _ _ fact1064 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1066 : ¬(CompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic118 _ _ _ fact1043 («conditional_rule.sum-compact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1067 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic119 _ _ _ fact425 («conditional_rule.sum-completely-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1068 : CompletelyRegularSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic125 _ _ _ fact429 fact1023 («conditional_rule.sum-completely-regular» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1069 : TopologyByExample.CountablyMetacompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic125 _ _ _ fact433 fact1031 («conditional_rule.sum-countably-metacompact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1070 : ¬(DiscreteTopology ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic119 _ _ _ fact434 («conditional_rule.sum-discrete» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1071 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic119 _ _ _ fact437 («conditional_rule.sum-functionally-hausdorff» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1072 : ¬(TopologicalSpace.MetrizableSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic119 _ _ _ fact444 («conditional_rule.sum-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1073 : NormalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic125 _ _ _ fact445 fact1041 («conditional_rule.sum-normal» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1074 : ¬(ParacompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic118 _ _ _ fact1044 («conditional_rule.sum-paracompact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1075 : ¬(PerfectlyNormalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic118 _ _ _ fact1006 («conditional_rule.sum-perfectly-normal» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1076 : RegularSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic125 _ _ _ fact447 fact1022 («conditional_rule.sum-regular» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1077 : ¬(T0Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic119 _ _ _ fact423 («conditional_rule.sum-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1078 : ¬(T1Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic119 _ _ _ fact449 («conditional_rule.sum-t1» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1079 : ¬(T2Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic119 _ _ _ fact443 («conditional_rule.sum-t2» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1080 : ¬(TotallyDisconnectedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic119 _ _ _ fact450 («conditional_rule.sum-totally-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1081 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic119 _ _ _ fact451 («conditional_rule.sum-totally-path-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1082 : ¬(TotallySeparatedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic119 _ _ _ fact452 («conditional_rule.sum-totally-separated» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1083 : ¬(T25Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic119 _ _ _ fact453 («conditional_rule.sum-urysohn» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1084 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic110 _ _ _ _ fact1020 fact1054 fact1021 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1085 : ZeroDimensionalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic125 _ _ _ fact428 fact1084 («conditional_rule.sum-zero-dimensional» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1086 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact888 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact1087 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact1086 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact1088 : CompletelyNormalSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic125 _ _ _ fact1087 fact367 («conditional_rule.sum-completely-normal» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1089 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact888 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact1090 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact1089 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact1091 : CompletelyRegularSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic125 _ _ _ fact1090 fact626 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1092 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact888 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1093 : TopologyByExample.StronglyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact1092 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1094 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology (ℝ) ⊤)) :=
  propLogic27 _ _ _ fact1093 fact889 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact1095 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic119 _ _ _ fact1094 («conditional_rule.sum-functionally-hausdorff» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1096 : TopologyByExample.LocallyArcConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic125 _ _ _ fact886 fact355 («conditional_rule.sum-locally-arc-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1097 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact887 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1098 : LocallyConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic125 _ _ _ fact1097 fact357 («conditional_rule.sum-locally-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1099 : LocallyPathConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic125 _ _ _ fact887 fact356 («conditional_rule.sum-locally-path-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1100 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact888 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1101 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact1100 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact1102 : NormalSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic125 _ _ _ fact1101 fact403 («conditional_rule.sum-normal» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1103 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact1090 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact1104 : RegularSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic125 _ _ _ fact1103 fact625 («conditional_rule.sum-regular» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1105 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic12 _ _ _ fact888 fact889 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact1106 : ¬(T0Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic119 _ _ _ fact1105 («conditional_rule.sum-t0» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1107 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact1105 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact1108 : ¬(T1Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic119 _ _ _ fact1107 («conditional_rule.sum-t1» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1109 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic12 _ _ _ fact1092 fact889 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact1110 : ¬(T2Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic119 _ _ _ fact1109 («conditional_rule.sum-t2» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1111 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact1109 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact1112 : ¬(T25Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic119 _ _ _ fact1111 («conditional_rule.sum-urysohn» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1113 : ¬(CompletelyNormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic76 _ _ _ fact709 («conditional_rule.sum-completely-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1114 : ZeroDimensionalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1115 : CompletelyRegularSpace TopologyByExample.Balogh.Space :=
  propLogic0 _ _ fact1114 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact1116 : CompletelyRegularSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact712 fact1115 («conditional_rule.sum-completely-regular» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1117 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space) := TopologyByExample.Balogh.not_countablyMetacompactSpace
theorem fact1118 : ¬(TopologyByExample.CountablyMetacompactSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic73 _ _ _ fact1117 («conditional_rule.sum-countably-metacompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1119 : TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1120 : T0Space TopologyByExample.Balogh.Space :=
  propLogic2 _ _ fact1119 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Balogh.Space)))
theorem fact1121 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Space :=
  propLogic3 _ _ _ fact1115 fact1120 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Space)))
theorem fact1122 : TopologyByExample.FunctionallyHausdorffSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact734 fact1121 («conditional_rule.sum-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1123 : CompletelyNormalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1124 : NormalSpace TopologyByExample.Balogh.Space :=
  propLogic2 _ _ fact1123 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Space)))
theorem fact1125 : NormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact741 fact1124 («conditional_rule.sum-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1126 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space) :=
  propLogic1 _ _ fact1117 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact1127 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Space) :=
  propLogic1 _ _ fact1126 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact1128 : ¬(PerfectlyNormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic73 _ _ _ fact1127 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1129 : RegularSpace TopologyByExample.Balogh.Space :=
  propLogic2 _ _ fact1115 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact1130 : RegularSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact742 fact1129 («conditional_rule.sum-regular» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1131 : TopologyByExample.ScatteredSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact743 fact1119 («conditional_rule.sum-scattered» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1132 : T0Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact733 fact1120 («conditional_rule.sum-t0» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1133 : T2Space TopologyByExample.Balogh.Space := inferInstance
theorem fact1134 : T1Space TopologyByExample.Balogh.Space :=
  propLogic0 _ _ fact1133 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Space)))
theorem fact1135 : T1Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact746 fact1134 («conditional_rule.sum-t1» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1136 : T2Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact747 fact1133 («conditional_rule.sum-t2» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1137 : TotallyDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic4 _ _ _ fact1119 fact1134 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact1138 : TotallyDisconnectedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact748 fact1137 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1139 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic2 _ _ fact1137 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact1140 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact749 fact1139 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1141 : TotallySeparatedSpace TopologyByExample.Balogh.Space :=
  propLogic5 _ _ _ fact1114 fact1120 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Balogh.Space)))
theorem fact1142 : TotallySeparatedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact751 fact1141 («conditional_rule.sum-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1143 : T25Space TopologyByExample.Balogh.Space :=
  propLogic2 _ _ fact1141 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Balogh.Space)))
theorem fact1144 : T25Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact752 fact1143 («conditional_rule.sum-urysohn» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1145 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_semiregularSpace
theorem fact1146 : ¬(RegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogic7 _ _ fact1145 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1147 : ¬(CompletelyRegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogic7 _ _ fact1146 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1148 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact1149 : ¬(T25Space TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1148 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1150 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TwoLimitSequence) :=
  propLogic7 _ _ fact1149 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1151 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact1152 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact1153 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact1152 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1154 : TotallyDisconnectedSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instTotallyDisconnectedSpace
theorem fact1155 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TwoLimitSequence :=
  propLogic2 _ _ fact1154 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1156 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1148 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1157 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact1158 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact1159 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact1160 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact1161 : ¬(DiscreteTopology unitInterval) :=
  propLogic1 _ _ fact1160 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact1162 : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogic37 _ _ _ fact1159 fact1161 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
theorem fact1163 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact1164 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact1165 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2 _ _ fact1163 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact1166 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic8 _ _ _ fact1164 fact1165 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact1167 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1168 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h2070 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h2069 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact1167 h2070
    exact h2069
theorem fact1169 : RegularSpace unitInterval :=
  propLogic2 _ _ fact1164 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact1170 : CompletelyRegularSpace unitInterval :=
  propLogic8 _ _ _ fact1169 fact1165 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
theorem fact1171 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact1172 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact1171 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact1173 : CountablyCompactSpace unitInterval :=
  propLogic2 _ _ fact1163 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact1174 : PerfectlyNormalSpace unitInterval :=
  propLogic2 _ _ fact1164 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
theorem fact1175 : TopologyByExample.CountablyParacompactSpace unitInterval :=
  propLogic0 _ _ fact1174 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (unitInterval)))
theorem fact1176 : TopologyByExample.CountablyMetacompactSpace unitInterval :=
  propLogic0 _ _ fact1175 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (unitInterval)))
theorem fact1177 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact1178 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact1179 : FirstCountableTopology unitInterval :=
  propLogic0 _ _ fact1164 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
theorem fact1180 : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic2 _ _ fact1164 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)))
theorem fact1181 : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogic0 _ _ fact1180 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)))
theorem fact1182 : T2Space unitInterval :=
  propLogic2 _ _ fact1164 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact1183 : T1Space unitInterval :=
  propLogic0 _ _ fact1182 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1184 : Nonempty unitInterval := by
  have h2096 : Nonempty unitInterval := inferInstance
  exact h2096
theorem fact1185 : TopologyByExample.HasClosedPoint unitInterval :=
  have _h2097 : Nonempty unitInterval := condition1184
  propLogic0 _ _ fact1183 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (unitInterval)))
theorem fact1186 : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogic1 _ _ fact1162 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
theorem fact1187 : LocallyConnectedSpace unitInterval :=
  propLogic2 _ _ fact1177 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact1188 : LocallyPathConnectedSpace unitInterval :=
  propLogic2 _ _ fact1159 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact1189 : NormalSpace unitInterval :=
  propLogic2 _ _ fact1168 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
theorem fact1190 : ParacompactSpace unitInterval :=
  propLogic2 _ _ fact1164 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (unitInterval)))
theorem fact1191 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic2 _ _ fact1158 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact1192 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact1193 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic9 _ _ _ fact1159 fact1161 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem fact1194 : SecondCountableTopology unitInterval :=
  propLogic2 _ _ fact1178 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact1195 : ¬(Subsingleton unitInterval) :=
  propLogic1 _ _ fact1157 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact1196 : ¬(TopologyByExample.StronglyConnectedSpace unitInterval) :=
  propLogic49 _ _ _ fact1181 fact1195 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (unitInterval)))
theorem fact1197 : T0Space unitInterval :=
  propLogic0 _ _ fact1183 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact1198 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic1 _ _ fact1192 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact1199 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic10 _ _ _ fact1188 fact1161 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact1200 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic1 _ _ fact1198 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact1201 : T25Space unitInterval :=
  propLogic2 _ _ fact1181 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (unitInterval)))
theorem fact1202 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic35 _ _ _ fact1197 fact1200 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared01
