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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.SorgenfreyHomogeneous
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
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
theorem fact0 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact1 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact2 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact3 : T2Space TopologyByExample.Appert :=
  propLogic14 _ _ fact2 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact4 : T1Space TopologyByExample.Appert :=
  propLogic14 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact5 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact6 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic13 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact7 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic53 _ _ _ fact4 fact6 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact8 : ¬(Finite TopologyByExample.Appert) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact9 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic24 _ _ _ _ fact1 fact4 fact8 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact10 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact11 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic72 _ _ _ _ fact10 fact4 fact6 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact12 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic13 _ _ fact11 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact13 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Appert :=
  propLogic19 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (TopologyByExample.Appert)))
theorem fact14 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact15 : NormalSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact16 : Countable TopologyByExample.Appert := inferInstance
theorem fact17 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact18 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic14 _ _ fact2 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact19 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic73 _ _ _ _ _ fact15 fact3 fact17 fact18 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact20 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic14 _ _ fact19 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact21 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic53 _ _ _ fact18 fact6 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact22 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.Appert)))
theorem fact23 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic74 _ _ _ _ _ fact19 fact3 fact22 fact8 (fun _ _ _ _ ↦ «conditional_rule.zero-dimensional-t2-few-orbits-countable-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact24 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic32 _ _ _ _ fact1 fact4 fact8 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact25 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic28 _ _ _ fact10 fact4 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact26 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic34 _ _ _ fact25 fact6 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact27 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic13 _ _ fact26 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact28 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic7 _ _ fact27 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact29 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.Appert) :=
  propLogic69 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.Appert)))
theorem fact30 : RegularSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact20 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact31 : ¬(TopologyByExample.RigidSpace TopologyByExample.Appert) :=
  propLogic32 _ _ _ _ fact1 fact4 fact6 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact32 : T0Space TopologyByExample.Appert :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact33 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic35 _ _ _ _ fact30 fact1 fact8 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact34 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact35 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact36 : TopologyByExample.ScatteredSpace Bool :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact37 : T0Space Bool :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact38 : T0Space (ℕ → Bool) :=
  propLogic4 _ _ fact37 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact39 : ¬(Subsingleton Bool) :=
  have h69 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h69
  (by
    let X := Bool
    let h_nontrivial := h69
    exact (not_subsingleton X))
theorem fact40 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic11 _ _ fact39 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact41 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool)) :=
  propLogic22 _ _ _ _ fact34 fact38 fact40 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → Bool)))
theorem fact42 : Finite Bool :=
  have h75 : Finite Bool := inferInstance
  let : Finite Bool := h75
  (by
    let X := Bool
    let h_finite := h75
    exact (inferInstance))
theorem fact43 : CompactSpace Bool :=
  propLogic14 _ _ fact42 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact44 : CompactSpace (ℕ → Bool) :=
  propLogic4 _ _ fact43 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact45 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic14 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact46 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic4 _ _ fact45 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact47 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact48 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact49 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact50 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic1 _ _ fact49 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact51 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic1 _ _ fact50 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact52 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool)) :=
  propLogic34 _ _ _ fact51 fact47 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℕ → Bool)))
theorem fact53 : ¬(Finite (ℕ → Bool)) :=
  propLogic7 _ _ fact47 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact54 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
theorem fact55 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool)) :=
  propLogic13 _ _ fact54 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → Bool)))
theorem fact56 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool) :=
  propLogic14 _ _ fact51 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → Bool)))
theorem fact57 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic15 _ _ _ fact35 fact39 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact58 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic16 _ _ fact57 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact59 : AlexandrovDiscrete Bool :=
  propLogic14 _ _ fact42 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact60 : LocallyCompactSpace Bool :=
  propLogic1 _ _ fact59 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact61 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic75 _ _ _ fact60 fact43 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact62 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact63 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic4 _ _ fact62 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact64 : TopologyByExample.OpenOrbitsSpace (ℕ → Bool) :=
  propLogic14 _ _ fact34 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → Bool)))
theorem fact65 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact66 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic4 _ _ fact65 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact67 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact68 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact67 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact69 : SecondCountableTopology (ℕ → Bool) :=
  propLogic4 _ _ fact68 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact70 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic76 _ _ _ _ _ fact66 fact46 fact69 fact40 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact71 : T2Space Bool :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact72 : T1Space Bool :=
  propLogic14 _ _ fact71 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact73 : T1Space (ℕ → Bool) :=
  propLogic4 _ _ fact72 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact74 : T2Space (ℕ → Bool) :=
  propLogic4 _ _ fact71 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact75 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic14 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact76 : TotallyDisconnectedSpace Bool :=
  propLogic68 _ _ _ _ fact43 fact67 fact75 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact77 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic4 _ _ fact76 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact78 : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
theorem fact79 : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact80 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h139 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h138 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) fact79 h139
    exact h138
theorem fact81 : T1Space TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic14 _ _ fact80 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact82 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
theorem fact83 : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic13 _ _ fact82 (fun _ ↦ «conditional_rule.finite-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact84 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic24 _ _ _ _ fact78 fact81 fact83 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact85 : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
theorem fact86 : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic1 _ _ fact85 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact87 : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic68 _ _ _ _ fact86 fact80 fact78 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact88 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
theorem fact89 : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic13 _ _ fact88 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact90 : ¬(IndiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic13 _ _ fact89 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact91 : ¬(PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic53 _ _ _ fact87 fact90 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact92 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h156 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h155 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic43 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact85 fact79 fact82 h156
  exact h155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact93 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h157 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h154 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic62 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact79 fact92 h157
  exact h154
theorem fact94 : WeaklyLocallyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic1 _ _ fact85 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact95 : RegularSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic29 _ _ _ fact80 fact94 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact96 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic24 _ _ _ _ fact95 fact78 fact83 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact97 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_finiteRank
theorem fact98 : ¬(DiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic13 _ _ fact97 (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact99 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic32 _ _ _ _ fact78 fact81 fact83 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact100 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic7 _ _ fact82 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact101 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic32 _ _ _ _ fact78 fact81 fact98 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact102 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic7 _ _ fact93 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact103 : T0Space TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact104 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic35 _ _ _ _ fact95 fact78 fact83 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact105 : TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_slh
theorem fact106 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
theorem fact107 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic14 _ _ fact106 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact108 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact109 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic7 _ _ fact108 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact110 : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic22 _ _ _ _ fact105 fact107 fact109 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact111 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact112 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h187 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h187
  (by
    let X := ℝ
    let h_uncountable := h187
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact113 : TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_stronglyTwoHomogeneous
theorem fact114 : TopologyByExample.BihomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic14 _ _ fact113 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact115 : ¬(Finite (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic7 _ _ fact108 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact116 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic15 _ _ _ fact111 fact115 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact117 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h198 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h198
  (by
    let X := ℝ
    let h_uncountable := h198
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact118 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact119 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic7 _ _ fact112 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact120 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ _ fact118 fact119 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact121 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic53 _ _ _ fact107 fact120 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact122 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h206 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h206
  (by
    let X := ℝ
    let h_uncountable := h206
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact123 : ¬(Countable (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic13 _ _ fact122 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact124 : TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_cdh
theorem fact125 : TopologyByExample.HomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact126 : ¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic34 _ _ _ fact125 fact123 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact127 : ¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_torsion
theorem fact128 : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic13 _ _ fact127 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact129 : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic14 _ _ fact125 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact130 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
theorem fact131 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact132 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact133 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic30 _ _ _ fact131 fact122 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact134 : TopologyByExample.OpenOrbitsSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic14 _ _ fact105 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact135 : ¬(TopologyByExample.RigidSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic7 _ _ fact108 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact136 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact137 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic7 _ _ fact136 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact138 : ¬(TotallySeparatedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic7 _ _ fact137 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact139 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact140 : TopologyByExample.BihomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact141 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact142 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h234 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h234
  have h235 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h234
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h235
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h234
    let h_infinite := h235
    exact (Infinite.not_finite))
theorem fact143 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ _ fact141 fact142 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact144 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact145 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ _ fact141 fact144 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact146 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h242 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h242
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h242
    exact (not_countable))
theorem fact147 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic8 _ _ _ fact141 fact146 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact148 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (WithDiscreteTopology ℝ)) :=
  propLogic15 _ _ _ fact141 fact144 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact149 : TopologyByExample.HomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact150 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact151 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact152 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic12 _ _ _ fact151 fact146 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact153 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ fact147 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact154 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact155 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact156 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic14 _ _ fact155 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact157 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact158 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic19 _ _ _ fact157 fact154 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact159 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic14 _ _ fact158 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact160 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.abelian
theorem fact161 : Finite TopologyByExample.FourPointCrown := inferInstance
theorem fact162 : CompactSpace TopologyByExample.FourPointCrown :=
  propLogic14 _ _ fact161 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FourPointCrown)))
theorem fact163 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown :=
  propLogic14 _ _ fact161 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FourPointCrown)))
theorem fact164 : T0Space TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.t0Space
theorem fact165 : ¬(T1Space TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_t1Space
theorem fact166 : ¬(R0Space TopologyByExample.FourPointCrown) :=
  propLogic45 _ _ _ fact164 fact165 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact167 : ¬(RegularSpace TopologyByExample.FourPointCrown) :=
  propLogic7 _ _ fact166 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FourPointCrown)))
theorem fact168 : ¬(CompletelyRegularSpace TopologyByExample.FourPointCrown) :=
  propLogic13 _ _ fact167 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FourPointCrown)))
theorem fact169 : PreconnectedSpace TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.preconnectedSpace
theorem fact170 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.FourPointCrown)))
theorem fact171 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic14 _ _ fact170 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.FourPointCrown)))
theorem fact172 : ¬(T2Space TopologyByExample.FourPointCrown) :=
  propLogic7 _ _ fact165 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact173 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown) :=
  propLogic13 _ _ fact172 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem fact174 : ¬(DiscreteTopology TopologyByExample.FourPointCrown) :=
  propLogic13 _ _ fact173 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FourPointCrown)))
theorem fact175 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)))
theorem fact176 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_hfpp
theorem fact177 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown) :=
  propLogic66 _ _ _ _ fact162 fact164 fact165 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact178 : ¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_rigid
theorem fact179 : TopologyByExample.ScatteredSpace TopologyByExample.FourPointCrown :=
  propLogic28 _ _ _ fact161 fact164 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.FourPointCrown)))
theorem fact180 : SecondCountableTopology TopologyByExample.FourPointCrown :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FourPointCrown)))
theorem fact181 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.FourPointCrown)))
theorem fact182 : ¬(TotallySeparatedSpace TopologyByExample.FourPointCrown) :=
  propLogic7 _ _ fact172 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem fact183 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact184 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact185 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact186 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact187 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic14 _ _ fact186 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact188 : ¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_countableHomeo
theorem fact189 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact190 : ¬(Finite (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact185 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact191 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact188 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact192 : TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_finitelyManyOrbits
theorem fact193 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact194 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact195 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact183 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact196 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact189 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact197 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact198 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact199 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic14 _ _ fact198 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact200 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic14 _ _ fact199 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact201 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_torsion
theorem fact202 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact197 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact203 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact204 : ¬(Finite ℕ) :=
  have h327 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h327
  (by
    let X := ℕ
    let h_infinite := h327
    exact (Infinite.not_finite))
theorem fact205 : ¬(CompactSpace ℕ) :=
  propLogic2 _ _ _ fact203 fact204 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact206 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic16 _ _ fact205 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact207 : Countable ℕ :=
  have h332 : Countable ℕ := inferInstance
  let : Countable ℕ := h332
  (by
    let X := ℕ
    let h_countable := h332
    exact (inferInstance))
theorem fact208 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic77 _ _ _ _ _ _ _ _ fact203 fact207 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact209 : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact208 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint ℕ)))
theorem fact210 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic1 _ _ fact203 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact211 : TopologyByExample.ScatteredSpace (OnePoint ℕ) :=
  propLogic33 _ _ fact210 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact212 : T0Space ℕ :=
  propLogic1 _ _ fact210 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact213 : T0Space (OnePoint ℕ) :=
  propLogic33 _ _ fact212 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact214 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact203 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact215 : T2Space ℕ :=
  propLogic1 _ _ fact214 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact216 : T1Space ℕ :=
  propLogic14 _ _ fact215 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact217 : T1Space (OnePoint ℕ) :=
  propLogic33 _ _ fact216 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact218 : WeaklyLocallyCompactSpace ℕ :=
  propLogic1 _ _ fact203 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact219 : T2Space (OnePoint ℕ) :=
  propLogic27 _ _ _ fact215 fact218 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact220 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h358 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h358
  have h359 : Countable ℕ := inferInstance
  let : Countable ℕ := h359
  have h360 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h358
    let h_countable := h359
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h358
    let h_countable := h359
    let h_countable_cofinal := h360
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition221 : Nonempty (Topology.WithUpper ℕ) := by
  have h362 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h363 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h362
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h363
  have h361 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h362
    let h_nonempty := h363
    exact (inferInstance))
  exact h361
theorem fact222 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have _h364 : Nonempty (Topology.WithUpper ℕ) := condition221
  propLogic13 _ _ fact220 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
theorem fact223 : CompactSpace (Topology.WithUpper ℕ) :=
  have h367 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h367
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact224 : TopologyByExample.RigidSpace (Topology.WithUpper ℕ) := TopologyByExample.HomeoGroups.rightOrderNat_rigid
theorem fact225 : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕ) :=
  propLogic14 _ _ fact224 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕ)))
theorem fact226 : CountablyCompactSpace (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕ)))
theorem fact227 : ¬(RegularSpace (Topology.WithUpper ℕ)) :=
  propLogic42 _ _ _ fact226 fact222 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact228 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕ)) :=
  propLogic13 _ _ fact227 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕ)))
theorem fact229 : Countable (Topology.WithUpper ℕ) :=
  have h377 : Countable ℕ := inferInstance
  let : Countable ℕ := h377
  (by
    let X := ℕ
    let h_countable := h377
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact230 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) := TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
theorem fact231 : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic14 _ _ fact224 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕ)))
theorem fact232 : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic14 _ _ fact231 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕ)))
theorem fact233 : ¬(DiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Topology.WithUpper ℕ)))
theorem fact234 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact235 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic7 _ _ fact222 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact236 : ¬(Finite (Topology.WithUpper ℕ)) :=
  propLogic53 _ _ _ fact234 fact235 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper ℕ)))
theorem fact237 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕ)) :=
  propLogic42 _ _ _ fact231 fact236 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕ)))
theorem fact238 : FirstCountableTopology (Topology.WithUpper ℕ) :=
  have h392 : Countable ℕ := inferInstance
  let : Countable ℕ := h392
  have h393 : ∀ x : ℕ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕ
    let h_countable := h392
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_countable := h392
    let h_countable_cofinal_below := h393
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
theorem fact239 : ¬(TopologyByExample.HasIsolatedPoint (Topology.WithUpper ℕ)) :=
  propLogic13 _ _ fact220 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (Topology.WithUpper ℕ)))
theorem fact240 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact241 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h399 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h399
  (by
    let X := ℕ
    let h_nontrivial := h399
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact242 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕ) :=
  propLogic44 _ _ _ fact224 fact241 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕ)) (h2 := h2))
theorem fact243 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact240 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
theorem fact244 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact240 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact245 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic60 _ _ _ fact243 fact241 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact246 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕ)) :=
  propLogic13 _ _ fact245 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕ)))
theorem fact247 : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕ)) :=
  propLogic45 _ _ _ fact224 fact241 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact248 : SecondCountableTopology (Topology.WithUpper ℕ) :=
  propLogic36 _ _ _ fact229 fact238 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕ)))
theorem fact249 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic12 _ _ _ fact244 fact233 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℕ)))
theorem fact250 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic15 _ _ _ fact229 fact249 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper ℕ)))
theorem fact251 : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕ)))
theorem fact252 : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic13 _ _ fact249 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Topology.WithUpper ℕ)))
theorem fact253 : ¬(TotallySeparatedSpace (Topology.WithUpper ℕ)) :=
  propLogic7 _ _ fact245 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpper ℕ)))
theorem fact254 : FirstCountableTopology TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instFirstCountableTopology
theorem fact255 : TopologyByExample.HomogeneousSpace TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.homogeneousSpace
theorem fact256 : TopologicalSpace.SeparableSpace TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instSeparableSpace
theorem fact257 : ¬(SecondCountableTopology TopologyByExample.SorgenfreyLine) := TopologyByExample.SorgenfreyLine.not_secondCountableTopology
theorem fact258 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SorgenfreyLine) :=
  propLogic53 _ _ _ fact256 fact257 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.SorgenfreyLine)))
theorem fact259 : T2Space TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instT2Space
theorem fact260 : T1Space TopologyByExample.SorgenfreyLine :=
  propLogic14 _ _ fact259 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SorgenfreyLine)))
theorem fact261 : T0Space TopologyByExample.SorgenfreyLine :=
  propLogic14 _ _ fact260 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SorgenfreyLine)))
theorem fact262 : ZeroDimensionalSpace TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instZeroDimensionalSpace
theorem fact263 : TotallySeparatedSpace TopologyByExample.SorgenfreyLine :=
  propLogic19 _ _ _ fact262 fact261 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.SorgenfreyLine)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared03
