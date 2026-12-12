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
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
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
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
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
public import TopologyByExample.Theorems.PolishSpacesCore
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
theorem fact0 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact1 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h3 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3
  (by
    let X := ℝ
    let h_uncountable := h3
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact2 : TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_stronglyTwoHomogeneous
theorem fact3 : TopologyByExample.BihomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact4 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
theorem fact5 : TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ) :=
  propLogic13 _ _ _ fact4 fact0 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact6 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact7 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact8 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic24 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact9 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact10 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact11 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h19 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h19
  (by
    let X := ℝ
    let h_uncountable := h19
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact12 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact13 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact14 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ _ fact12 fact13 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact15 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic30 _ _ _ fact10 fact14 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact16 : TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_cdh
theorem fact17 : TopologyByExample.HomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic7 _ _ fact17 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
theorem fact20 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact21 : ¬(TotallySeparatedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact22 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact23 : ¬(Finite ℕ) :=
  have h36 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h36
  (by
    let X := ℕ
    let h_infinite := h36
    exact (Infinite.not_finite))
theorem fact24 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic5 _ _ _ fact22 fact23 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact25 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact26 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact27 : ¬(CompactSpace ℕ) :=
  propLogic5 _ _ _ fact22 fact23 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact28 : TopologyByExample.CompactOpenHomeoGroup ℕ :=
  propLogic7 _ _ fact22 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (ℕ)))
theorem fact29 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic7 _ _ fact22 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact30 : ¬(Subsingleton ℕ) :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact31 : ¬(PreconnectedSpace ℕ) :=
  propLogic5 _ _ _ fact22 fact30 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact32 : Countable ℕ :=
  have h51 : Countable ℕ := inferInstance
  let : Countable ℕ := h51
  (by
    let X := ℕ
    let h_countable := h51
    exact (inferInstance))
theorem fact33 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic7 _ _ fact22 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact34 : ¬(TopologyByExample.CountableHomeomorphismGroup ℕ) :=
  propLogic5 _ _ _ fact22 fact23 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (ℕ)))
theorem fact35 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact36 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℕ) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ)))
theorem fact37 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact38 : TopologyByExample.FinitelyManyOrbitsSpace ℕ :=
  propLogic7 _ _ fact37 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ)))
theorem fact39 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic10 _ _ _ fact22 fact30 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact40 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact41 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact42 : TopologyByExample.StronglyLocallyHomogeneousSpace ℕ :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (ℕ)))
theorem fact43 : TopologyByExample.OpenOrbitsSpace ℕ :=
  propLogic7 _ _ fact42 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ)))
theorem fact44 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic2 _ _ fact24 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact45 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact46 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact47 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact48 : T0Space ℕ :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact49 : T2Space ℕ :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact50 : T1Space ℕ :=
  propLogic7 _ _ fact49 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact51 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℕ) :=
  propLogic32 _ _ _ fact22 fact23 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (ℕ)))
theorem fact52 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact53 : TotallySeparatedSpace ℕ :=
  propLogic13 _ _ _ fact52 fact48 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact54 : TotallyDisconnectedSpace ℕ :=
  propLogic7 _ _ fact53 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact55 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℕ) :=
  propLogic32 _ _ _ fact22 fact23 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (ℕ)))
theorem fact56 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact57 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
theorem fact58 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h101 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h101
  have h102 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h101
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h102
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h101
    let h_infinite := h102
    exact (Infinite.not_finite))
theorem fact59 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic5 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition60 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h106 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h106
  have h107 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h106
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h107
  have h105 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h106
    let h_infinite := h107
    exact (inferInstance))
  exact h105
theorem fact61 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  have _h108 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition60
  propLogic7 _ _ fact57 (fun _ ↦ «conditional_rule.discrete-nonempty-implies-admits-topological-group-structure» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact62 : TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact63 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic5 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact64 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic7 _ _ fact57 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact65 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h117 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h117
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h117
    exact (not_countable))
theorem fact66 : ¬(∀ S : Set (Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic22 _ _ _ fact57 fact65 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h1 := h1))
theorem fact67 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic5 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact68 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact69 : TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact70 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic7 _ _ fact69 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact71 : ¬(Subsingleton TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact72 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic10 _ _ _ fact57 fact71 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact73 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact74 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact75 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact76 : TopologyByExample.OpenOrbitsSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic7 _ _ fact75 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact77 : ¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact78 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact79 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact80 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact81 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact82 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic7 _ _ fact81 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact83 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic32 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact84 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact85 : TotallySeparatedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic13 _ _ _ fact84 fact80 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact86 : TotallyDisconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic7 _ _ fact85 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact87 : TopologyByExample.AbelianHomeomorphismGroup Bool := TopologyByExample.HomeoGroups.bool_abelian
theorem fact88 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact89 : Finite Bool :=
  have h162 : Finite Bool := inferInstance
  let : Finite Bool := h162
  (by
    let X := Bool
    let h_finite := h162
    exact (inferInstance))
theorem fact90 : AlexandrovDiscrete Bool :=
  propLogic7 _ _ fact89 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact91 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact92 : CompactSpace Bool :=
  propLogic7 _ _ fact89 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact93 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact94 : TopologyByExample.CompactOpenHomeoGroup Bool :=
  propLogic7 _ _ fact93 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Bool)))
theorem fact95 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic7 _ _ fact93 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact96 : ¬(Subsingleton Bool) :=
  have h175 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h175
  (by
    let X := Bool
    let h_nontrivial := h175
    exact (not_subsingleton X))
theorem fact97 : ¬(PreconnectedSpace Bool) :=
  propLogic5 _ _ _ fact93 fact96 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact98 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic7 _ _ fact93 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact99 : TopologyByExample.FiniteHomeomorphismGroup Bool :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Bool)))
theorem fact100 : TopologyByExample.CountableHomeomorphismGroup Bool :=
  propLogic7 _ _ fact99 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Bool)))
theorem fact101 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact102 : TopologyByExample.FinitelyManyOrbitsSpace Bool :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Bool)))
theorem fact103 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic10 _ _ _ fact93 fact96 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact104 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact105 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact106 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact107 : TopologyByExample.StronglyLocallyHomogeneousSpace Bool :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (Bool)))
theorem fact108 : TopologyByExample.OpenOrbitsSpace Bool :=
  propLogic7 _ _ fact107 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Bool)))
theorem fact109 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic79 _ _ _ fact103 fact88 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact110 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact111 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact112 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact113 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact114 : T0Space Bool :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact115 : T2Space Bool :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact116 : T1Space Bool :=
  propLogic7 _ _ fact115 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact117 : TopologyByExample.TorsionHomeomorphismGroup Bool :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Bool)))
theorem fact118 : TotallyDisconnectedSpace Bool :=
  propLogic18 _ _ _ _ fact92 fact101 fact98 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact119 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact120 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact121 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact122 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic7 _ _ fact121 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact123 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact124 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic7 _ _ fact123 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact125 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact126 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact125 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact127 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact126 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact128 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic56 _ _ _ _ fact120 fact124 fact127 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact129 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
theorem fact130 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic7 _ _ fact122 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact131 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FortTwoToC.Space :=
  propLogic14 _ _ _ fact130 fact123 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact132 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact125 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact133 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic32 _ _ _ fact129 fact132 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact134 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact135 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic22 _ _ _ fact134 fact132 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact136 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic61 _ _ fact129 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact137 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic22 _ _ _ fact120 fact132 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact138 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact135 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact139 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact140 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic32 _ _ _ fact130 fact137 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact141 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic61 _ _ fact129 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact142 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact143 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic19 _ _ _ fact123 fact142 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact144 : ¬(TopologyByExample.RigidSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic31 _ _ _ fact134 fact127 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact145 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact133 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact146 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact141 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact147 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact148 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic62 _ _ _ _ fact143 fact120 fact127 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact149 : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space :=
  propLogic39 _ _ _ fact120 fact124 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact150 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact151 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact152 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic7 _ _ fact151 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact153 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact154 : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact155 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic56 _ _ _ _ fact150 fact152 fact154 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact156 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact157 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic7 _ _ fact156 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact158 : ∀ s : Set TopologyByExample.FranklinRajagopalan, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact159 : ∀ s : Set TopologyByExample.FranklinRajagopalan, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  propLogic7 _ _ fact158 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.FranklinRajagopalan)) (h1 := h1))
theorem fact160 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact161 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic19 _ _ _ fact151 fact160 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact162 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic56 _ _ _ _ fact161 fact150 fact154 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact163 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic40 _ _ _ fact157 fact153 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact164 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic51 _ _ _ fact159 fact163 (fun _ h2 ↦ «conditional_rule.finite-cantor-bendixson-rank-countable-extent-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (h2 := h2))
theorem fact165 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic60 _ _ _ _ fact150 fact152 fact154 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact166 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact167 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact168 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact169 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic62 _ _ _ _ fact161 fact150 fact154 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact170 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact171 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact172 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact173 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact174 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact175 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact174 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact176 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ fact173 fact175 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact177 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact171 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact178 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ fact177 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact179 : ¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_countableHomeo
theorem fact180 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact181 : ¬(Finite (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact172 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact182 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact179 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact183 : TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_finitelyManyOrbits
theorem fact184 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact185 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ fact184 fact175 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact186 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact170 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact187 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact188 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact189 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ fact188 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact190 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ fact189 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact191 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_torsion
theorem fact192 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact193 : TopologyByExample.AbelianHomeomorphismGroup Unit :=
  propLogic7 _ _ fact192 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Unit)))
theorem fact194 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact195 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact196 : CompactSpace Unit :=
  propLogic80 _ _ _ fact194 fact195 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact197 : TopologyByExample.CompactOpenHomeoGroup Unit :=
  propLogic7 _ _ fact192 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Unit)))
theorem fact198 : Subsingleton Unit := inferInstance
theorem fact199 : DiscreteTopology Unit :=
  propLogic7 _ _ fact198 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact200 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic7 _ _ fact199 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact201 : TopologyByExample.CountableHomeomorphismGroup Unit :=
  propLogic7 _ _ fact198 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Unit)))
theorem fact202 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact203 : Finite Unit :=
  propLogic7 _ _ fact198 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact204 : TopologyByExample.FiniteHomeomorphismGroup Unit :=
  propLogic7 _ _ fact192 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Unit)))
theorem fact205 : TopologyByExample.FinitelyManyOrbitsSpace Unit :=
  propLogic7 _ _ fact198 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (Unit)))
theorem fact206 : TopologyByExample.HomeomorphismFixedPointProperty Unit :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (Unit)))
theorem fact207 : LocallyConnectedSpace Unit :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact208 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (Unit)))
theorem fact209 : TopologyByExample.OpenOrbitsSpace Unit :=
  propLogic7 _ _ fact198 (fun _ ↦ «conditional_rule.subsingleton-implies-open-orbits» (X := (Unit)))
theorem fact210 : TopologyByExample.PunctiformSpace Unit :=
  propLogic81 _ _ _ fact195 fact192 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact211 : SecondCountableTopology Unit :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact212 : TopologicalSpace.SeparableSpace Unit :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact213 : TopologyByExample.StronglyLocallyHomogeneousSpace Unit :=
  propLogic7 _ _ fact198 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Unit)))
theorem fact214 : T0Space Unit :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact215 : T2Space Unit :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact216 : T1Space Unit :=
  propLogic7 _ _ fact215 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact217 : TopologyByExample.TorsionHomeomorphismGroup Unit :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Unit)))
theorem fact218 : TotallyDisconnectedSpace Unit :=
  propLogic39 _ _ _ fact196 fact210 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact219 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact220 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic7 _ _ fact219 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact221 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact222 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic7 _ _ fact221 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact223 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact224 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact225 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact226 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact227 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite :=
  propLogic82 _ _ _ _ fact224 fact225 fact226 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact228 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact229 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact230 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic7 _ _ fact229 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact231 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic7 _ _ fact226 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact232 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic2 _ _ fact223 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact233 : ¬(Countable TopologyByExample.OpenRigidDendrite) :=
  propLogic83 _ _ _ _ _ fact222 fact231 fact220 fact232 (fun _ _ _ _ ↦ «conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact234 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact235 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact236 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition237 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h387 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h387
theorem fact238 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h388 : Nonempty TopologyByExample.OpenRigidDendrite := condition237
  propLogic2 _ _ fact236 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact239 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic84 _ _ _ _ fact219 fact235 fact238 (fun _ _ _ ↦ «conditional_rule.cdh-rigid-separable-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact240 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic7 _ _ fact219 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact241 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic7 _ _ fact240 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact242 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact243 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h397 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h396 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic15 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact234 fact242 h397
  exact h396
theorem fact244 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic9 _ _ fact243 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact245 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic31 _ _ _ fact240 fact232 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact246 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic41 _ _ _ _ fact230 fact231 fact238 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact247 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite :=
  propLogic38 _ _ _ fact219 fact238 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)) (h2 := h2))
theorem fact248 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact249 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic24 _ _ _ fact219 fact238 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact250 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic2 _ _ fact249 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact251 : T0Space TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact252 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact253 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic76 _ _ _ fact229 fact238 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact254 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic9 _ _ fact253 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact255 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic2 _ _ fact254 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact256 : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic85 _ _ fact248 fact248 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact257 : SecondCountableTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic85 _ _ fact234 fact234 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact258 : T0Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic85 _ _ fact251 fact251 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact259 : T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic85 _ _ fact231 fact231 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact260 : T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic85 _ _ fact226 fact226 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared03
