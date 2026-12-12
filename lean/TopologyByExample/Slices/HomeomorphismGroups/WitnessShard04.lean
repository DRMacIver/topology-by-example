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
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared03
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
import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.IndecomposableExamples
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
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesExamples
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
Generated witness proof shard 04 for explicit study spaces.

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
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact2 : ¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact3 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_admitsTopologicalGroupStructure
private theorem fact4 : TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact5 : TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_hasCountableDispersionSet
private theorem fact7 : ¬(Countable TopologyByExample.DyadicSolenoid.Space) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact8 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic18 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact9 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic10 _ _ _ fact4 fact0 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact10 : CompactSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact11 : TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact12 : T2Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DyadicSolenoid.Space :=
  propLogic6 _ _ _ fact10 fact12 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_pathPreconnectedSpace
private theorem fact15 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic60 _ _ _ fact14 fact15 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-path-connected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)) (h2 := h2))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_uniquelyHomogeneous
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact19 : TopologyByExample.OpenOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact20 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_biconnected
private theorem fact21 : ¬(Subsingleton TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact22 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DyadicSolenoid.Space) :=
  propLogic19 _ _ _ fact3 fact21 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact23 : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact24 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic103 _ _ _ _ _ fact23 fact10 fact12 fact16 (fun _ _ _ _ ↦ «conditional_rule.compact-connected-t2-slh-implies-strongly-2-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact25 : WeaklyLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact26 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic76 _ _ _ fact11 fact25 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact27 : SecondCountableTopology TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact28 : TopologicalSpace.SeparableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact29 : RegularSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact30 : LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic76 _ _ _ fact29 fact25 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact31 : ¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_locallyConnectedSpace
private theorem fact32 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic104 _ _ _ _ _ _ fact26 fact28 fact23 fact30 fact31 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact33 : T1Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact34 : ¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact35 : ¬(Finite TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact36 : T0Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact37 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic4 _ _ Shared03.fact1 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
private theorem fact38 : TopologyByExample.UniquelyHomogeneousSpace Bool :=
  propLogic36 _ _ _ Shared03.fact20 Shared03.fact42 (fun _ _ ↦ «conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := (Bool)))
private theorem fact39 : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
private theorem fact40 : TopologyByExample.FiniteHomeomorphismGroup Empty :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Empty)))
private theorem fact41 : Subsingleton Empty := inferInstance
private theorem fact42 : TopologyByExample.CountableHomeomorphismGroup Empty :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Empty)))
private theorem fact43 : TopologyByExample.AbelianHomeomorphismGroup Empty :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Empty)))
private theorem fact44 : TopologyByExample.TorsionHomeomorphismGroup Empty :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Empty)))
private theorem fact45 : TopologyByExample.CompactOpenHomeoGroup Empty :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Empty)))
private theorem fact46 : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
private theorem fact47 : TopologyByExample.BihomogeneousSpace Empty := TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
private theorem fact48 : TopologyByExample.StronglyTwoHomogeneousSpace Empty :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Empty)))
private theorem fact49 : TopologyByExample.UniquelyHomogeneousSpace Empty :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Empty)))
private theorem fact50 : TopologyByExample.FinitelyManyOrbitsSpace Empty :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Empty)))
private theorem fact51 : TopologyByExample.OpenOrbitsSpace Empty :=
  propLogic4 _ _ fact46 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (Empty)))
private theorem fact52 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
private theorem fact53 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Empty) :=
  propLogic18 _ _ _ fact41 fact52 (fun _ _ ↦ «conditional_rule.subsingleton-hfpp-implies-admits-group» (X := (Empty)))
private theorem fact54 : TopologyByExample.StronglyLocallyHomogeneousSpace Empty :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Empty)))
private theorem fact55 : DiscreteTopology Empty :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Empty)))
private theorem fact56 : TopologyByExample.CountableDenseHomogeneousSpace Empty :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Empty)))
private theorem fact57 : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
private theorem fact58 : T2Space Empty :=
  propLogic4 _ _ fact57 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Empty)))
private theorem fact59 : T1Space Empty :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Empty)))
private theorem fact60 : Finite Empty :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Empty)))
private theorem fact61 : CompactSpace Empty :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Empty)))
private theorem fact62 : TopologyByExample.BiconnectedSpace Empty :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Empty)))
private theorem fact63 : PreconnectedSpace Empty :=
  propLogic4 _ _ fact62 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Empty)))
private theorem fact64 : TopologicalSpace.MetrizableSpace Empty :=
  propLogic4 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Empty)))
private theorem fact65 : T0Space Empty :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Empty)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition66 : Nonempty ℕ := by
  have h99 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h99
  have h98 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h99
    exact (inferInstance))
  exact h98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition67 : Nonempty (OnePoint ℕ) := by
  have h101 : Nonempty (OnePoint ℕ) := inferInstance
  exact h101
private theorem fact68 : ¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ)) :=
  have _h100 : Nonempty ℕ := condition66
  have _h102 : Nonempty (OnePoint ℕ) := condition67
  propLogic91 _ _ _ Shared02.fact69 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact69 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ)) := TopologyByExample.OpenProblemSpaceProperties.nat_prod_onePointNat_not_compactOpenHomeoGroup
private theorem fact70 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact71 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h107 : Nonempty ℕ := condition66
  have _h108 : Nonempty (OnePoint ℕ) := condition67
  propLogic91 _ _ _ Shared02.fact61 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact72 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h111 : Nonempty ℕ := condition66
  have _h112 : Nonempty (OnePoint ℕ) := condition67
  propLogic91 _ _ _ Shared02.fact52 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact73 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h115 : Nonempty ℕ := condition66
  have _h116 : Nonempty (OnePoint ℕ) := condition67
  propLogic91 _ _ _ Shared02.fact75 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact74 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_openOrbitsSpace
private theorem fact75 : ¬(TopologyByExample.HomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ × OnePoint ℕ)))
private theorem fact76 : ¬(TopologyByExample.BihomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic3 _ _ fact75 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact77 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact78 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  have _h125 : Nonempty ℕ := condition66
  have _h126 : Nonempty (OnePoint ℕ) := condition67
  propLogic105 _ _ _ _ _ Shared02.fact63 Shared02.fact79 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact79 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.finitelyManyOrbitsSpace
private theorem fact80 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ)) :=
  have _h129 : Nonempty ℕ := condition66
  have _h130 : Nonempty (OnePoint ℕ) := condition67
  propLogic91 _ _ _ Shared02.fact65 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact81 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact82 : Countable (OnePoint ℕ) :=
  propLogic16 _ _ Shared02.fact59 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact83 : Countable (ℕ × OnePoint ℕ) :=
  propLogic36 _ _ _ Shared02.fact59 fact82 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact84 : ¬(DiscreteTopology (ℕ × OnePoint ℕ)) :=
  have _h138 : Nonempty ℕ := condition66
  propLogic11 _ _ Shared00.fact54 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact85 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic106 _ _ _ fact83 fact84 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℕ × OnePoint ℕ)) (h2 := h2))
private theorem fact86 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ)) :=
  propLogic3 _ _ fact76 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact87 : T1Space (ℕ × OnePoint ℕ) :=
  propLogic36 _ _ _ Shared02.fact74 Shared00.fact68 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact88 : T2Space (ℕ × OnePoint ℕ) :=
  propLogic36 _ _ _ Shared02.fact73 Shared00.fact61 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact89 : ¬(CompactSpace (ℕ × OnePoint ℕ)) :=
  have _h148 : Nonempty ℕ := condition66
  have _h149 : Nonempty (OnePoint ℕ) := condition67
  propLogic107 _ _ _ Shared02.fact55 («conditional_rule.product-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact90 : ¬(PreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h152 : Nonempty ℕ := condition66
  have _h153 : Nonempty (OnePoint ℕ) := condition67
  propLogic107 _ _ _ Shared02.fact58 («conditional_rule.product-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact91 : TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogic36 _ _ _ Shared02.fact66 Shared00.fact63 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact92 : ¬(Finite (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact93 : T0Space (ℕ × OnePoint ℕ) :=
  propLogic36 _ _ _ Shared02.fact72 Shared00.fact66 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact94 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact95 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h166 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h166
  have h167 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h166
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h167
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h166
    let h_infinite := h167
    exact (Infinite.not_finite))
private theorem fact96 : ¬(TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ _ fact94 fact95 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact97 : ¬(TopologyByExample.RigidSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact96 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (WithDiscreteTopology ℝ)))
private theorem fact98 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic108 _ _ fact97 («conditional_rule.open-extension-rigid» (X := (WithDiscreteTopology ℝ)))
private theorem fact99 : ¬(TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ _ fact94 fact95 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact100 : ¬(TopologyByExample.FiniteHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact101 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic108 _ _ fact100 («conditional_rule.open-extension-finite-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact102 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic108 _ _ fact99 («conditional_rule.open-extension-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact103 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic108 _ _ fact96 («conditional_rule.open-extension-abelian-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact104 : ¬(TopologyByExample.TorsionHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic31 _ _ _ fact94 fact95 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact105 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic108 _ _ fact104 («conditional_rule.open-extension-torsion-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact106 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic109 _ _ fact94 («conditional_rule.open-extension-discrete-compact-open-homeo-group» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition107 : Nonempty (WithDiscreteTopology ℝ) := by
  have h189 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h189
  have h190 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h189
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h190
  have h188 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h189
    let h_infinite := h190
    exact (inferInstance))
  exact h188
private theorem fact108 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h191 : Nonempty (WithDiscreteTopology ℝ) := condition107
  propLogic100 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact109 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
private theorem fact110 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
private theorem fact111 : T0Space (sp0) :=
  propLogic16 _ _ fact110 («conditional_rule.open-extension-t0» (X := (WithDiscreteTopology ℝ)))
private theorem fact112 : ¬(T1Space (sp0)) :=
  have _h201 : Nonempty (WithDiscreteTopology ℝ) := condition107
  propLogic58 _ («conditional_rule.open-extension-not-t1» (X := (WithDiscreteTopology ℝ)))
private theorem fact113 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic10 _ _ _ fact111 fact112 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact114 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact115 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact116 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
private theorem fact117 : TopologyByExample.BihomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact116 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
private theorem fact118 : TopologyByExample.HomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (WithDiscreteTopology ℝ)))
private theorem fact119 : TopologyByExample.FinitelyManyOrbitsSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact120 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic16 _ _ fact119 («conditional_rule.open-extension-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact121 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h217 : Nonempty (WithDiscreteTopology ℝ) := condition107
  propLogic101 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact122 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic102 _ («conditional_rule.open-extension-hfpp» (X := (WithDiscreteTopology ℝ)))
private theorem fact123 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact124 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h228 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h228
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h228
    exact (not_countable))
private theorem fact125 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic35 _ _ _ fact94 fact124 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
private theorem fact126 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
private theorem fact127 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic108 _ _ fact126 («conditional_rule.open-extension-separable» (X := (WithDiscreteTopology ℝ)))
private theorem fact128 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic24 _ _ fact127 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact129 : ¬(CompletelyRegularSpace (sp0)) :=
  have _h235 : Nonempty (WithDiscreteTopology ℝ) := condition107
  propLogic58 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithDiscreteTopology ℝ)))
private theorem fact130 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic3 _ _ fact129 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact131 : ¬(T2Space (sp0)) :=
  have _h239 : Nonempty (WithDiscreteTopology ℝ) := condition107
  propLogic58 _ («conditional_rule.open-extension-not-t2» (X := (WithDiscreteTopology ℝ)))
private theorem fact132 : CompactSpace (sp0) :=
  propLogic102 _ («conditional_rule.open-extension-compact» (X := (WithDiscreteTopology ℝ)))
private theorem fact133 : PreconnectedSpace (sp0) :=
  propLogic102 _ («conditional_rule.open-extension-connected» (X := (WithDiscreteTopology ℝ)))
private theorem fact134 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h246 : Nonempty (WithDiscreteTopology ℝ) := condition107
  propLogic58 _ («conditional_rule.open-extension-not-metrizable» (X := (WithDiscreteTopology ℝ)))
private theorem fact135 : ¬(DiscreteTopology (sp0)) :=
  have _h249 : Nonempty (WithDiscreteTopology ℝ) := condition107
  propLogic58 _ («conditional_rule.open-extension-not-discrete» (X := (WithDiscreteTopology ℝ)))
private theorem fact136 : ¬(Finite (sp0)) :=
  propLogic108 _ _ fact95 («conditional_rule.open-extension-finite» (X := (WithDiscreteTopology ℝ)))
-- 00000111001100011111100: dyadic-solenoid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space) ∧ (T1Space TopologyByExample.DyadicSolenoid.Space) ∧ (T2Space TopologyByExample.DyadicSolenoid.Space) ∧ (CompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(Finite TopologyByExample.DyadicSolenoid.Space)) := ⟨fact2, fact1, fact8, fact9, fact0, fact13, fact5, fact4, fact16, fact17, fact18, fact19, fact22, fact24, fact32, fact3, fact33, fact12, fact10, fact23, fact11, fact34, fact35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow (TopologyByExample.DyadicSolenoid.Space) = (fun i ↦ (2067680 : Nat).testBit i.val) :=
  Core.mk_realises 2067680 (dec_false fact2) (dec_false fact1) (dec_false fact8) (dec_false fact9) (dec_false fact0) (dec_true fact13) (dec_true fact5) (dec_true fact4) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_true fact19) (dec_false fact22) (dec_false fact24) (dec_false fact32) (dec_true fact3) (dec_true fact33) (dec_true fact12) (dec_true fact10) (dec_true fact23) (dec_true fact11) (dec_false fact34) (dec_false fact35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2067680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DyadicSolenoid.Space), inferInstance, fact36, realises21⟩
-- 01111111111101111110111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(TopologyByExample.RigidSpace Bool)) ∧ (TopologyByExample.FiniteHomeomorphismGroup Bool) ∧ (TopologyByExample.CountableHomeomorphismGroup Bool) ∧ (TopologyByExample.AbelianHomeomorphismGroup Bool) ∧ (TopologyByExample.TorsionHomeomorphismGroup Bool) ∧ (TopologyByExample.CompactOpenHomeoGroup Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Bool) ∧ (TopologyByExample.UniquelyHomogeneousSpace Bool) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Bool)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (T1Space Bool) ∧ (T2Space Bool) ∧ (CompactSpace Bool) ∧ (¬(PreconnectedSpace Bool)) ∧ (TopologicalSpace.MetrizableSpace Bool) ∧ (DiscreteTopology Bool) ∧ (Finite Bool) := ⟨Shared03.fact51, Shared03.fact47, Shared03.fact46, Shared03.fact42, Shared03.fact53, Shared03.fact43, Shared03.fact20, Shared03.fact19, fact37, fact38, Shared03.fact48, Shared03.fact50, Shared03.fact27, Shared03.fact49, Shared03.fact39, Shared03.fact18, Shared03.fact37, Shared03.fact12, Shared03.fact9, Shared03.fact44, Shared03.fact11, Shared03.fact1, Shared03.fact8⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (Bool) = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  Core.mk_realises 7860222 (dec_false Shared03.fact51) (dec_true Shared03.fact47) (dec_true Shared03.fact46) (dec_true Shared03.fact42) (dec_true Shared03.fact53) (dec_true Shared03.fact43) (dec_true Shared03.fact20) (dec_true Shared03.fact19) (dec_true fact37) (dec_true fact38) (dec_true Shared03.fact48) (dec_true Shared03.fact50) (dec_false Shared03.fact27) (dec_true Shared03.fact49) (dec_true Shared03.fact39) (dec_true Shared03.fact18) (dec_true Shared03.fact37) (dec_true Shared03.fact12) (dec_true Shared03.fact9) (dec_false Shared03.fact44) (dec_true Shared03.fact11) (dec_true Shared03.fact1) (dec_true Shared03.fact8)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared03.fact3, realises47⟩
-- 11111111111101101111111: empty-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (TopologyByExample.RigidSpace Empty) ∧ (TopologyByExample.FiniteHomeomorphismGroup Empty) ∧ (TopologyByExample.CountableHomeomorphismGroup Empty) ∧ (TopologyByExample.AbelianHomeomorphismGroup Empty) ∧ (TopologyByExample.TorsionHomeomorphismGroup Empty) ∧ (TopologyByExample.CompactOpenHomeoGroup Empty) ∧ (TopologyByExample.HomogeneousSpace Empty) ∧ (TopologyByExample.BihomogeneousSpace Empty) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Empty) ∧ (TopologyByExample.UniquelyHomogeneousSpace Empty) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Empty) ∧ (TopologyByExample.OpenOrbitsSpace Empty) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Empty)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Empty) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Empty) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty)) ∧ (T1Space Empty) ∧ (T2Space Empty) ∧ (CompactSpace Empty) ∧ (PreconnectedSpace Empty) ∧ (TopologicalSpace.MetrizableSpace Empty) ∧ (DiscreteTopology Empty) ∧ (Finite Empty) := ⟨fact39, fact40, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact53, fact54, fact56, fact52, fact59, fact58, fact61, fact63, fact64, fact55, fact60⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow (Empty) = (fun i ↦ (8351743 : Nat).testBit i.val) :=
  Core.mk_realises 8351743 (dec_true fact39) (dec_true fact40) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_true fact45) (dec_true fact46) (dec_true fact47) (dec_true fact48) (dec_true fact49) (dec_true fact50) (dec_true fact51) (dec_false fact53) (dec_true fact54) (dec_true fact56) (dec_false fact52) (dec_true fact59) (dec_true fact58) (dec_true fact61) (dec_true fact63) (dec_true fact64) (dec_true fact55) (dec_true fact60)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8351743 : Nat).testBit i.val) :=
  ⟨(Empty), inferInstance, fact65, realises55⟩
-- 00000000001000001100100: discrete-naturals-times-opc-discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ))) ∧ (T1Space (ℕ × OnePoint ℕ)) ∧ (T2Space (ℕ × OnePoint ℕ)) ∧ (¬(CompactSpace (ℕ × OnePoint ℕ))) ∧ (¬(PreconnectedSpace (ℕ × OnePoint ℕ))) ∧ (TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ)) ∧ (¬(DiscreteTopology (ℕ × OnePoint ℕ))) ∧ (¬(Finite (ℕ × OnePoint ℕ))) := ⟨fact68, fact70, fact71, fact72, fact73, fact69, fact75, fact76, fact77, fact78, fact79, fact74, fact80, fact81, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact84, fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow (ℕ × OnePoint ℕ) = (fun i ↦ (1246208 : Nat).testBit i.val) :=
  Core.mk_realises 1246208 (dec_false fact68) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact69) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_true fact79) (dec_false fact74) (dec_false fact80) (dec_false fact81) (dec_false fact85) (dec_false fact86) (dec_true fact87) (dec_true fact88) (dec_false fact89) (dec_false fact90) (dec_true fact91) (dec_false fact84) (dec_false fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1246208 : Nat).testBit i.val) :=
  ⟨(ℕ × OnePoint ℕ), inferInstance, fact93, realises58⟩
-- 00000100001010100011000: open-extension(discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) := ⟨fact98, fact101, fact102, fact103, fact105, fact106, fact108, fact113, fact114, fact115, fact120, fact121, fact122, fact123, fact128, fact130, fact112, fact131, fact132, fact133, fact134, fact135, fact136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (807968 : Nat).testBit i.val) :=
  Core.mk_realises 807968 (dec_false fact98) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact105) (dec_true fact106) (dec_false fact108) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_true fact120) (dec_false fact121) (dec_true fact122) (dec_false fact123) (dec_true fact128) (dec_false fact130) (dec_false fact112) (dec_false fact131) (dec_true fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (807968 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)), inferInstance, fact111, realises61⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
