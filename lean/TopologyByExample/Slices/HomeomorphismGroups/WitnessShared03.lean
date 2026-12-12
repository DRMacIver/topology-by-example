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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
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
theorem fact0 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact1 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact2 : TopologyByExample.ScatteredSpace Bool :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact3 : T0Space Bool :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact4 : T0Space (ℕ → Bool) :=
  propLogic35 _ _ fact3 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact5 : ¬(Subsingleton Bool) :=
  have h11 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h11
  (by
    let X := Bool
    let h_nontrivial := h11
    exact (not_subsingleton X))
theorem fact6 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic36 _ _ fact5 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact7 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool)) :=
  propLogic21 _ _ _ _ fact0 fact4 fact6 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → Bool)))
theorem fact8 : Finite Bool :=
  have h17 : Finite Bool := inferInstance
  let : Finite Bool := h17
  (by
    let X := Bool
    let h_finite := h17
    exact (inferInstance))
theorem fact9 : CompactSpace Bool :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact10 : CompactSpace (ℕ → Bool) :=
  propLogic35 _ _ fact9 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact11 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact12 : T2Space Bool :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact13 : T2Space (ℕ → Bool) :=
  propLogic35 _ _ fact12 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact14 : TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool) :=
  propLogic6 _ _ _ fact10 fact13 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → Bool)))
theorem fact15 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact16 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic35 _ _ fact15 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact17 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact18 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact19 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact20 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact21 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic1 _ _ fact20 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact22 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool)) :=
  propLogic12 _ _ _ fact21 fact17 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℕ → Bool)))
theorem fact23 : ¬(Finite (ℕ → Bool)) :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact24 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
theorem fact25 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool)) :=
  propLogic3 _ _ fact24 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → Bool)))
theorem fact26 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool) :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → Bool)))
theorem fact27 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic13 _ _ _ fact1 fact5 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact28 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic37 _ _ fact27 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact29 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic35 _ _ fact11 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact30 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact31 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic35 _ _ fact30 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact32 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact33 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact34 : SecondCountableTopology (ℕ → Bool) :=
  propLogic35 _ _ fact33 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact35 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic38 _ _ _ _ _ fact31 fact16 fact34 fact6 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact36 : T1Space Bool :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact37 : T1Space (ℕ → Bool) :=
  propLogic35 _ _ fact36 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact38 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact39 : TotallyDisconnectedSpace Bool :=
  propLogic26 _ _ _ _ fact9 fact32 fact38 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact40 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic35 _ _ fact39 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact41 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact42 : ¬(Finite ℕ) :=
  have h75 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h75
  (by
    let X := ℕ
    let h_infinite := h75
    exact (Infinite.not_finite))
theorem fact43 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic10 _ _ _ fact41 fact42 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact44 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact45 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact46 : ¬(CompactSpace ℕ) :=
  propLogic10 _ _ _ fact41 fact42 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact47 : TopologyByExample.CompactOpenHomeoGroup ℕ :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (ℕ)))
theorem fact48 : ¬(Subsingleton ℕ) :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact49 : ¬(PreconnectedSpace ℕ) :=
  propLogic10 _ _ _ fact41 fact48 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact50 : Countable ℕ :=
  have h88 : Countable ℕ := inferInstance
  let : Countable ℕ := h88
  (by
    let X := ℕ
    let h_countable := h88
    exact (inferInstance))
theorem fact51 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact52 : ¬(TopologyByExample.CountableHomeomorphismGroup ℕ) :=
  propLogic10 _ _ _ fact41 fact42 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (ℕ)))
theorem fact53 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℕ) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ)))
theorem fact54 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact55 : TopologyByExample.FinitelyManyOrbitsSpace ℕ :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ)))
theorem fact56 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic13 _ _ _ fact41 fact48 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact57 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact58 : TopologyByExample.StronglyLocallyHomogeneousSpace ℕ :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (ℕ)))
theorem fact59 : TopologyByExample.OpenOrbitsSpace ℕ :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ)))
theorem fact60 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact61 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact62 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic1 _ _ fact50 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact63 : T0Space ℕ :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact64 : T2Space ℕ :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact65 : T1Space ℕ :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact66 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℕ) :=
  propLogic25 _ _ _ fact41 fact42 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (ℕ)))
theorem fact67 : ZeroDimensionalSpace ℕ :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact68 : TotallySeparatedSpace ℕ :=
  propLogic20 _ _ _ fact67 fact63 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact69 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact70 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℕ) :=
  propLogic25 _ _ _ fact41 fact42 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (ℕ)))
theorem fact71 : WeaklyLocallyCompactSpace ℕ :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact72 : TopologyByExample.AbelianHomeomorphismGroup Bool := TopologyByExample.HomeoGroups.bool_abelian
theorem fact73 : TopologyByExample.CompactOpenHomeoGroup Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Bool)))
theorem fact74 : ¬(PreconnectedSpace Bool) :=
  propLogic10 _ _ _ fact1 fact5 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact75 : TopologyByExample.FiniteHomeomorphismGroup Bool :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Bool)))
theorem fact76 : TopologyByExample.CountableHomeomorphismGroup Bool :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Bool)))
theorem fact77 : TopologyByExample.FinitelyManyOrbitsSpace Bool :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Bool)))
theorem fact78 : TopologyByExample.StronglyLocallyHomogeneousSpace Bool :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (Bool)))
theorem fact79 : TopologyByExample.OpenOrbitsSpace Bool :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Bool)))
theorem fact80 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic39 _ _ _ fact27 fact18 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact81 : TopologicalSpace.SeparableSpace Bool :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact82 : TopologyByExample.TorsionHomeomorphismGroup Bool :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Bool)))
theorem fact83 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic37 _ _ fact46 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact84 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic40 _ _ _ _ _ _ _ _ fact41 fact50 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact85 : RegularSpace (OnePoint ℕ) :=
  propLogic41 _ _ _ _ fact64 fact71 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact86 : T2Space (OnePoint ℕ) :=
  propLogic42 _ _ _ fact64 fact71 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact87 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
theorem fact88 : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic43 _ _ _ _ fact85 fact86 fact87 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint ℕ)))
theorem fact89 : T0Space (OnePoint ℕ) :=
  propLogic44 _ _ fact63 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact90 : T1Space (OnePoint ℕ) :=
  propLogic44 _ _ fact65 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact91 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_abelian
theorem fact92 : Finite TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.finite
theorem fact93 : CompactSpace TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SierpinskiCube)))
theorem fact94 : PreconnectedSpace TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.preconnectedSpace
theorem fact95 : Countable TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.SierpinskiCube)))
theorem fact96 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact92 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)))
theorem fact97 : T0Space TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.t0Space
theorem fact98 : TopologyByExample.ScatteredSpace TopologyByExample.SierpinskiCube :=
  propLogic6 _ _ _ fact92 fact97 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.SierpinskiCube)))
theorem fact99 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact100 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic27 _ _ fact99 fact99 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact101 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact102 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact101 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact103 : TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic27 _ _ fact102 fact102 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact104 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact105 : SecondCountableTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic27 _ _ fact104 fact104 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact106 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact107 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic27 _ _ fact106 fact106 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact108 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact109 : T0Space TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact108 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem fact110 : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic27 _ _ fact109 fact109 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact111 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact112 : T1Space TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact113 : T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic27 _ _ fact112 fact112 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact114 : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic27 _ _ fact111 fact111 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared03
