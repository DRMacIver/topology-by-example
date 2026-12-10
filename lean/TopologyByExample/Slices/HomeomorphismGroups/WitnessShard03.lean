/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared02
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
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
import TopologyByExample.Theorems.SmallClasses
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
Generated witness proof shard 03 for explicit study spaces.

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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
private noncomputable abbrev sp0 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
private theorem fact0 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_torsion
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic10 _ _ fact0 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact2 : ¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic11 _ _ fact1 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact3 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_admitsTopologicalGroupStructure
private theorem fact4 : TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact5 : TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_hasCountableDispersionSet
private theorem fact7 : ¬(Countable TopologyByExample.DyadicSolenoid.Space) :=
  propLogic10 _ _ fact6 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact8 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic9 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact9 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic0 _ _ _ fact4 fact0 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact10 : CompactSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact11 : TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact12 : T2Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DyadicSolenoid.Space :=
  propLogic22 _ _ _ fact10 fact12 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_pathPreconnectedSpace
private theorem fact15 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic52 _ _ _ fact14 fact15 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-path-connected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)) (h2 := h2))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_uniquelyHomogeneous
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic8 _ _ fact5 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact19 : TopologyByExample.OpenOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact20 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_biconnected
private theorem fact21 : ¬(Subsingleton TopologyByExample.DyadicSolenoid.Space) :=
  propLogic11 _ _ fact20 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact22 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DyadicSolenoid.Space) :=
  propLogic15 _ _ _ fact3 fact21 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact23 : T1Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic8 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact24 : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact25 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic78 _ _ _ _ _ fact23 fact24 fact15 fact14 (fun _ _ _ h4 ↦ «conditional_rule.slh-t1-connected-not-tpd-implies-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)) (h4 := h4))
private theorem fact26 : WeaklyLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact27 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic53 _ _ _ fact11 fact26 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact28 : SecondCountableTopology TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact29 : TopologicalSpace.SeparableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic3 _ _ fact28 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact30 : RegularSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact31 : LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic53 _ _ _ fact30 fact26 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact32 : ¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_locallyConnectedSpace
private theorem fact33 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic79 _ _ _ _ _ _ fact27 fact29 fact24 fact31 fact32 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact34 : ¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogic10 _ _ fact32 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact35 : ¬(Finite TopologyByExample.DyadicSolenoid.Space) :=
  propLogic11 _ _ fact7 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact36 : T0Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic8 _ _ fact23 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact37 : TopologyByExample.StronglyTwoHomogeneousSpace ℕ :=
  propLogic3 _ _ Shared02.fact0 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
private theorem fact38 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℕ) :=
  propLogic31 _ _ _ Shared02.fact0 Shared02.fact1 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition39 : Nonempty ℕ := by
  have h57 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h57
  have h56 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h57
    exact (inferInstance))
  exact h56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition40 : Nonempty (OnePoint ℕ) := by
  have h59 : Nonempty (OnePoint ℕ) := inferInstance
  exact h59
private theorem fact41 : ¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ)) :=
  have _h58 : Nonempty ℕ := condition39
  have _h60 : Nonempty (OnePoint ℕ) := condition40
  propLogic72 _ _ _ Shared02.fact19 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact42 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ)) := TopologyByExample.OpenProblemSpaceProperties.nat_prod_onePointNat_not_compactOpenHomeoGroup
private theorem fact43 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  propLogic11 _ _ fact42 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact44 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h65 : Nonempty ℕ := condition39
  have _h66 : Nonempty (OnePoint ℕ) := condition40
  propLogic72 _ _ _ Shared02.fact11 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact45 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h69 : Nonempty ℕ := condition39
  have _h70 : Nonempty (OnePoint ℕ) := condition40
  propLogic72 _ _ _ Shared02.fact2 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact46 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h73 : Nonempty ℕ := condition39
  have _h74 : Nonempty (OnePoint ℕ) := condition40
  propLogic72 _ _ _ Shared02.fact25 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact47 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_openOrbitsSpace
private theorem fact48 : ¬(TopologyByExample.HomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic10 _ _ fact47 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ × OnePoint ℕ)))
private theorem fact49 : ¬(TopologyByExample.BihomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic10 _ _ fact48 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact50 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic11 _ _ fact49 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact51 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  have _h83 : Nonempty ℕ := condition39
  have _h84 : Nonempty (OnePoint ℕ) := condition40
  propLogic80 _ _ _ _ _ Shared02.fact13 fact38 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact52 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.finitelyManyOrbitsSpace
private theorem fact53 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ)) :=
  have _h87 : Nonempty ℕ := condition39
  have _h88 : Nonempty (OnePoint ℕ) := condition40
  propLogic72 _ _ _ Shared02.fact15 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact54 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact55 : Countable (OnePoint ℕ) :=
  propLogic7 _ _ Shared02.fact9 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact56 : Countable (ℕ × OnePoint ℕ) :=
  propLogic25 _ _ _ Shared02.fact9 fact55 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact57 : ¬(DiscreteTopology (ℕ × OnePoint ℕ)) :=
  have _h96 : Nonempty ℕ := condition39
  propLogic1 _ _ Shared00.fact3 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact58 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic81 _ _ _ fact56 fact57 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℕ × OnePoint ℕ)) (h2 := h2))
private theorem fact59 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ)) :=
  propLogic10 _ _ fact49 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact60 : T1Space (ℕ × OnePoint ℕ) :=
  propLogic25 _ _ _ Shared02.fact24 Shared00.fact17 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact61 : T2Space (ℕ × OnePoint ℕ) :=
  propLogic25 _ _ _ Shared02.fact23 Shared00.fact10 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact62 : ¬(CompactSpace (ℕ × OnePoint ℕ)) :=
  have _h106 : Nonempty ℕ := condition39
  have _h107 : Nonempty (OnePoint ℕ) := condition40
  propLogic82 _ _ _ Shared02.fact5 («conditional_rule.product-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact63 : ¬(PreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h110 : Nonempty ℕ := condition39
  have _h111 : Nonempty (OnePoint ℕ) := condition40
  propLogic82 _ _ _ Shared02.fact8 («conditional_rule.product-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact64 : TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogic25 _ _ _ Shared02.fact16 Shared00.fact12 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact65 : ¬(Finite (ℕ × OnePoint ℕ)) :=
  propLogic11 _ _ fact42 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact66 : T0Space (ℕ × OnePoint ℕ) :=
  propLogic25 _ _ _ Shared02.fact22 Shared00.fact15 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact67 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact68 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h124 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h124
  have h125 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h124
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h125
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h124
    let h_infinite := h125
    exact (Infinite.not_finite))
private theorem fact69 : ¬(TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ _ fact67 fact68 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact70 : ¬(TopologyByExample.RigidSpace (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ fact69 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (WithDiscreteTopology ℝ)))
private theorem fact71 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic83 _ _ fact70 («conditional_rule.open-extension-rigid» (X := (WithDiscreteTopology ℝ)))
private theorem fact72 : ¬(TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ _ fact67 fact68 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact73 : ¬(TopologyByExample.FiniteHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ fact72 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact74 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic83 _ _ fact73 («conditional_rule.open-extension-finite-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact75 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic83 _ _ fact72 («conditional_rule.open-extension-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact76 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic83 _ _ fact69 («conditional_rule.open-extension-abelian-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact77 : ¬(TopologyByExample.TorsionHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic31 _ _ _ fact67 fact68 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact78 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic83 _ _ fact77 («conditional_rule.open-extension-torsion-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact79 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic84 _ _ fact67 («conditional_rule.open-extension-discrete-compact-open-homeo-group» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition80 : Nonempty (WithDiscreteTopology ℝ) := by
  have h147 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h147
  have h148 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h147
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h148
  have h146 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h147
    let h_infinite := h148
    exact (inferInstance))
  exact h146
private theorem fact81 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h149 : Nonempty (WithDiscreteTopology ℝ) := condition80
  propLogic74 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact82 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact67 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
private theorem fact83 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact82 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
private theorem fact84 : T0Space (sp0) :=
  propLogic7 _ _ fact83 («conditional_rule.open-extension-t0» (X := (WithDiscreteTopology ℝ)))
private theorem fact85 : ¬(T1Space (sp0)) :=
  have _h159 : Nonempty (WithDiscreteTopology ℝ) := condition80
  propLogic50 _ («conditional_rule.open-extension-not-t1» (X := (WithDiscreteTopology ℝ)))
private theorem fact86 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic0 _ _ _ fact84 fact85 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact87 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact86 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact88 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact81 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact89 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
private theorem fact90 : TopologyByExample.BihomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
private theorem fact91 : TopologyByExample.HomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact90 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (WithDiscreteTopology ℝ)))
private theorem fact92 : TopologyByExample.FinitelyManyOrbitsSpace (WithDiscreteTopology ℝ) :=
  propLogic8 _ _ fact91 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact93 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic7 _ _ fact92 («conditional_rule.open-extension-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact94 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h175 : Nonempty (WithDiscreteTopology ℝ) := condition80
  propLogic75 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact95 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic76 _ («conditional_rule.open-extension-hfpp» (X := (WithDiscreteTopology ℝ)))
private theorem fact96 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact94 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact97 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h186 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h186
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h186
    exact (not_countable))
private theorem fact98 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic85 _ _ _ fact67 fact97 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
private theorem fact99 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ fact98 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
private theorem fact100 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic83 _ _ fact99 («conditional_rule.open-extension-separable» (X := (WithDiscreteTopology ℝ)))
private theorem fact101 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic77 _ _ fact100 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact102 : ¬(T2Space (sp0)) :=
  have _h193 : Nonempty (WithDiscreteTopology ℝ) := condition80
  propLogic50 _ («conditional_rule.open-extension-not-t2» (X := (WithDiscreteTopology ℝ)))
private theorem fact103 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic0 _ _ _ fact84 fact102 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact104 : CompactSpace (sp0) :=
  propLogic76 _ («conditional_rule.open-extension-compact» (X := (WithDiscreteTopology ℝ)))
private theorem fact105 : PreconnectedSpace (sp0) :=
  propLogic76 _ («conditional_rule.open-extension-connected» (X := (WithDiscreteTopology ℝ)))
private theorem fact106 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h201 : Nonempty (WithDiscreteTopology ℝ) := condition80
  propLogic50 _ («conditional_rule.open-extension-not-metrizable» (X := (WithDiscreteTopology ℝ)))
private theorem fact107 : ¬(DiscreteTopology (sp0)) :=
  have _h204 : Nonempty (WithDiscreteTopology ℝ) := condition80
  propLogic50 _ («conditional_rule.open-extension-not-discrete» (X := (WithDiscreteTopology ℝ)))
private theorem fact108 : ¬(Finite (sp0)) :=
  propLogic83 _ _ fact68 («conditional_rule.open-extension-finite» (X := (WithDiscreteTopology ℝ)))
-- 00000111001100011111100: dyadic-solenoid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space) ∧ (T1Space TopologyByExample.DyadicSolenoid.Space) ∧ (T2Space TopologyByExample.DyadicSolenoid.Space) ∧ (CompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(Finite TopologyByExample.DyadicSolenoid.Space)) := ⟨fact2, fact1, fact8, fact9, fact0, fact13, fact5, fact4, fact16, fact17, fact18, fact19, fact22, fact25, fact33, fact3, fact23, fact12, fact10, fact24, fact11, fact34, fact35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow (TopologyByExample.DyadicSolenoid.Space) = (fun i ↦ (2067680 : Nat).testBit i.val) :=
  Core.mk_realises 2067680 (dec_false fact2) (dec_false fact1) (dec_false fact8) (dec_false fact9) (dec_false fact0) (dec_true fact13) (dec_true fact5) (dec_true fact4) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_true fact19) (dec_false fact22) (dec_false fact25) (dec_false fact33) (dec_true fact3) (dec_true fact23) (dec_true fact12) (dec_true fact10) (dec_true fact24) (dec_true fact11) (dec_false fact34) (dec_false fact35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2067680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DyadicSolenoid.Space), inferInstance, fact36, realises21⟩
-- 00000111101101111100110: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.RigidSpace ℕ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℕ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℕ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℕ) ∧ (TopologyByExample.OpenOrbitsSpace ℕ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (T1Space ℕ) ∧ (T2Space ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (¬(PreconnectedSpace ℕ)) ∧ (TopologicalSpace.MetrizableSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (¬(Finite ℕ)) := ⟨Shared02.fact19, Shared02.fact12, Shared02.fact11, Shared02.fact2, Shared02.fact25, Shared02.fact6, Shared02.fact13, Shared02.fact4, fact37, fact38, Shared02.fact14, Shared02.fact18, Shared02.fact15, Shared02.fact17, Shared02.fact10, Shared02.fact3, Shared02.fact24, Shared02.fact23, Shared02.fact5, Shared02.fact8, Shared02.fact16, Shared02.fact0, Shared02.fact1⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (ℕ) = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  Core.mk_realises 3403232 (dec_false Shared02.fact19) (dec_false Shared02.fact12) (dec_false Shared02.fact11) (dec_false Shared02.fact2) (dec_false Shared02.fact25) (dec_true Shared02.fact6) (dec_true Shared02.fact13) (dec_true Shared02.fact4) (dec_true fact37) (dec_false fact38) (dec_true Shared02.fact14) (dec_true Shared02.fact18) (dec_false Shared02.fact15) (dec_true Shared02.fact17) (dec_true Shared02.fact10) (dec_true Shared02.fact3) (dec_true Shared02.fact24) (dec_true Shared02.fact23) (dec_false Shared02.fact5) (dec_false Shared02.fact8) (dec_true Shared02.fact16) (dec_true Shared02.fact0) (dec_false Shared02.fact1)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared02.fact22, realises26⟩
-- 00000000001000001100100: discrete-naturals-times-opc-discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ))) ∧ (T1Space (ℕ × OnePoint ℕ)) ∧ (T2Space (ℕ × OnePoint ℕ)) ∧ (¬(CompactSpace (ℕ × OnePoint ℕ))) ∧ (¬(PreconnectedSpace (ℕ × OnePoint ℕ))) ∧ (TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ)) ∧ (¬(DiscreteTopology (ℕ × OnePoint ℕ))) ∧ (¬(Finite (ℕ × OnePoint ℕ))) := ⟨fact41, fact43, fact44, fact45, fact46, fact42, fact48, fact49, fact50, fact51, fact52, fact47, fact53, fact54, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact57, fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow (ℕ × OnePoint ℕ) = (fun i ↦ (1246208 : Nat).testBit i.val) :=
  Core.mk_realises 1246208 (dec_false fact41) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact42) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_true fact52) (dec_false fact47) (dec_false fact53) (dec_false fact54) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_true fact64) (dec_false fact57) (dec_false fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1246208 : Nat).testBit i.val) :=
  ⟨(ℕ × OnePoint ℕ), inferInstance, fact66, realises58⟩
-- 00000100001010100011000: open-extension(discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) := ⟨fact71, fact74, fact75, fact76, fact78, fact79, fact81, fact86, fact87, fact88, fact93, fact94, fact95, fact96, fact101, fact103, fact85, fact102, fact104, fact105, fact106, fact107, fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (807968 : Nat).testBit i.val) :=
  Core.mk_realises 807968 (dec_false fact71) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact78) (dec_true fact79) (dec_false fact81) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact93) (dec_false fact94) (dec_true fact95) (dec_false fact96) (dec_true fact101) (dec_false fact103) (dec_false fact85) (dec_false fact102) (dec_true fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (807968 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)), inferInstance, fact84, realises61⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
