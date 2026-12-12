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
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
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
public import TopologyByExample.Theorems.Connectedness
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
public import TopologyByExample.Theorems.GridProperties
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
  propLogic0 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact3 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact4 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact5 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact6 : TopologyByExample.CompactOpenHomeoGroup ℕ :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (ℕ)))
theorem fact7 : ¬(Subsingleton ℕ) :=
  propLogic9 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact8 : ¬(PreconnectedSpace ℕ) :=
  propLogic0 _ _ _ fact0 fact7 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact9 : Countable ℕ :=
  have h17 : Countable ℕ := inferInstance
  let : Countable ℕ := h17
  (by
    let X := ℕ
    let h_countable := h17
    exact (inferInstance))
theorem fact10 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact11 : ¬(TopologyByExample.CountableHomeomorphismGroup ℕ) :=
  propLogic0 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (ℕ)))
theorem fact12 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℕ) :=
  propLogic9 _ _ fact11 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ)))
theorem fact13 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact14 : TopologyByExample.FinitelyManyOrbitsSpace ℕ :=
  propLogic8 _ _ fact13 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ)))
theorem fact15 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic13 _ _ _ fact0 fact7 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact16 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact17 : TopologyByExample.StronglyLocallyHomogeneousSpace ℕ :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (ℕ)))
theorem fact18 : TopologyByExample.OpenOrbitsSpace ℕ :=
  propLogic8 _ _ fact17 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ)))
theorem fact19 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic9 _ _ fact2 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact20 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact21 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact22 : T0Space ℕ :=
  propLogic3 _ _ fact20 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact23 : T2Space ℕ :=
  propLogic3 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact24 : T1Space ℕ :=
  propLogic8 _ _ fact23 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact25 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℕ) :=
  propLogic30 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (ℕ)))
theorem fact26 : ZeroDimensionalSpace ℕ :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact27 : TotallySeparatedSpace ℕ :=
  propLogic31 _ _ _ fact26 fact22 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact28 : TotallyDisconnectedSpace ℕ :=
  propLogic8 _ _ fact27 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact29 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℕ) :=
  propLogic30 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (ℕ)))
theorem fact30 : WeaklyLocallyCompactSpace ℕ :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact31 : TopologyByExample.AbelianHomeomorphismGroup Bool := TopologyByExample.HomeoGroups.bool_abelian
theorem fact32 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact33 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic3 _ _ fact32 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact34 : Finite Bool :=
  have h64 : Finite Bool := inferInstance
  let : Finite Bool := h64
  (by
    let X := Bool
    let h_finite := h64
    exact (inferInstance))
theorem fact35 : CompactSpace Bool :=
  propLogic8 _ _ fact34 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact36 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact37 : TopologyByExample.CompactOpenHomeoGroup Bool :=
  propLogic8 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Bool)))
theorem fact38 : ¬(Subsingleton Bool) :=
  have h71 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h71
  (by
    let X := Bool
    let h_nontrivial := h71
    exact (not_subsingleton X))
theorem fact39 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact36 fact38 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact40 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic8 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact41 : TopologyByExample.FiniteHomeomorphismGroup Bool :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Bool)))
theorem fact42 : TopologyByExample.CountableHomeomorphismGroup Bool :=
  propLogic8 _ _ fact41 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Bool)))
theorem fact43 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact44 : TopologyByExample.FinitelyManyOrbitsSpace Bool :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Bool)))
theorem fact45 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic13 _ _ _ fact36 fact38 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact46 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic3 _ _ fact33 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact47 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact48 : TopologyByExample.StronglyLocallyHomogeneousSpace Bool :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (Bool)))
theorem fact49 : TopologyByExample.OpenOrbitsSpace Bool :=
  propLogic8 _ _ fact48 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Bool)))
theorem fact50 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic32 _ _ _ fact45 fact32 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact51 : TopologyByExample.ScatteredSpace Bool :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact52 : SecondCountableTopology Bool :=
  propLogic3 _ _ fact43 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact53 : T0Space Bool :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact54 : T2Space Bool :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact55 : T1Space Bool :=
  propLogic8 _ _ fact54 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact56 : TopologyByExample.TorsionHomeomorphismGroup Bool :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Bool)))
theorem fact57 : TotallyDisconnectedSpace Bool :=
  propLogic33 _ _ _ _ fact35 fact43 fact40 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact58 : Finite TopologyByExample.FourPointCrown := inferInstance
theorem fact59 : CompactSpace TopologyByExample.FourPointCrown :=
  propLogic8 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FourPointCrown)))
theorem fact60 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown :=
  propLogic8 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FourPointCrown)))
theorem fact61 : PreconnectedSpace TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.preconnectedSpace
theorem fact62 : Countable TopologyByExample.FourPointCrown :=
  propLogic8 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.FourPointCrown)))
theorem fact63 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.FourPointCrown)))
theorem fact64 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic8 _ _ fact63 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.FourPointCrown)))
theorem fact65 : ¬(T1Space TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_t1Space
theorem fact66 : ¬(T2Space TopologyByExample.FourPointCrown) :=
  propLogic9 _ _ fact65 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact67 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown) :=
  propLogic12 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem fact68 : ¬(DiscreteTopology TopologyByExample.FourPointCrown) :=
  propLogic12 _ _ fact67 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FourPointCrown)))
theorem fact69 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)))
theorem fact70 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_hfpp
theorem fact71 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.FourPointCrown)))
theorem fact72 : T0Space TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.t0Space
theorem fact73 : ¬(R0Space TopologyByExample.FourPointCrown) :=
  propLogic17 _ _ _ fact72 fact65 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact74 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown) :=
  propLogic18 _ _ _ fact71 fact73 (fun _ _ ↦ «conditional_rule.open-orbits-torsion-implies-r0» (X := (TopologyByExample.FourPointCrown)))
theorem fact75 : ¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_rigid
theorem fact76 : TopologyByExample.ScatteredSpace TopologyByExample.FourPointCrown :=
  propLogic19 _ _ _ fact58 fact72 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.FourPointCrown)))
theorem fact77 : SecondCountableTopology TopologyByExample.FourPointCrown :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FourPointCrown)))
theorem fact78 : ¬(TotallySeparatedSpace TopologyByExample.FourPointCrown) :=
  propLogic9 _ _ fact66 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem fact79 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic34 _ _ _ fact2 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
theorem fact80 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact81 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact82 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic8 _ _ fact81 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact83 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact84 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite :=
  propLogic8 _ _ fact83 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition85 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h146 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition86 : Nonempty ℕ := by
  have h149 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h149
  have h148 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h149
    exact (inferInstance))
  exact h148
theorem fact87 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  have _h147 : Nontrivial TopologyByExample.OpenRigidDendrite := condition85
  have _h150 : Nonempty ℕ := condition86
  propLogic35 _ _ _ _ _ fact82 fact28 fact84 fact6 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
theorem fact88 : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic34 _ _ _ fact11 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
theorem fact89 : ¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic36 _ _ _ fact1 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
theorem fact90 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic34 _ _ _ fact12 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
theorem fact91 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic8 _ _ fact83 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact92 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact93 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic9 _ _ fact92 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact94 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic37 _ _ _ fact91 fact93 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact95 : ¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  have _h165 : Nontrivial TopologyByExample.OpenRigidDendrite := condition85
  have _h166 : Nonempty ℕ := condition86
  propLogic38 _ _ _ _ fact82 fact28 fact94 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
theorem fact96 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic34 _ _ _ fact19 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
theorem fact97 : T0Space TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact98 : T0Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogic39 _ _ _ fact97 fact22 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
theorem fact99 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic34 _ _ _ fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
theorem fact100 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact101 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ fact100 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact102 : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ fact101 fact101 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact103 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact104 : SecondCountableTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ fact103 fact103 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact105 : T0Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ fact97 fact97 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact106 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact107 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic8 _ _ fact106 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact108 : T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ fact107 fact107 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact109 : T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ fact106 fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared02
