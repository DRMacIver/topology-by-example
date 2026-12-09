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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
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
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SlitCompletion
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
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared base-space witness facts (shard 02).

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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared02
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
theorem fact0 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1 : ¬(Finite ℕ) :=
  have h4 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4
  (by
    let X := ℕ
    let h_infinite := h4
    exact (Infinite.not_finite))
theorem fact2 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic7 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact3 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact4 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact5 : ¬(CompactSpace ℕ) :=
  propLogic7 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact6 : TopologyByExample.CompactOpenHomeoGroup ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (ℕ)))
theorem fact7 : ¬(Subsingleton ℕ) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact8 : ¬(PreconnectedSpace ℕ) :=
  propLogic7 _ _ _ fact0 fact7 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact9 : Countable ℕ :=
  have h17 : Countable ℕ := inferInstance
  let : Countable ℕ := h17
  (by
    let X := ℕ
    let h_countable := h17
    exact (inferInstance))
theorem fact10 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact11 : ¬(TopologyByExample.CountableHomeomorphismGroup ℕ) :=
  propLogic7 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (ℕ)))
theorem fact12 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℕ) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ)))
theorem fact13 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact14 : TopologyByExample.FinitelyManyOrbitsSpace ℕ :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ)))
theorem fact15 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic9 _ _ _ fact0 fact7 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact16 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact17 : TopologyByExample.StronglyLocallyHomogeneousSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (ℕ)))
theorem fact18 : TopologyByExample.OpenOrbitsSpace ℕ :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ)))
theorem fact19 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact20 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact21 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact22 : T0Space ℕ :=
  propLogic1 _ _ fact20 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact23 : T2Space ℕ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact24 : T1Space ℕ :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact25 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℕ) :=
  propLogic21 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (ℕ)))
theorem fact26 : ZeroDimensionalSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact27 : TotallySeparatedSpace ℕ :=
  propLogic22 _ _ _ fact26 fact22 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact28 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact29 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.abelian
theorem fact30 : ¬(CompactSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compact
theorem fact31 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
theorem fact32 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.countableHomeo
theorem fact33 : ¬(Finite TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact34 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_torsion
theorem fact35 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers) :=
  propLogic6 _ _ fact34 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact36 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
theorem fact37 : TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact38 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact39 : ¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact40 : T0Space TopologyByExample.RightOrderIntegers := inferInstance
theorem fact41 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact42 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact43 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact44 : T2Space unitInterval :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact45 : TopologyByExample.CompactOpenHomeoGroup unitInterval :=
  propLogic14 _ _ _ fact42 fact44 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (unitInterval)))
theorem fact46 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact47 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact48 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact49 : CountablyCompactSpace unitInterval :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact50 : ¬(DiscreteTopology unitInterval) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact51 : TopologyByExample.FinitelyManyOrbitsSpace unitInterval := TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
theorem fact52 : T1Space unitInterval :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact53 : ¬(Subsingleton unitInterval) :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact54 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic15 _ _ _ _ fact47 fact52 fact53 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact55 : TopologyByExample.HomeomorphismFixedPointProperty unitInterval :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (unitInterval)))
theorem fact56 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact57 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic3 _ _ _ fact47 fact56 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact58 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact59 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)))
theorem fact60 : SecondCountableTopology unitInterval :=
  propLogic14 _ _ _ fact49 fact59 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)))
theorem fact61 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (unitInterval)))
theorem fact62 : T0Space unitInterval :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact63 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact64 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared02
