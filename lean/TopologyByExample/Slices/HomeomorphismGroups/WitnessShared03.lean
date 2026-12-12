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
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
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
theorem fact0 : TopologyByExample.AbelianHomeomorphismGroup Bool := TopologyByExample.HomeoGroups.bool_abelian
theorem fact1 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact2 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact3 : Finite Bool :=
  have h5 : Finite Bool := inferInstance
  let : Finite Bool := h5
  (by
    let X := Bool
    let h_finite := h5
    exact (inferInstance))
theorem fact4 : CompactSpace Bool :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact5 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact6 : TopologyByExample.CompactOpenHomeoGroup Bool :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Bool)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact8 : ¬(Subsingleton Bool) :=
  have h14 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h14
  (by
    let X := Bool
    let h_nontrivial := h14
    exact (not_subsingleton X))
theorem fact9 : ¬(PreconnectedSpace Bool) :=
  propLogic16 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact10 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact11 : TopologyByExample.FiniteHomeomorphismGroup Bool :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Bool)))
theorem fact12 : TopologyByExample.CountableHomeomorphismGroup Bool :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Bool)))
theorem fact13 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact14 : TopologyByExample.FinitelyManyOrbitsSpace Bool :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Bool)))
theorem fact15 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic9 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact16 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact17 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact18 : TopologyByExample.StronglyLocallyHomogeneousSpace Bool :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (Bool)))
theorem fact19 : TopologyByExample.OpenOrbitsSpace Bool :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Bool)))
theorem fact20 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic38 _ _ _ fact15 fact1 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact21 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact22 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact23 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact24 : T0Space Bool :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact25 : T2Space Bool :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact26 : T1Space Bool :=
  propLogic4 _ _ fact25 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact27 : TopologyByExample.TorsionHomeomorphismGroup Bool :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Bool)))
theorem fact28 : TotallyDisconnectedSpace Bool :=
  propLogic12 _ _ _ _ fact4 fact13 fact10 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact29 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact30 : Finite TopologyByExample.FourPointCrown := inferInstance
theorem fact31 : CompactSpace TopologyByExample.FourPointCrown :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FourPointCrown)))
theorem fact32 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FourPointCrown)))
theorem fact33 : T0Space TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.t0Space
theorem fact34 : ¬(T1Space TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_t1Space
theorem fact35 : ¬(R0Space TopologyByExample.FourPointCrown) :=
  propLogic39 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact36 : ¬(RegularSpace TopologyByExample.FourPointCrown) :=
  propLogic7 _ _ fact35 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FourPointCrown)))
theorem fact37 : ¬(CompletelyRegularSpace TopologyByExample.FourPointCrown) :=
  propLogic8 _ _ fact36 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FourPointCrown)))
theorem fact38 : PreconnectedSpace TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.preconnectedSpace
theorem fact39 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.FourPointCrown)))
theorem fact40 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.FourPointCrown)))
theorem fact41 : ¬(T2Space TopologyByExample.FourPointCrown) :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact42 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown) :=
  propLogic8 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem fact43 : ¬(DiscreteTopology TopologyByExample.FourPointCrown) :=
  propLogic8 _ _ fact42 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FourPointCrown)))
theorem fact44 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)))
theorem fact45 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_hfpp
theorem fact46 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown) :=
  propLogic40 _ _ _ _ fact31 fact33 fact34 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact47 : ¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_rigid
theorem fact48 : TopologyByExample.ScatteredSpace TopologyByExample.FourPointCrown :=
  propLogic5 _ _ _ fact30 fact33 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.FourPointCrown)))
theorem fact49 : SecondCountableTopology TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FourPointCrown)))
theorem fact50 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.FourPointCrown)))
theorem fact51 : ¬(TotallySeparatedSpace TopologyByExample.FourPointCrown) :=
  propLogic7 _ _ fact41 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem fact52 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact53 : ¬(Finite ℕ) :=
  have h90 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h90
  (by
    let X := ℕ
    let h_infinite := h90
    exact (Infinite.not_finite))
theorem fact54 : ¬(CompactSpace ℕ) :=
  propLogic16 _ _ _ fact52 fact53 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact55 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic10 _ _ fact54 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact56 : Countable ℕ :=
  have h95 : Countable ℕ := inferInstance
  let : Countable ℕ := h95
  (by
    let X := ℕ
    let h_countable := h95
    exact (inferInstance))
theorem fact57 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic41 _ _ _ _ _ _ _ _ fact52 fact56 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact58 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact59 : T2Space ℕ :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact60 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact61 : RegularSpace (OnePoint ℕ) :=
  propLogic42 _ _ _ _ fact59 fact60 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact62 : T2Space (OnePoint ℕ) :=
  propLogic43 _ _ _ fact59 fact60 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact63 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
theorem fact64 : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic44 _ _ _ _ fact61 fact62 fact63 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint ℕ)))
theorem fact65 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact66 : T0Space ℕ :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact67 : T0Space (OnePoint ℕ) :=
  propLogic45 _ _ fact66 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact68 : T1Space ℕ :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact69 : T1Space (OnePoint ℕ) :=
  propLogic45 _ _ fact68 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact70 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact71 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact72 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact73 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact74 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact75 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact76 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite :=
  propLogic46 _ _ _ _ fact73 fact74 fact75 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact77 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact78 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact79 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact80 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact81 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact82 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition83 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h134 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h134
theorem fact84 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h135 : Nonempty TopologyByExample.OpenRigidDendrite := condition83
  propLogic7 _ _ fact82 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact85 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic36 _ _ _ fact79 fact84 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact86 : ¬(Countable TopologyByExample.OpenRigidDendrite) :=
  propLogic39 _ _ _ fact81 fact85 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact87 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact88 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact89 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic47 _ _ _ _ fact70 fact88 fact84 (fun _ _ _ ↦ «conditional_rule.cdh-rigid-separable-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact90 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact91 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact92 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact93 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h149 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h148 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic6 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact87 fact92 h149
  exact h148
theorem fact94 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic8 _ _ fact93 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact95 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact72 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact96 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic24 _ _ _ fact90 fact95 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact97 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact98 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic39 _ _ _ fact70 fact84 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact99 : T0Space TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact100 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact101 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic8 _ _ fact85 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact102 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact101 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact103 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_abelian
theorem fact104 : Finite TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.finite
theorem fact105 : CompactSpace TopologyByExample.SierpinskiCube :=
  propLogic4 _ _ fact104 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SierpinskiCube)))
theorem fact106 : PreconnectedSpace TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.preconnectedSpace
theorem fact107 : Countable TopologyByExample.SierpinskiCube :=
  propLogic4 _ _ fact104 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.SierpinskiCube)))
theorem fact108 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)))
theorem fact109 : T0Space TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.t0Space
theorem fact110 : TopologyByExample.ScatteredSpace TopologyByExample.SierpinskiCube :=
  propLogic5 _ _ _ fact104 fact109 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.SierpinskiCube)))
theorem fact111 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact112 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact111 fact111 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact113 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact114 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact115 : TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact114 fact114 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact116 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact117 : SecondCountableTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact116 fact116 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact118 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact119 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact118 fact118 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact120 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact121 : T0Space TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem fact122 : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact121 fact121 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact123 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact124 : T1Space TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact123 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact125 : T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact124 fact124 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact126 : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact123 fact123 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared03
