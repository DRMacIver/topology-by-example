/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.BaireSpace
import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.DyadicSolenoid
import TopologyByExample.Spaces.ErdosClopen
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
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
import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.DomainTheorySeedValues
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
import TopologyByExample.Theorems.OrdinalPerfectNormality
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
import TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals
/-!
Generated witness proof shard 06 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)
private noncomputable abbrev sp1 := (ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp2 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp3 := (TopologyByExample.Appert) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp4 := (ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)
private noncomputable abbrev sp5 := (ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)
private noncomputable abbrev sp6 := (ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)
private noncomputable abbrev sp7 := (TopologyByExample.FourPointCrown) ⊕ (Bool)
private theorem fact0 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DyadicSolenoid.Space :=
  propLogic12 _ _ _ Shared00.fact108 Shared00.fact129 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact1 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic92 _ _ _ Shared00.fact125 Shared00.fact132 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-path-connected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)) (h2 := h2))
private theorem fact2 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic175 _ _ _ _ _ Shared00.fact112 Shared00.fact108 Shared00.fact129 fact1 (fun _ _ _ _ ↦ «conditional_rule.compact-connected-t2-slh-implies-strongly-2-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact3 : TopologicalSpace.SeparableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ Shared00.fact128 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact4 : LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic2 _ _ _ Shared00.fact126 Shared00.fact110 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact5 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic27 _ _ _ _ _ _ Shared00.fact111 fact3 Shared00.fact112 fact4 Shared00.fact117 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact6 : TopologyByExample.UniquelyHomogeneousSpace Bool :=
  propLogic11 _ _ _ Shared03.fact142 Shared03.fact125 (fun _ _ ↦ «conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := (Bool)))
private theorem fact7 : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
private theorem fact8 : TopologyByExample.FiniteHomeomorphismGroup Empty :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Empty)))
private theorem fact9 : Subsingleton Empty := inferInstance
private theorem fact10 : TopologyByExample.CountableHomeomorphismGroup Empty :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Empty)))
private theorem fact11 : TopologyByExample.AbelianHomeomorphismGroup Empty :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Empty)))
private theorem fact12 : TopologyByExample.TorsionHomeomorphismGroup Empty :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Empty)))
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup Empty :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Empty)))
private theorem fact14 : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
private theorem fact15 : TopologyByExample.BihomogeneousSpace Empty := TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
private theorem fact16 : TopologyByExample.StronglyTwoHomogeneousSpace Empty :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Empty)))
private theorem fact17 : TopologyByExample.UniquelyHomogeneousSpace Empty :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Empty)))
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace Empty :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Empty)))
private theorem fact19 : TopologyByExample.OpenOrbitsSpace Empty :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (Empty)))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
private theorem fact21 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Empty) :=
  propLogic8 _ _ _ fact9 fact20 (fun _ _ ↦ «conditional_rule.subsingleton-hfpp-implies-admits-group» (X := (Empty)))
private theorem fact22 : TopologyByExample.StronglyLocallyHomogeneousSpace Empty :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Empty)))
private theorem fact23 : DiscreteTopology Empty :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Empty)))
private theorem fact24 : TopologyByExample.CountableDenseHomogeneousSpace Empty :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Empty)))
private theorem fact25 : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
private theorem fact26 : T2Space Empty :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Empty)))
private theorem fact27 : T1Space Empty :=
  propLogic3 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Empty)))
private theorem fact28 : Finite Empty :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Empty)))
private theorem fact29 : CompactSpace Empty :=
  propLogic3 _ _ fact28 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Empty)))
private theorem fact30 : TopologyByExample.BiconnectedSpace Empty :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Empty)))
private theorem fact31 : PreconnectedSpace Empty :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Empty)))
private theorem fact32 : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
private theorem fact33 : TopologicalSpace.MetrizableSpace Empty :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (Empty)))
private theorem fact34 : T0Space Empty :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Empty)))
private theorem fact35 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic109 _ _ _ Shared03.fact147 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition36 : Nontrivial TopologyByExample.FourPointCrown := by
  have h60 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nonempty Bool := by
  have h63 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h63
  have h62 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h63
    exact (inferInstance))
  exact h62
private theorem fact38 : TopologyByExample.FiniteHomeomorphismGroup (sp7) :=
  have _h61 : Nontrivial TopologyByExample.FourPointCrown := condition36
  have _h64 : Nonempty Bool := condition37
  propLogic176 _ _ _ _ _ Shared03.fact167 Shared03.fact156 Shared03.fact168 Shared03.fact137 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact39 : TopologyByExample.CountableHomeomorphismGroup (sp7) :=
  have _h67 : Nontrivial TopologyByExample.FourPointCrown := condition36
  have _h68 : Nonempty Bool := condition37
  propLogic176 _ _ _ _ _ Shared03.fact167 Shared03.fact156 Shared03.fact169 Shared03.fact138 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact40 : TopologyByExample.AbelianHomeomorphismGroup (sp7) :=
  have _h71 : Nontrivial TopologyByExample.FourPointCrown := condition36
  have _h72 : Nonempty Bool := condition37
  propLogic110 _ _ _ _ _ Shared03.fact167 Shared03.fact156 Shared03.fact158 Shared03.fact125 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact41 : TopologyByExample.TorsionHomeomorphismGroup (sp7) :=
  have _h75 : Nontrivial TopologyByExample.FourPointCrown := condition36
  have _h76 : Nonempty Bool := condition37
  propLogic176 _ _ _ _ _ Shared03.fact167 Shared03.fact156 Shared03.fact180 Shared03.fact155 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact42 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h79 : Nontrivial TopologyByExample.FourPointCrown := condition36
  have _h80 : Nonempty Bool := condition37
  propLogic110 _ _ _ _ _ Shared03.fact167 Shared03.fact156 Shared03.fact161 Shared03.fact132 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact43 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h83 : Nontrivial TopologyByExample.FourPointCrown := condition36
  have _h84 : Nonempty Bool := condition37
  propLogic111 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact167 Shared03.fact156 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact44 : T0Space (sp7) :=
  propLogic104 _ _ _ Shared03.fact162 Shared03.fact152 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact45 : ¬(T1Space (sp7)) :=
  propLogic103 _ _ _ Shared03.fact163 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact46 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic1 _ _ _ fact44 fact45 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition47 : Nonempty TopologyByExample.FourPointCrown := by
  have h94 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h94
private theorem fact48 : ¬(PreconnectedSpace (sp7)) :=
  have _h95 : Nonempty TopologyByExample.FourPointCrown := condition47
  have _h96 : Nonempty Bool := condition37
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact49 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic103 _ _ _ Shared03.fact181 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact50 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic92 _ _ _ fact48 fact49 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact51 : ¬(DiscreteTopology (sp7)) :=
  propLogic103 _ _ _ Shared03.fact172 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact52 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic93 _ _ _ fact48 fact51 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact53 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact173 Shared03.fact140 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact54 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic103 _ _ _ Shared03.fact175 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact55 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) :=
  propLogic105 _ _ _ Shared03.fact174 Shared03.fact141 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact56 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic103 _ _ _ Shared03.fact179 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact57 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic177 _ _ _ _ _ _ _ Shared03.fact178 Shared03.fact149 Shared03.fact177 Shared03.fact172 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact58 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic103 _ _ _ Shared03.fact166 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact59 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic4 _ _ fact58 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact60 : ¬(T2Space (sp7)) :=
  propLogic103 _ _ _ Shared03.fact170 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact61 : CompactSpace (sp7) :=
  propLogic104 _ _ _ Shared03.fact160 Shared03.fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact62 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic103 _ _ _ Shared03.fact171 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact63 : Finite (sp7) :=
  propLogic104 _ _ _ Shared03.fact159 Shared03.fact127 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact64 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic34 _ _ _ Shared01.fact123 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact65 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic34 _ _ _ Shared01.fact120 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact66 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic34 _ _ _ Shared01.fact116 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact67 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic34 _ _ _ Shared01.fact105 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact68 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic34 _ _ _ Shared01.fact126 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact69 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic34 _ _ _ Shared01.fact111 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact70 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact71 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem fact72 : PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact71 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition73 : Nontrivial (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h145 : Nontrivial (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := inferInstance
  exact h145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition74 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := by
  have h147 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
  exact h147
private theorem fact75 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h146 : Nontrivial (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition73
  have _h148 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition74
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ fact72 Shared01.fact127 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact76 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
private theorem fact77 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem fact78 : T0Space (sp0) :=
  propLogic39 _ _ _ fact77 Shared01.fact125 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact79 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact80 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h160 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h160
  have h161 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h160
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h161
  have h162 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h160
    let h_nontrivial := h161
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h162
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h160
    let h_nontrivial := h161
    let h_nonempty := h162
    exact (inferInstance))
private theorem fact81 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic65 _ _ fact80 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem fact82 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic17 _ _ _ fact79 fact81 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem fact83 : ¬(T1Space (sp0)) :=
  propLogic91 _ _ _ fact82 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact84 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic1 _ _ _ fact78 fact83 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h169 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h169
private theorem fact86 : ¬(PreconnectedSpace (sp0)) :=
  have _h170 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition85
  have _h171 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition74
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact87 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact88 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem fact89 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem fact90 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h182 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h182
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h182
    exact (not_countable))
private theorem fact91 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic178 _ _ _ _ _ fact87 fact88 fact89 fact90 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem fact92 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact91 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem fact93 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic91 _ _ _ fact92 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact94 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic92 _ _ _ fact86 fact93 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact95 : ¬(DiscreteTopology (sp0)) :=
  propLogic37 _ _ _ Shared01.fact117 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact96 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic93 _ _ _ fact86 fact95 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact97 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h192 : Nontrivial (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition73
  have _h193 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition74
  propLogic38 _ _ _ _ fact72 Shared01.fact127 Shared01.fact121 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact98 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic37 _ _ _ Shared01.fact122 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact99 : TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem fact100 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h200 : Nontrivial (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition73
  have _h201 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition74
  propLogic94 _ _ _ _ fact72 Shared01.fact127 fact99 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact101 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic37 _ _ _ Shared01.fact124 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact102 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic17 _ _ _ fact80 fact90 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
private theorem fact103 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact102 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem fact104 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic91 _ _ _ fact103 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact105 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic45 _ _ fact104 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact106 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem fact107 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
private theorem fact108 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact107 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem fact109 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic56 _ _ _ fact106 fact108 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem fact110 : ¬(CompletelyRegularSpace (sp0)) :=
  propLogic91 _ _ _ fact109 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact111 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact112 : ¬(T2Space (sp0)) :=
  propLogic91 _ _ _ fact91 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact113 : ¬(CompactSpace (sp0)) :=
  propLogic37 _ _ _ Shared01.fact103 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact114 : ¬(PerfectlyNormalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) := TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.not_perfectlyNormalSpace
private theorem fact115 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact116 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic37 _ _ _ fact115 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact117 : ¬(Finite (sp0)) :=
  propLogic37 _ _ _ Shared01.fact104 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition118 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h234 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition119 : Nonempty TopologyByExample.ErdosSpace := by
  have h236 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h236
private theorem fact120 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h235 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition118
  have _h237 : Nonempty TopologyByExample.ErdosSpace := condition119
  propLogic101 _ _ _ Shared01.fact41 («conditional_rule.product-rigid-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact121 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  have _h240 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition118
  have _h241 : Nonempty TopologyByExample.ErdosSpace := condition119
  propLogic101 _ _ _ Shared01.fact33 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact122 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  have _h244 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition118
  have _h245 : Nonempty TopologyByExample.ErdosSpace := condition119
  propLogic101 _ _ _ Shared01.fact27 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact123 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  have _h248 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition118
  have _h249 : Nonempty TopologyByExample.ErdosSpace := condition119
  propLogic101 _ _ _ Shared01.fact1 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact124 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  have _h252 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition118
  have _h253 : Nonempty TopologyByExample.ErdosSpace := condition119
  propLogic101 _ _ _ Shared01.fact47 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact125 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact126 : T2Space TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact125 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact127 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  have _h258 : Nonempty TopologyByExample.ErdosSpace := condition119
  propLogic121 _ _ _ _ Shared01.fact11 fact126 Shared01.fact18 («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact128 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ErdosSpace := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
private theorem fact129 : TopologyByExample.BihomogeneousSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ErdosSpace)))
private theorem fact130 : TopologyByExample.HomogeneousSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ErdosSpace)))
private theorem fact131 : TopologyByExample.HomogeneousSpace (sp1) :=
  propLogic24 _ _ _ Shared01.fact15 fact130 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact132 : TopologyByExample.BihomogeneousSpace (sp1) :=
  propLogic24 _ _ _ Shared01.fact4 fact129 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact133 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact134 : TotallySeparatedSpace (sp1) :=
  propLogic24 _ _ _ Shared01.fact51 fact133 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact135 : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) :=
  propLogic18 _ _ _ fact134 fact131 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp1)))
private theorem fact136 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  have _h273 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition118
  have _h274 : Nonempty TopologyByExample.ErdosSpace := condition119
  propLogic122 _ _ _ _ _ Shared01.fact15 Shared01.fact52 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact137 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ErdosSpace :=
  propLogic3 _ _ fact130 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.ErdosSpace)))
private theorem fact138 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic24 _ _ _ Shared01.fact34 fact137 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact139 : TopologyByExample.OpenOrbitsSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.ErdosSpace)))
private theorem fact140 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic24 _ _ _ Shared01.fact40 fact139 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact141 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  have _h285 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition118
  have _h286 : Nonempty TopologyByExample.ErdosSpace := condition119
  propLogic101 _ _ _ Shared01.fact36 («conditional_rule.product-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact142 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
private theorem fact143 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h290 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition118
  have _h291 : Nonempty TopologyByExample.ErdosSpace := condition119
  propLogic112 _ _ _ fact142 («conditional_rule.product-zero-dimensional» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact144 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic31 _ _ _ fact134 fact143 (fun _ _ ↦ «conditional_rule.strongly-locally-homogeneous-totally-separated-implies-zero-dimensional» (X := (sp1)))
private theorem fact145 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h296 : Nonempty TopologyByExample.ErdosSpace := condition119
  propLogic80 _ _ Shared01.fact25 («conditional_rule.product-separable-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact146 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic45 _ _ fact145 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact147 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → WithDiscreteTopology ℝ) :=
  propLogic146 _ _ Shared02.fact176 («conditional_rule.countable-power-admits-compatible-group» (X := (WithDiscreteTopology ℝ)))
private theorem fact148 : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) :=
  propLogic24 _ _ _ fact147 fact128 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact149 : T1Space TopologyByExample.ErdosSpace :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact150 : T1Space (sp1) :=
  propLogic24 _ _ _ Shared01.fact46 fact149 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact151 : T2Space (sp1) :=
  propLogic24 _ _ _ Shared01.fact11 fact126 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact152 : ¬(CompactSpace (sp1)) :=
  have _h310 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition118
  have _h311 : Nonempty TopologyByExample.ErdosSpace := condition119
  propLogic103 _ _ _ Shared01.fact8 («conditional_rule.product-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact153 : ¬(PreconnectedSpace (sp1)) :=
  have _h314 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition118
  have _h315 : Nonempty TopologyByExample.ErdosSpace := condition119
  propLogic103 _ _ _ Shared01.fact21 («conditional_rule.product-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact154 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic24 _ _ _ Shared01.fact39 fact125 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact155 : ¬(DiscreteTopology (sp1)) :=
  have _h320 : Nonempty TopologyByExample.ErdosSpace := condition119
  propLogic80 _ _ Shared01.fact28 («conditional_rule.product-discrete-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact156 : ¬(Finite (sp1)) :=
  have _h323 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition118
  have _h324 : Nonempty TopologyByExample.ErdosSpace := condition119
  propLogic103 _ _ _ Shared01.fact32 («conditional_rule.product-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact157 : T0Space TopologyByExample.ErdosSpace :=
  propLogic3 _ _ fact149 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact158 : T0Space (sp1) :=
  propLogic24 _ _ _ Shared01.fact44 fact157 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact159 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic95 _ _ _ Shared03.fact50 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact160 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic95 _ _ _ Shared03.fact43 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact161 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic95 _ _ _ Shared03.fact42 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact162 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic95 _ _ _ Shared03.fact32 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact163 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic95 _ _ _ Shared03.fact52 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition164 : Nontrivial (CofiniteTopology ℕ) := by
  have h342 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h342
  have h341 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h342
    exact (inferInstance))
  exact h341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition165 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h344 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h344
private theorem fact166 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h343 : Nontrivial (CofiniteTopology ℕ) := condition164
  have _h345 : Nonempty TopologyByExample.FortTwoToC.Space := condition165
  propLogic36 _ _ _ _ _ Shared03.fact41 Shared02.fact227 Shared03.fact34 Shared02.fact209 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact167 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h348 : Nontrivial (CofiniteTopology ℕ) := condition164
  have _h349 : Nonempty TopologyByExample.FortTwoToC.Space := condition165
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact41 Shared02.fact227 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact168 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition169 : Nonempty (CofiniteTopology ℕ) := by
  have h356 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h356
  have h355 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h356
    exact (inferInstance))
  exact h355
private theorem fact170 : ¬(PreconnectedSpace (sp2)) :=
  have _h357 : Nonempty (CofiniteTopology ℕ) := condition169
  have _h358 : Nonempty TopologyByExample.FortTwoToC.Space := condition165
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact171 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact53 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact172 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact170 fact171 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact173 : ¬(DiscreteTopology (sp2)) :=
  propLogic91 _ _ _ Shared03.fact31 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact174 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic93 _ _ _ fact170 fact173 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact175 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic2 _ _ _ Shared03.fact46 Shared02.fact212 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact176 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact219 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact177 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h372 : Nontrivial (CofiniteTopology ℕ) := condition164
  have _h373 : Nonempty TopologyByExample.FortTwoToC.Space := condition165
  propLogic94 _ _ _ _ Shared03.fact41 Shared02.fact227 Shared02.fact217 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact178 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact224 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact179 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact223 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact180 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic45 _ _ fact179 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact181 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact40 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact182 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic4 _ _ fact181 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact183 : T1Space (sp2) :=
  propLogic39 _ _ _ Shared03.fact28 Shared02.fact202 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact184 : ¬(T2Space (sp2)) :=
  propLogic91 _ _ _ Shared03.fact48 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact185 : CompactSpace (sp2) :=
  propLogic39 _ _ _ Shared03.fact33 Shared02.fact208 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact186 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact49 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact187 : ¬(Finite (sp2)) :=
  propLogic91 _ _ _ Shared03.fact44 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact188 : T0Space (sp2) :=
  propLogic39 _ _ _ Shared03.fact29 Shared02.fact225 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact189 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ _ Shared02.fact198 Shared02.fact214 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact190 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact189 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact191 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact190 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact192 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact189 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact193 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FortTwoToC.Space :=
  propLogic45 _ _ Shared02.fact223 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.FortTwoToC.Space)) (h1 := h1))
private theorem fact194 : ¬(Subsingleton TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ Shared02.fact214 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact195 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FortTwoToC.Space) :=
  propLogic31 _ _ _ Shared02.fact217 fact194 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact196 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact197 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact198 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic71 _ _ _ _ fact197 Shared02.fact201 Shared02.fact198 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact199 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ Shared02.fact204 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact200 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic29 _ _ _ fact198 fact199 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact201 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic101 _ _ _ Shared01.fact88 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact202 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic101 _ _ _ Shared01.fact75 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact203 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic101 _ _ _ Shared01.fact73 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact204 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic101 _ _ _ Shared01.fact61 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact205 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic101 _ _ _ Shared01.fact74 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact206 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic101 _ _ _ Shared01.fact64 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition207 : Nonempty (ℕ → ℕ) := by
  have h432 : Nonempty (ℕ → ℕ) := inferInstance
  exact h432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition208 : Nontrivial TopologyByExample.DyadicSolenoid.Space := by
  have h434 : Nontrivial TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h434
private theorem fact209 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h433 : Nonempty (ℕ → ℕ) := condition207
  have _h435 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition208
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact98 Shared00.fact112 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact210 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition211 : Nonempty TopologyByExample.DyadicSolenoid.Space := by
  have h442 : Nonempty TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h442
private theorem fact212 : ¬(PreconnectedSpace (sp5)) :=
  have _h441 : Nonempty (ℕ → ℕ) := condition207
  have _h443 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition211
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact213 : ¬(TotallyDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ Shared00.fact132 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact214 : ¬(TotallySeparatedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic9 _ _ fact213 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact215 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic112 _ _ _ fact214 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact216 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic92 _ _ _ fact212 fact215 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact217 : ¬(DiscreteTopology (sp5)) :=
  propLogic103 _ _ _ Shared01.fact60 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact218 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic93 _ _ _ fact212 fact217 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact219 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic24 _ _ _ Shared01.fact80 Shared00.fact121 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact220 : TopologyByExample.OpenOrbitsSpace (sp5) :=
  propLogic104 _ _ _ Shared01.fact87 Shared00.fact124 («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact221 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  propLogic105 _ _ _ Shared01.fact82 Shared00.fact123 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact222 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic112 _ _ _ fact2 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact223 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h465 : Nonempty (ℕ → ℕ) := condition207
  have _h466 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition208
  propLogic179 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact91 fact3 Shared01.fact98 Shared00.fact112 fact5 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact224 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic4 _ _ fact210 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact225 : T1Space (sp5) :=
  propLogic104 _ _ _ Shared01.fact94 Shared00.fact130 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact226 : T2Space (sp5) :=
  propLogic104 _ _ _ Shared01.fact95 Shared00.fact129 («conditional_rule.sum-t2» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact227 : ¬(CompactSpace (sp5)) :=
  propLogic103 _ _ _ Shared01.fact63 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact228 : TopologicalSpace.MetrizableSpace (sp5) :=
  propLogic104 _ _ _ Shared01.fact86 Shared00.fact109 («conditional_rule.sum-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact229 : ¬(Finite (sp5)) :=
  propLogic103 _ _ _ Shared01.fact72 («conditional_rule.sum-finite» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact230 : T0Space (sp5) :=
  propLogic104 _ _ _ Shared01.fact57 Shared00.fact131 («conditional_rule.sum-t0» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition231 : Nonempty TopologyByExample.Appert := by
  have h483 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition232 : Nonempty (WithDiscreteTopology ℝ) := by
  have h486 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h486
  have h487 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h486
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h487
  have h485 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h486
    let h_infinite := h487
    exact (inferInstance))
  exact h485
private theorem fact233 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h484 : Nonempty TopologyByExample.Appert := condition231
  have _h488 : Nonempty (WithDiscreteTopology ℝ) := condition232
  propLogic95 _ _ _ Shared02.fact31 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact234 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  have _h491 : Nonempty TopologyByExample.Appert := condition231
  have _h492 : Nonempty (WithDiscreteTopology ℝ) := condition232
  propLogic95 _ _ _ Shared02.fact24 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact235 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  have _h495 : Nonempty TopologyByExample.Appert := condition231
  have _h496 : Nonempty (WithDiscreteTopology ℝ) := condition232
  propLogic95 _ _ _ Shared02.fact23 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact236 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  have _h499 : Nonempty TopologyByExample.Appert := condition231
  have _h500 : Nonempty (WithDiscreteTopology ℝ) := condition232
  propLogic95 _ _ _ Shared02.fact9 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact237 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  have _h503 : Nonempty TopologyByExample.Appert := condition231
  have _h504 : Nonempty (WithDiscreteTopology ℝ) := condition232
  propLogic95 _ _ _ Shared02.fact34 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact238 : TopologyByExample.ScatteredSpace (sp3) :=
  propLogic2 _ _ _ Shared02.fact1 Shared02.fact189 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact239 : TopologyByExample.PSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ Shared02.fact178 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (WithDiscreteTopology ℝ)))
private theorem fact240 : TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ _ fact239 Shared02.fact194 (fun _ _ ↦ «conditional_rule.p-space-t1-implies-anticompact» (X := (WithDiscreteTopology ℝ)))
private theorem fact241 : TopologyByExample.AnticompactSpace (sp3) :=
  propLogic2 _ _ _ Shared02.fact10 fact240 (fun _ _ ↦ «conditional_rule.product-anticompact.forward» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact242 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic18 _ _ _ fact238 fact241 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (sp3)))
private theorem fact243 : ¬(DiscreteTopology (sp3)) :=
  have _h518 : Nonempty (WithDiscreteTopology ℝ) := condition232
  propLogic80 _ _ Shared02.fact6 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact244 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic7 _ _ _ fact238 fact243 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp3)))
private theorem fact245 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact244 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact246 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic9 _ _ fact245 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact247 : ¬(TopologyByExample.UniquelyHomogeneousSpace (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ Shared02.fact178 Shared02.fact179 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact248 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  have _h528 : Nonempty TopologyByExample.Appert := condition231
  have _h529 : Nonempty (WithDiscreteTopology ℝ) := condition232
  propLogic115 _ _ _ _ _ Shared02.fact185 fact247 («conditional_rule.product-not-uniquely-homogeneous» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact249 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic2 _ _ _ Shared02.fact22 Shared02.fact186 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact250 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic8 _ _ _ fact238 fact243 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp3)))
private theorem fact251 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) :=
  have _h536 : Nonempty TopologyByExample.Appert := condition231
  have _h537 : Nonempty (WithDiscreteTopology ℝ) := condition232
  propLogic34 _ _ _ Shared02.fact187 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact252 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic9 _ _ fact250 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact253 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h543 : Nonempty TopologyByExample.Appert := condition231
  propLogic80 _ _ Shared02.fact191 («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact254 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic45 _ _ fact253 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact255 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact256 : T1Space (sp3) :=
  propLogic2 _ _ _ Shared02.fact4 Shared02.fact194 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact257 : T2Space (sp3) :=
  propLogic2 _ _ _ Shared02.fact3 Shared02.fact193 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact258 : ¬(CompactSpace (sp3)) :=
  have _h553 : Nonempty TopologyByExample.Appert := condition231
  have _h554 : Nonempty (WithDiscreteTopology ℝ) := condition232
  propLogic91 _ _ _ Shared02.fact12 («conditional_rule.product-compact» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact259 : ¬(PreconnectedSpace (sp3)) :=
  have _h557 : Nonempty TopologyByExample.Appert := condition231
  have _h558 : Nonempty (WithDiscreteTopology ℝ) := condition232
  propLogic91 _ _ _ Shared02.fact21 («conditional_rule.product-connected» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact260 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h561 : Nonempty TopologyByExample.Appert := condition231
  have _h562 : Nonempty (WithDiscreteTopology ℝ) := condition232
  propLogic91 _ _ _ Shared02.fact28 («conditional_rule.product-metrizable» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact261 : ¬(Finite (sp3)) :=
  have _h565 : Nonempty TopologyByExample.Appert := condition231
  have _h566 : Nonempty (WithDiscreteTopology ℝ) := condition232
  propLogic91 _ _ _ Shared02.fact8 («conditional_rule.product-finite» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact262 : T0Space (sp3) :=
  propLogic2 _ _ _ Shared02.fact33 Shared02.fact192 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact263 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic101 _ _ _ Shared03.fact112 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact264 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic101 _ _ _ Shared03.fact104 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact265 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic101 _ _ _ Shared03.fact102 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact266 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic101 _ _ _ Shared03.fact92 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact267 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic101 _ _ _ Shared03.fact119 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact268 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DyadicSolenoid.Space) :=
  propLogic8 _ _ _ Shared00.fact115 Shared00.fact118 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition269 : Nonempty ℕ := by
  have h584 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h584
  have h583 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h584
    exact (inferInstance))
  exact h583
private theorem fact270 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  have _h585 : Nonempty ℕ := condition269
  have _h586 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition211
  propLogic132 _ _ _ _ _ Shared03.fact90 Shared03.fact96 fact0 fact268 («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact271 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h589 : Nonempty ℕ := condition269
  have _h590 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition208
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact122 Shared00.fact112 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact272 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact271 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact273 : ¬(PreconnectedSpace (sp6)) :=
  have _h596 : Nonempty ℕ := condition269
  have _h597 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition211
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact274 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic112 _ _ _ fact214 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact275 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic92 _ _ _ fact273 fact274 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact276 : ¬(DiscreteTopology (sp6)) :=
  propLogic112 _ _ _ Shared00.fact118 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact277 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic93 _ _ _ fact273 fact276 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact278 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic24 _ _ _ Shared03.fact106 Shared00.fact121 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact279 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic104 _ _ _ Shared03.fact111 Shared00.fact124 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact280 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) :=
  propLogic105 _ _ _ Shared03.fact107 Shared00.fact123 («conditional_rule.sum-hfpp-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact281 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic112 _ _ _ fact2 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact282 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h615 : Nonempty ℕ := condition269
  have _h616 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition208
  propLogic179 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact115 fact3 Shared03.fact122 Shared00.fact112 fact5 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact283 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic4 _ _ fact272 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact284 : T1Space (sp6) :=
  propLogic104 _ _ _ Shared03.fact118 Shared00.fact130 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact285 : T2Space (sp6) :=
  propLogic104 _ _ _ Shared03.fact117 Shared00.fact129 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact286 : ¬(CompactSpace (sp6)) :=
  propLogic103 _ _ _ Shared03.fact95 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact287 : TopologicalSpace.MetrizableSpace (sp6) :=
  propLogic104 _ _ _ Shared03.fact109 Shared00.fact109 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact288 : ¬(Finite (sp6)) :=
  propLogic103 _ _ _ Shared03.fact91 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact289 : T0Space (sp6) :=
  propLogic104 _ _ _ Shared03.fact116 Shared00.fact131 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact290 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic101 _ _ _ Shared02.fact146 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact291 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic101 _ _ _ Shared02.fact130 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact292 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic101 _ _ _ Shared02.fact127 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact293 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic101 _ _ _ Shared02.fact111 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact294 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic101 _ _ _ Shared02.fact129 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact295 : CompactSpace (sp4) :=
  propLogic104 _ _ _ Shared02.fact114 Shared00.fact108 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact296 : T2Space (sp4) :=
  propLogic104 _ _ _ Shared02.fact117 Shared00.fact129 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact297 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  propLogic12 _ _ _ fact295 fact296 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition298 : Nonempty (ℕ → Bool) := by
  have h649 : Nonempty (ℕ → Bool) := inferInstance
  exact h649
private theorem fact299 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h650 : Nonempty (ℕ → Bool) := condition298
  have _h651 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition208
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact153 Shared00.fact112 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact300 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact299 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact301 : ¬(PreconnectedSpace (sp4)) :=
  have _h657 : Nonempty (ℕ → Bool) := condition298
  have _h658 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition211
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact302 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic112 _ _ _ fact214 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact303 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic92 _ _ _ fact301 fact302 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact304 : ¬(DiscreteTopology (sp4)) :=
  propLogic103 _ _ _ Shared02.fact110 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact305 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic93 _ _ _ fact301 fact304 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact306 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic24 _ _ _ Shared02.fact131 Shared00.fact121 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact307 : TopologyByExample.OpenOrbitsSpace (sp4) :=
  propLogic104 _ _ _ Shared02.fact140 Shared00.fact124 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact308 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  propLogic105 _ _ _ Shared02.fact133 Shared00.fact123 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact309 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic112 _ _ _ fact2 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact310 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h676 : Nonempty (ℕ → Bool) := condition298
  have _h677 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition208
  propLogic179 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact148 fact3 Shared02.fact153 Shared00.fact112 fact5 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact311 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic4 _ _ fact300 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact312 : T1Space (sp4) :=
  propLogic104 _ _ _ Shared02.fact150 Shared00.fact130 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact313 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic104 _ _ _ Shared02.fact139 Shared00.fact109 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact314 : ¬(Finite (sp4)) :=
  propLogic103 _ _ _ Shared02.fact128 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact315 : T0Space (sp4) :=
  propLogic104 _ _ _ Shared02.fact108 Shared00.fact131 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
-- 00000111001100011111100: dyadic-solenoid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space) ∧ (T1Space TopologyByExample.DyadicSolenoid.Space) ∧ (T2Space TopologyByExample.DyadicSolenoid.Space) ∧ (CompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(Finite TopologyByExample.DyadicSolenoid.Space)) := ⟨Shared00.fact127, Shared00.fact120, Shared00.fact116, Shared00.fact106, Shared00.fact105, fact0, Shared00.fact115, Shared00.fact104, fact1, Shared00.fact133, Shared00.fact121, Shared00.fact124, Shared00.fact123, fact2, fact5, Shared00.fact103, Shared00.fact130, Shared00.fact129, Shared00.fact108, Shared00.fact112, Shared00.fact109, Shared00.fact118, Shared00.fact119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow (TopologyByExample.DyadicSolenoid.Space) = (fun i ↦ (2067680 : Nat).testBit i.val) :=
  Core.mk_realises 2067680 (dec_false Shared00.fact127) (dec_false Shared00.fact120) (dec_false Shared00.fact116) (dec_false Shared00.fact106) (dec_false Shared00.fact105) (dec_true fact0) (dec_true Shared00.fact115) (dec_true Shared00.fact104) (dec_false fact1) (dec_false Shared00.fact133) (dec_true Shared00.fact121) (dec_true Shared00.fact124) (dec_false Shared00.fact123) (dec_false fact2) (dec_false fact5) (dec_true Shared00.fact103) (dec_true Shared00.fact130) (dec_true Shared00.fact129) (dec_true Shared00.fact108) (dec_true Shared00.fact112) (dec_true Shared00.fact109) (dec_false Shared00.fact118) (dec_false Shared00.fact119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2067680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DyadicSolenoid.Space), inferInstance, Shared00.fact131, realises21⟩
-- 01111111111101111110111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(TopologyByExample.RigidSpace Bool)) ∧ (TopologyByExample.FiniteHomeomorphismGroup Bool) ∧ (TopologyByExample.CountableHomeomorphismGroup Bool) ∧ (TopologyByExample.AbelianHomeomorphismGroup Bool) ∧ (TopologyByExample.TorsionHomeomorphismGroup Bool) ∧ (TopologyByExample.CompactOpenHomeoGroup Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Bool) ∧ (TopologyByExample.UniquelyHomogeneousSpace Bool) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Bool)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (T1Space Bool) ∧ (T2Space Bool) ∧ (CompactSpace Bool) ∧ (¬(PreconnectedSpace Bool)) ∧ (TopologicalSpace.MetrizableSpace Bool) ∧ (DiscreteTopology Bool) ∧ (Finite Bool) := ⟨Shared03.fact147, Shared03.fact137, Shared03.fact138, Shared03.fact125, Shared03.fact155, Shared03.fact132, Shared03.fact142, Shared03.fact129, Shared03.fact151, fact6, Shared03.fact140, Shared03.fact146, Shared03.fact141, Shared03.fact145, Shared03.fact136, Shared03.fact126, Shared03.fact154, Shared03.fact153, Shared03.fact130, Shared03.fact135, Shared03.fact144, Shared03.fact131, Shared03.fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (Bool) = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  Core.mk_realises 7860222 (dec_false Shared03.fact147) (dec_true Shared03.fact137) (dec_true Shared03.fact138) (dec_true Shared03.fact125) (dec_true Shared03.fact155) (dec_true Shared03.fact132) (dec_true Shared03.fact142) (dec_true Shared03.fact129) (dec_true Shared03.fact151) (dec_true fact6) (dec_true Shared03.fact140) (dec_true Shared03.fact146) (dec_false Shared03.fact141) (dec_true Shared03.fact145) (dec_true Shared03.fact136) (dec_true Shared03.fact126) (dec_true Shared03.fact154) (dec_true Shared03.fact153) (dec_true Shared03.fact130) (dec_false Shared03.fact135) (dec_true Shared03.fact144) (dec_true Shared03.fact131) (dec_true Shared03.fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared03.fact152, realises47⟩
-- 11111111111101101111111: empty-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (TopologyByExample.RigidSpace Empty) ∧ (TopologyByExample.FiniteHomeomorphismGroup Empty) ∧ (TopologyByExample.CountableHomeomorphismGroup Empty) ∧ (TopologyByExample.AbelianHomeomorphismGroup Empty) ∧ (TopologyByExample.TorsionHomeomorphismGroup Empty) ∧ (TopologyByExample.CompactOpenHomeoGroup Empty) ∧ (TopologyByExample.HomogeneousSpace Empty) ∧ (TopologyByExample.BihomogeneousSpace Empty) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Empty) ∧ (TopologyByExample.UniquelyHomogeneousSpace Empty) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Empty) ∧ (TopologyByExample.OpenOrbitsSpace Empty) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Empty)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Empty) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Empty) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty)) ∧ (T1Space Empty) ∧ (T2Space Empty) ∧ (CompactSpace Empty) ∧ (PreconnectedSpace Empty) ∧ (TopologicalSpace.MetrizableSpace Empty) ∧ (DiscreteTopology Empty) ∧ (Finite Empty) := ⟨fact7, fact8, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact21, fact22, fact24, fact20, fact27, fact26, fact29, fact31, fact33, fact23, fact28⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow (Empty) = (fun i ↦ (8351743 : Nat).testBit i.val) :=
  Core.mk_realises 8351743 (dec_true fact7) (dec_true fact8) (dec_true fact10) (dec_true fact11) (dec_true fact12) (dec_true fact13) (dec_true fact14) (dec_true fact15) (dec_true fact16) (dec_true fact17) (dec_true fact18) (dec_true fact19) (dec_false fact21) (dec_true fact22) (dec_true fact24) (dec_false fact20) (dec_true fact27) (dec_true fact26) (dec_true fact29) (dec_true fact31) (dec_true fact33) (dec_true fact23) (dec_true fact28)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8351743 : Nat).testBit i.val) :=
  ⟨(Empty), inferInstance, fact34, realises55⟩
-- 01111100001000000010001: sum(four-point-crown, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Bool))) := ⟨fact35, fact38, fact39, fact40, fact41, fact42, fact43, fact46, fact50, fact52, fact53, fact54, fact55, fact56, fact57, fact59, fact45, fact60, fact61, fact48, fact62, fact51, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Bool)) = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  Core.mk_realises 4457534 (dec_false fact35) (dec_true fact38) (dec_true fact39) (dec_true fact40) (dec_true fact41) (dec_true fact42) (dec_false fact43) (dec_false fact46) (dec_false fact50) (dec_false fact52) (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact59) (dec_false fact45) (dec_false fact60) (dec_true fact61) (dec_false fact48) (dec_false fact62) (dec_false fact51) (dec_true fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Bool)), inferInstance, fact44, realises67⟩
-- 00000000000010100000000: sum(excluded-point-uncountable, countable-cofinality-ordinals-omega1-omega)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) := ⟨fact64, fact65, fact66, fact67, fact68, fact69, fact75, fact84, fact94, fact96, fact97, fact98, fact100, fact101, fact105, fact111, fact83, fact112, fact113, fact86, fact116, fact95, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) = (fun i ↦ (20480 : Nat).testBit i.val) :=
  Core.mk_realises 20480 (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact75) (dec_false fact84) (dec_false fact94) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_true fact100) (dec_false fact101) (dec_true fact105) (dec_false fact111) (dec_false fact83) (dec_false fact112) (dec_false fact113) (dec_false fact86) (dec_false fact116) (dec_false fact95) (dec_false fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (20480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)), inferInstance, fact78, realises89⟩
-- 00000011101100111100100: product(baire-metric-c, erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) := ⟨fact120, fact121, fact122, fact123, fact124, fact127, fact131, fact132, fact135, fact136, fact138, fact140, fact141, fact144, fact146, fact148, fact150, fact151, fact152, fact153, fact154, fact155, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)) = (fun i ↦ (1297856 : Nat).testBit i.val) :=
  Core.mk_realises 1297856 (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact127) (dec_true fact131) (dec_true fact132) (dec_true fact135) (dec_false fact136) (dec_true fact138) (dec_true fact140) (dec_false fact141) (dec_false fact144) (dec_true fact146) (dec_true fact148) (dec_true fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_false fact155) (dec_false fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1297856 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)), inferInstance, fact158, realises121⟩
-- 00000100001010101010000: sum(cofinite-naturals, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact159, fact160, fact161, fact162, fact163, fact166, fact167, fact168, fact172, fact174, fact175, fact176, fact177, fact178, fact180, fact182, fact183, fact184, fact185, fact170, fact186, fact173, fact187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (349216 : Nat).testBit i.val) :=
  Core.mk_realises 349216 (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact172) (dec_false fact174) (dec_true fact175) (dec_false fact176) (dec_true fact177) (dec_false fact178) (dec_true fact180) (dec_false fact182) (dec_true fact183) (dec_false fact184) (dec_true fact185) (dec_false fact170) (dec_false fact186) (dec_false fact173) (dec_false fact187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (349216 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, fact188, realises151⟩
-- 00000100001010101110000: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(TopologyByExample.RigidSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FortTwoToC.Space)) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(DiscreteTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) := ⟨Shared02.fact222, Shared02.fact216, Shared02.fact213, Shared02.fact206, Shared02.fact226, Shared02.fact209, fact189, fact190, fact191, fact192, Shared02.fact212, Shared02.fact219, Shared02.fact217, Shared02.fact224, fact193, fact195, Shared02.fact202, Shared02.fact201, Shared02.fact208, fact200, Shared02.fact218, Shared02.fact214, Shared02.fact205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (480288 : Nat).testBit i.val) :=
  Core.mk_realises 480288 (dec_false Shared02.fact222) (dec_false Shared02.fact216) (dec_false Shared02.fact213) (dec_false Shared02.fact206) (dec_false Shared02.fact226) (dec_true Shared02.fact209) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_true Shared02.fact212) (dec_false Shared02.fact219) (dec_true Shared02.fact217) (dec_false Shared02.fact224) (dec_true fact193) (dec_false fact195) (dec_true Shared02.fact202) (dec_true Shared02.fact201) (dec_true Shared02.fact208) (dec_false fact200) (dec_false Shared02.fact218) (dec_false Shared02.fact214) (dec_false Shared02.fact205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (480288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, Shared02.fact225, realises154⟩
-- 00000000001100001100100: sum(baire-space, dyadic-solenoid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (T1Space ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (T2Space ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(Finite ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) := ⟨fact201, fact202, fact203, fact204, fact205, fact206, fact209, fact210, fact216, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact212, fact228, fact217, fact229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)) = (fun i ↦ (1248256 : Nat).testBit i.val) :=
  Core.mk_realises 1248256 (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact209) (dec_false fact210) (dec_false fact216) (dec_false fact218) (dec_true fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_true fact226) (dec_false fact227) (dec_false fact212) (dec_true fact228) (dec_false fact217) (dec_false fact229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1248256 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)), inferInstance, fact230, realises183⟩
-- 00000100001000101100000: product(appert-space, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (T1Space ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ))) ∧ (T2Space ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) := ⟨fact233, fact234, fact235, fact236, fact237, fact242, fact244, fact245, fact246, fact248, fact249, fact250, fact251, fact252, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact243, fact261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)) = (fun i ↦ (214048 : Nat).testBit i.val) :=
  Core.mk_realises 214048 (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_true fact242) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_true fact254) (dec_false fact255) (dec_true fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact243) (dec_false fact261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (214048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)), inferInstance, fact262, realises188⟩
-- 00000100001100001100100: sum(discrete-naturals, dyadic-solenoid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (T2Space ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) := ⟨fact263, fact264, fact265, fact266, fact267, fact270, fact271, fact272, fact275, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact273, fact287, fact276, fact288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)) = (fun i ↦ (1248288 : Nat).testBit i.val) :=
  Core.mk_realises 1248288 (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_false fact275) (dec_false fact277) (dec_true fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_false fact273) (dec_true fact287) (dec_false fact276) (dec_false fact288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1248288 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)), inferInstance, fact289, realises189⟩
-- 00000100001100001110100: sum(cantor-set, dyadic-solenoid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (T1Space ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (T2Space ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) := ⟨fact290, fact291, fact292, fact293, fact294, fact297, fact299, fact300, fact303, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact296, fact295, fact301, fact313, fact304, fact314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)) = (fun i ↦ (1510432 : Nat).testBit i.val) :=
  Core.mk_realises 1510432 (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact297) (dec_false fact299) (dec_false fact300) (dec_false fact303) (dec_false fact305) (dec_true fact306) (dec_true fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact312) (dec_true fact296) (dec_true fact295) (dec_false fact301) (dec_true fact313) (dec_false fact304) (dec_false fact314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1510432 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)), inferInstance, fact315, realises190⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
