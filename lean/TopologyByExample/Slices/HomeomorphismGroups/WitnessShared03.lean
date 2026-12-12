/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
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
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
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
public import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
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
public import TopologyByExample.Theorems.SmallClasses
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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared03
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact1 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup Circle) :=
  propLogic16 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition4 : Nonempty Circle := by
  have h6 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition5 : Nonempty unitInterval := by
  have h8 : Nonempty unitInterval := inferInstance
  exact h8
theorem fact6 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) :=
  have _h7 : Nonempty Circle := condition4
  have _h9 : Nonempty unitInterval := condition5
  propLogic70 _ _ _ fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact7 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact8 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact9 : CompactSpace (Circle × unitInterval) :=
  propLogic11 _ _ _ fact7 fact8 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact10 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact11 : T2Space Circle :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact12 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact13 : T2Space unitInterval :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact14 : T2Space (Circle × unitInterval) :=
  propLogic11 _ _ _ fact11 fact13 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact15 : TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval) :=
  propLogic11 _ _ _ fact9 fact14 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle × unitInterval)))
theorem fact16 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact17 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact18 : PreconnectedSpace Circle :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact19 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact20 : PreconnectedSpace unitInterval :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact21 : PreconnectedSpace (Circle × unitInterval) :=
  propLogic11 _ _ _ fact18 fact20 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact22 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact23 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact24 : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogic33 _ _ _ _ fact22 fact7 fact23 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
theorem fact25 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact26 : ¬(DiscreteTopology Circle) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact27 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact28 : ¬(Countable Circle) :=
  propLogic32 _ _ _ fact26 fact27 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact29 : ¬(TopologyByExample.CountableHomeomorphismGroup Circle) :=
  propLogic21 _ _ _ fact24 fact28 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (Circle)))
theorem fact30 : ¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval)) :=
  have _h38 : Nonempty Circle := condition4
  have _h39 : Nonempty unitInterval := condition5
  propLogic70 _ _ _ fact29 («conditional_rule.product-countable-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact31 : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h42 : Nonempty unitInterval := condition5
  propLogic27 _ _ fact26 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
theorem fact32 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact33 : ¬(Finite (Circle × unitInterval)) :=
  have _h45 : Nonempty Circle := condition4
  have _h46 : Nonempty unitInterval := condition5
  propLogic71 _ _ _ fact32 («conditional_rule.product-finite» (X := (Circle)) (Y := (unitInterval)))
theorem fact34 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
theorem fact35 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval)) :=
  have _h51 : Nonempty Circle := condition4
  have _h52 : Nonempty unitInterval := condition5
  propLogic70 _ _ _ fact34 («conditional_rule.product-finite-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact36 : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := TopologyByExample.circle_prod_unitInterval_finitelyManyOrbits
theorem fact37 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact38 : ¬(Subsingleton Circle) :=
  have _h57 : Nonempty Circle := condition4
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact39 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogic26 _ _ _ fact0 fact38 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact40 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) :=
  have _h60 : Nonempty Circle := condition4
  have _h61 : Nonempty unitInterval := condition5
  propLogic70 _ _ _ fact39 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact41 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
theorem fact42 : TopologicalSpace.MetrizableSpace (Circle × unitInterval) :=
  propLogic11 _ _ _ fact10 fact12 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact43 : ¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) :=
  propLogic65 _ _ _ fact21 fact41 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Circle × unitInterval)))
theorem fact44 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact45 : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h70 : Nonempty Circle := condition4
  have _h71 : Nonempty unitInterval := condition5
  propLogic70 _ _ _ fact44 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact46 : TopologicalSpace.SeparableSpace Circle :=
  propLogic34 _ _ _ fact22 fact7 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact47 : SecondCountableTopology Circle :=
  propLogic11 _ _ _ fact10 fact46 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact48 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact49 : SecondCountableTopology unitInterval :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact50 : SecondCountableTopology (Circle × unitInterval) :=
  propLogic11 _ _ _ fact47 fact49 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (unitInterval)))
theorem fact51 : T0Space Circle :=
  propLogic34 _ _ _ fact46 fact27 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact52 : T1Space unitInterval :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact53 : T0Space unitInterval :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact54 : T0Space (Circle × unitInterval) :=
  propLogic11 _ _ _ fact51 fact53 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact55 : T1Space Circle :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact56 : T1Space (Circle × unitInterval) :=
  propLogic11 _ _ _ fact55 fact52 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact57 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval)) :=
  have _h94 : Nonempty Circle := condition4
  have _h95 : Nonempty unitInterval := condition5
  propLogic70 _ _ _ fact2 («conditional_rule.product-torsion-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact58 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact59 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic4 _ _ fact58 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact60 : ¬(TotallySeparatedSpace Circle) :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact61 : ¬(TotallySeparatedSpace (Circle × unitInterval)) :=
  have _h102 : Nonempty Circle := condition4
  have _h103 : Nonempty unitInterval := condition5
  propLogic71 _ _ _ fact60 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (unitInterval)))
theorem fact62 : TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_slh
theorem fact63 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
theorem fact64 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact65 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact66 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact67 : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic43 _ _ _ _ fact62 fact64 fact66 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact68 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact69 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h114 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h114
  (by
    let X := ℝ
    let h_uncountable := h114
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact70 : TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_stronglyTwoHomogeneous
theorem fact71 : TopologyByExample.BihomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact72 : TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ) :=
  propLogic7 _ _ _ fact63 fact68 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact73 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact74 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact75 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic41 _ _ _ fact72 fact74 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact76 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h127 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h127
  (by
    let X := ℝ
    let h_uncountable := h127
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact77 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact78 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact69 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact79 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic16 _ _ _ fact77 fact78 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact80 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ _ fact64 fact79 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact81 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h135 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h135
  (by
    let X := ℝ
    let h_uncountable := h135
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact82 : ¬(Countable (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact83 : TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_cdh
theorem fact84 : TopologyByExample.HomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact85 : ¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic12 _ _ _ fact84 fact82 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact86 : ¬(Finite (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact65 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact87 : ¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_torsion
theorem fact88 : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact89 : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact90 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
theorem fact91 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact92 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact93 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic36 _ _ _ fact91 fact81 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact94 : TopologyByExample.OpenOrbitsSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact95 : ¬(TopologyByExample.RigidSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact65 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact96 : ¬(TotallySeparatedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact97 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact98 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact99 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact100 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact101 : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact102 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic5 _ _ _ _ fact97 fact99 fact101 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact103 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic72 _ _ fact102 («conditional_rule.one-point-compactification-abelian-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact104 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic73 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact105 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact106 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic61 _ _ _ fact98 fact105 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact107 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CompactFranklinRajagopalan :=
  propLogic11 _ _ _ fact104 fact106 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact108 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic38 _ _ _ fact98 fact105 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact109 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic5 _ _ _ _ fact108 fact97 fact101 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact110 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic72 _ _ fact109 («conditional_rule.one-point-compactification-countable-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact111 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact112 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact111 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact113 : ∀ s : Set TopologyByExample.FranklinRajagopalan, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact114 : ∀ s : Set TopologyByExample.FranklinRajagopalan, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  propLogic1 _ _ fact113 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.FranklinRajagopalan)) (h1 := h1))
theorem fact115 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic25 _ _ _ fact112 fact100 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact116 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic36 _ _ _ fact114 fact115 (fun _ h2 ↦ «conditional_rule.finite-cantor-bendixson-rank-countable-extent-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (h2 := h2))
theorem fact117 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic74 _ _ fact116 («conditional_rule.one-point-compactification-finite-cantor-bendixson-rank» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact118 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic10 _ _ _ _ fact97 fact99 fact101 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact119 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic72 _ _ fact118 («conditional_rule.one-point-compactification-finite-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact120 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic60 _ _ fact97 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact121 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic12 _ _ _ fact120 fact117 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact122 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact123 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic72 _ _ fact122 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact124 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact125 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact126 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic60 _ _ fact125 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact127 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact128 : T0Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic60 _ _ fact127 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact129 : T1Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic60 _ _ fact99 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact130 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic14 _ _ _ _ fact108 fact97 fact101 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact131 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic72 _ _ fact130 («conditional_rule.one-point-compactification-torsion-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact132 : TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic37 _ _ _ fact120 fact129 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact133 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact134 : ¬(Finite ℕ) :=
  have h219 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h219
  (by
    let X := ℕ
    let h_infinite := h219
    exact (Infinite.not_finite))
theorem fact135 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic16 _ _ _ fact133 fact134 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact136 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact137 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic0 _ _ fact136 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact138 : ¬(CompactSpace ℕ) :=
  propLogic16 _ _ _ fact133 fact134 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact139 : TopologyByExample.CompactOpenHomeoGroup ℕ :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (ℕ)))
theorem fact140 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact141 : ¬(Subsingleton ℕ) :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact142 : ¬(PreconnectedSpace ℕ) :=
  propLogic16 _ _ _ fact133 fact141 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact143 : Countable ℕ :=
  have h234 : Countable ℕ := inferInstance
  let : Countable ℕ := h234
  (by
    let X := ℕ
    let h_countable := h234
    exact (inferInstance))
theorem fact144 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact145 : ¬(TopologyByExample.CountableHomeomorphismGroup ℕ) :=
  propLogic16 _ _ _ fact133 fact134 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (ℕ)))
theorem fact146 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact147 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℕ) :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ)))
theorem fact148 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact149 : TopologyByExample.FinitelyManyOrbitsSpace ℕ :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ)))
theorem fact150 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic26 _ _ _ fact133 fact141 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact151 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact152 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact153 : TopologyByExample.StronglyLocallyHomogeneousSpace ℕ :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (ℕ)))
theorem fact154 : TopologyByExample.OpenOrbitsSpace ℕ :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ)))
theorem fact155 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact156 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact157 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact158 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact159 : T0Space ℕ :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact160 : T2Space ℕ :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact161 : T1Space ℕ :=
  propLogic1 _ _ fact160 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact162 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℕ) :=
  propLogic51 _ _ _ fact133 fact134 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (ℕ)))
theorem fact163 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact164 : TotallySeparatedSpace ℕ :=
  propLogic7 _ _ _ fact163 fact159 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact165 : TotallyDisconnectedSpace ℕ :=
  propLogic1 _ _ fact164 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact166 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℕ) :=
  propLogic51 _ _ _ fact133 fact134 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (ℕ)))
theorem fact167 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact168 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  have h284 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h284
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h284
    exact (TopologyByExample.Fortissimo.almostDiscreteSpace))
theorem fact169 : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact170 : ZeroDimensionalSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
theorem fact171 : CompletelyRegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact172 : RegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic0 _ _ fact171 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact173 : R0Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic1 _ _ fact172 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact174 : T0Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact175 : T1Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic37 _ _ _ fact173 fact174 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact176 : ¬(Countable (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  have h299 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h299
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h299
    exact (TopologyByExample.Fortissimo.not_countable))
theorem fact177 : ¬(Finite (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic4 _ _ fact176 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact178 : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic5 _ _ _ _ fact169 fact175 fact177 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact179 : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.anticompactSpace))
theorem fact180 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic51 _ _ _ fact179 fact176 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact181 : ¬(CompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic2 _ _ fact180 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact182 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic7 _ _ _ fact169 fact179 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact183 : ¬(∀ S : Set (Set (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic51 _ _ _ fact168 fact176 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) (h2 := h2))
theorem fact184 : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact185 : ¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic21 _ _ _ fact184 fact176 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact186 : ¬(ExtremallyDisconnected (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  have h317 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h317
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h317
    exact (TopologyByExample.Fortissimo.not_extremallyDisconnected))
theorem fact187 : ¬(DiscreteTopology (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact188 : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic21 _ _ _ fact184 fact177 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact189 : TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact190 : LindelofSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.lindelofSpace))
theorem fact191 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact192 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic36 _ _ _ fact190 fact191 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact193 : ¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic13 _ _ fact168 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact194 : ¬(TopologyByExample.RigidSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic53 _ _ _ fact184 fact177 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact195 : ¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic14 _ _ _ _ fact172 fact169 fact177 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact196 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact197 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact198 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_torsion
theorem fact199 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℚ) :=
  propLogic16 _ _ _ fact197 fact198 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℚ)))
theorem fact200 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact201 : ¬(CompactSpace ℚ) :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact202 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact203 : CompletelyRegularSpace ℚ :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
theorem fact204 : Countable ℚ := inferInstance
theorem fact205 : ¬(DiscreteTopology ℚ) :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact206 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ) :=
  propLogic75 _ _ _ fact204 fact205 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℚ)) (h2 := h2))
theorem fact207 : ¬(TopologyByExample.CountableHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_countableHomeo
theorem fact208 : ¬(Finite ℚ) :=
  propLogic4 _ _ fact202 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact209 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℚ) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℚ)))
theorem fact210 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact211 : TopologyByExample.FinitelyManyOrbitsSpace ℚ :=
  propLogic1 _ _ fact210 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℚ)))
theorem fact212 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact213 : FirstCountableTopology ℚ :=
  propLogic1 _ _ fact212 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact214 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition215 : Nonempty ℚ := by
  have h358 : Nonempty ℚ := inferInstance
  exact h358
theorem fact216 : ¬(Subsingleton ℚ) :=
  have _h359 : Nonempty ℚ := condition215
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
theorem fact217 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ) :=
  propLogic26 _ _ _ fact196 fact216 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℚ)))
theorem fact218 : ¬(LocallyCompactSpace ℚ) :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact219 : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_slh
theorem fact220 : TopologyByExample.OpenOrbitsSpace ℚ :=
  propLogic1 _ _ fact219 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℚ)))
theorem fact221 : ¬(TopologyByExample.RigidSpace ℚ) :=
  propLogic4 _ _ fact202 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact222 : SecondCountableTopology ℚ :=
  propLogic37 _ _ _ fact204 fact213 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact223 : TopologicalSpace.SeparableSpace ℚ :=
  propLogic0 _ _ fact204 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
theorem fact224 : T2Space ℚ :=
  propLogic0 _ _ fact212 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact225 : T1Space ℚ :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact226 : T0Space ℚ :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact227 : ZeroDimensionalSpace ℚ :=
  propLogic34 _ _ _ fact204 fact203 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact228 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.abelian
theorem fact229 : ¬(CompactSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compact
theorem fact230 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
theorem fact231 : T0Space TopologyByExample.RightOrderIntegers := inferInstance
theorem fact232 : ¬(T1Space TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_t1
theorem fact233 : ¬(R0Space TopologyByExample.RightOrderIntegers) :=
  propLogic41 _ _ _ fact231 fact232 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact234 : ¬(RegularSpace TopologyByExample.RightOrderIntegers) :=
  propLogic4 _ _ fact233 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact235 : ¬(CompletelyRegularSpace TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact234 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact236 : PreconnectedSpace TopologyByExample.RightOrderIntegers := inferInstance
theorem fact237 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_cdh
theorem fact238 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.countableHomeo
theorem fact239 : ¬(DiscreteTopology TopologyByExample.RightOrderIntegers) :=
  propLogic4 _ _ fact230 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact240 : ¬(Finite TopologyByExample.RightOrderIntegers) :=
  propLogic4 _ _ fact229 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact241 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_torsion
theorem fact242 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact241 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact243 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
theorem fact244 : TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers :=
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact245 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic1 _ _ fact244 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact246 : ¬(Subsingleton TopologyByExample.RightOrderIntegers) :=
  propLogic4 _ _ fact230 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact247 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers) :=
  propLogic49 _ _ _ fact243 fact246 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact248 : ¬(T2Space TopologyByExample.RightOrderIntegers) :=
  propLogic4 _ _ fact232 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact249 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact250 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ fact244 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact251 : ¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers) :=
  propLogic4 _ _ fact230 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact252 : TopologicalSpace.SeparableSpace TopologyByExample.RightOrderIntegers :=
  propLogic76 _ _ fact237 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RightOrderIntegers)) (h1 := h1))
theorem fact253 : ¬(TotallySeparatedSpace TopologyByExample.RightOrderIntegers) :=
  propLogic4 _ _ fact248 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact254 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_abelian
theorem fact255 : Finite TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.finite
theorem fact256 : CompactSpace TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SierpinskiCube)))
theorem fact257 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.SierpinskiCube)))
theorem fact258 : T0Space TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.t0Space
theorem fact259 : ¬(T1Space TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_t1Space
theorem fact260 : ¬(R0Space TopologyByExample.SierpinskiCube) :=
  propLogic41 _ _ _ fact258 fact259 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
theorem fact261 : ¬(RegularSpace TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ fact260 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SierpinskiCube)))
theorem fact262 : ¬(CompletelyRegularSpace TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ fact261 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SierpinskiCube)))
theorem fact263 : PreconnectedSpace TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.preconnectedSpace
theorem fact264 : Countable TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.SierpinskiCube)))
theorem fact265 : ¬(Subsingleton TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
theorem fact266 : ¬(DiscreteTopology TopologyByExample.SierpinskiCube) :=
  propLogic36 _ _ _ fact263 fact265 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.SierpinskiCube)))
theorem fact267 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic75 _ _ _ fact264 fact266 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.SierpinskiCube)) (h2 := h2))
theorem fact268 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.hfpp
theorem fact269 : SecondCountableTopology TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact255 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SierpinskiCube)))
theorem fact270 : ¬(T2Space TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ fact259 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
theorem fact271 : ¬(TotallySeparatedSpace TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ fact270 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
theorem fact272 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact273 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact274 : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic77 _ _ fact273 fact273 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact275 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact276 : SecondCountableTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic77 _ _ fact275 fact275 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact277 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact278 : T0Space TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact279 : T0Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic77 _ _ fact278 fact278 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact280 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact281 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact280 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact282 : T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic77 _ _ fact281 fact281 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact283 : T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic77 _ _ fact280 fact280 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact284 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact285 : TopologyByExample.CompactOpenHomeoGroup unitInterval :=
  propLogic11 _ _ _ fact8 fact13 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (unitInterval)))
theorem fact286 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact287 : ¬(DiscreteTopology unitInterval) :=
  propLogic4 _ _ fact286 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact288 : TopologyByExample.FinitelyManyOrbitsSpace unitInterval := TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
theorem fact289 : ¬(Subsingleton unitInterval) :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact290 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic48 _ _ _ _ fact20 fact52 fact289 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact291 : TopologyByExample.HomeomorphismFixedPointProperty unitInterval :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (unitInterval)))
theorem fact292 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact293 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic65 _ _ _ fact20 fact292 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact294 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact295 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic76 _ _ fact286 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact296 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic4 _ _ fact294 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact297 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared03
