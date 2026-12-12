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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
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
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact1 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup Circle) :=
  propLogic16 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (Circle)))
theorem fact4 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact5 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact6 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact7 : PreconnectedSpace Circle :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact8 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact9 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact10 : ¬(DiscreteTopology Circle) :=
  propLogic8 _ _ fact9 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact11 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact12 : ¬(Countable Circle) :=
  propLogic32 _ _ _ fact10 fact11 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact13 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact14 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact15 : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogic33 _ _ _ _ fact13 fact5 fact14 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
theorem fact16 : ¬(TopologyByExample.CountableHomeomorphismGroup Circle) :=
  propLogic34 _ _ _ fact15 fact12 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (Circle)))
theorem fact17 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact18 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic8 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition19 : Nonempty Circle := by
  have h21 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h21
theorem fact20 : ¬(Subsingleton Circle) :=
  have _h22 : Nonempty Circle := condition19
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact21 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogic9 _ _ _ fact0 fact20 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact22 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact23 : TopologyByExample.StronglyLocallyHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_slh
theorem fact24 : TopologyByExample.OpenOrbitsSpace Circle :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle)))
theorem fact25 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact26 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic7 _ _ fact18 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact27 : TopologicalSpace.SeparableSpace Circle :=
  propLogic35 _ _ _ fact13 fact5 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact28 : T0Space Circle :=
  propLogic35 _ _ _ fact27 fact11 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact29 : T2Space Circle :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact30 : T1Space Circle :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact31 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic7 _ _ fact25 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact32 : ¬(TotallySeparatedSpace Circle) :=
  propLogic7 _ _ fact31 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact33 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact34 : ¬(Finite ℕ) :=
  have h44 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h44
  (by
    let X := ℕ
    let h_infinite := h44
    exact (Infinite.not_finite))
theorem fact35 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic16 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact36 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact37 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact38 : ¬(CompactSpace ℕ) :=
  propLogic16 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact39 : TopologyByExample.CompactOpenHomeoGroup ℕ :=
  propLogic4 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (ℕ)))
theorem fact40 : ¬(Subsingleton ℕ) :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact41 : ¬(PreconnectedSpace ℕ) :=
  propLogic16 _ _ _ fact33 fact40 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact42 : Countable ℕ :=
  have h57 : Countable ℕ := inferInstance
  let : Countable ℕ := h57
  (by
    let X := ℕ
    let h_countable := h57
    exact (inferInstance))
theorem fact43 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic4 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact44 : ¬(TopologyByExample.CountableHomeomorphismGroup ℕ) :=
  propLogic16 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (ℕ)))
theorem fact45 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℕ) :=
  propLogic7 _ _ fact44 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ)))
theorem fact46 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact47 : TopologyByExample.FinitelyManyOrbitsSpace ℕ :=
  propLogic4 _ _ fact46 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ)))
theorem fact48 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic9 _ _ _ fact33 fact40 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact49 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact50 : TopologyByExample.StronglyLocallyHomogeneousSpace ℕ :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (ℕ)))
theorem fact51 : TopologyByExample.OpenOrbitsSpace ℕ :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ)))
theorem fact52 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic7 _ _ fact35 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact53 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact54 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact55 : T0Space ℕ :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact56 : T2Space ℕ :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact57 : T1Space ℕ :=
  propLogic4 _ _ fact56 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact58 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℕ) :=
  propLogic24 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (ℕ)))
theorem fact59 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact60 : TotallySeparatedSpace ℕ :=
  propLogic26 _ _ _ fact59 fact55 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact61 : TotallyDisconnectedSpace ℕ :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact62 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℕ) :=
  propLogic24 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (ℕ)))
theorem fact63 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact64 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic10 _ _ fact38 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact65 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic36 _ _ _ _ _ _ _ _ fact33 fact42 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact66 : RegularSpace (OnePoint ℕ) :=
  propLogic37 _ _ _ _ fact56 fact63 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact67 : T2Space (OnePoint ℕ) :=
  propLogic38 _ _ _ fact56 fact63 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact68 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
theorem fact69 : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic39 _ _ _ _ fact66 fact67 fact68 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint ℕ)))
theorem fact70 : T0Space (OnePoint ℕ) :=
  propLogic40 _ _ fact55 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact71 : T1Space (OnePoint ℕ) :=
  propLogic40 _ _ fact57 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact72 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_abelian
theorem fact73 : Finite TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.finite
theorem fact74 : CompactSpace TopologyByExample.SierpinskiCube :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SierpinskiCube)))
theorem fact75 : PreconnectedSpace TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.preconnectedSpace
theorem fact76 : Countable TopologyByExample.SierpinskiCube :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.SierpinskiCube)))
theorem fact77 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)))
theorem fact78 : T0Space TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.t0Space
theorem fact79 : TopologyByExample.ScatteredSpace TopologyByExample.SierpinskiCube :=
  propLogic5 _ _ _ fact73 fact78 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.SierpinskiCube)))
theorem fact80 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact81 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic41 _ _ fact80 fact80 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact82 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact83 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact84 : TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic41 _ _ fact83 fact83 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact85 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact86 : SecondCountableTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic41 _ _ fact85 fact85 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact87 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact88 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic41 _ _ fact87 fact87 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact89 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact90 : T0Space TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem fact91 : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic41 _ _ fact90 fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact92 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact93 : T1Space TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact94 : T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic41 _ _ fact93 fact93 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact95 : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic41 _ _ fact92 fact92 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact96 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact97 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact98 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact99 : T2Space unitInterval :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact100 : TopologyByExample.CompactOpenHomeoGroup unitInterval :=
  propLogic5 _ _ _ fact97 fact99 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (unitInterval)))
theorem fact101 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact102 : PreconnectedSpace unitInterval :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact103 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact104 : ¬(DiscreteTopology unitInterval) :=
  propLogic7 _ _ fact103 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact105 : TopologyByExample.FinitelyManyOrbitsSpace unitInterval := TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
theorem fact106 : T1Space unitInterval :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact107 : ¬(Subsingleton unitInterval) :=
  propLogic7 _ _ fact96 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact108 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic28 _ _ _ _ fact102 fact106 fact107 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact109 : TopologyByExample.HomeomorphismFixedPointProperty unitInterval :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (unitInterval)))
theorem fact110 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact111 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic42 _ _ _ fact102 fact110 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact112 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact113 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic43 _ _ fact103 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact114 : T0Space unitInterval :=
  propLogic4 _ _ fact106 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact115 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic7 _ _ fact112 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact116 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic7 _ _ fact115 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared02
