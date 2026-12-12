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
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
import TopologyByExample.Theorems.CompactHausdorffExamples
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)
private theorem fact0 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic2 _ _ Shared02.fact34 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
private theorem fact1 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
private theorem fact2 : ¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle))) :=
  propLogic53 _ _ _ fact1 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Circle)))
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic53 _ _ _ fact0 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact4 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
private theorem fact5 : ¬(DiscreteTopology Circle) :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
private theorem fact6 : ¬(Countable Circle) :=
  propLogic81 _ _ _ fact5 Shared02.fact24 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
private theorem fact7 : ¬(TopologyByExample.CountableHomeomorphismGroup Circle) :=
  propLogic77 _ _ _ Shared00.fact85 fact6 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (Circle)))
private theorem fact8 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic53 _ _ _ fact7 («conditional_rule.sum-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact9 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic1 _ _ Shared02.fact10 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
private theorem fact10 : ¬(TopologyByExample.AbelianHomeomorphismGroup Circle) :=
  propLogic27 _ _ _ fact9 Shared02.fact34 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (Circle)))
private theorem fact11 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic53 _ _ _ fact10 («conditional_rule.sum-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact12 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic53 _ _ _ Shared02.fact34 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup Circle :=
  propLogic16 _ _ _ Shared02.fact0 Shared02.fact30 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle)))
private theorem fact14 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
private theorem fact15 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic8 _ _ _ fact14 fact5 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition16 : Nonempty Bool := by
  have h33 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h33
  have h32 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h33
    exact (inferInstance))
  exact h32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition17 : Nonempty Circle := by
  have h35 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h35
private theorem fact18 : TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle)) :=
  have _h34 : Nonempty Bool := condition16
  have _h36 : Nonempty Circle := condition17
  propLogic82 _ _ _ _ _ Shared03.fact5 Shared03.fact6 fact13 fact15 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition19 : Nontrivial Circle := by
  have h40 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h40
private theorem fact20 : ¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle))) :=
  have _h39 : Nonempty Bool := condition16
  have _h41 : Nontrivial Circle := condition19
  propLogic83 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact28 Shared02.fact5 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (Circle)))
private theorem fact21 : ¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact22 : ¬(PreconnectedSpace ((Bool) ⊕ (Circle))) :=
  have _h47 : Nonempty Bool := condition16
  have _h48 : Nonempty Circle := condition17
  propLogic57 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact23 : ¬(TotallySeparatedSpace ((Bool) ⊕ (Circle))) :=
  propLogic84 _ _ _ Shared00.fact99 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact24 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic59 _ _ _ fact22 fact23 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact25 : ¬(DiscreteTopology ((Bool) ⊕ (Circle))) :=
  propLogic84 _ _ _ fact5 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact26 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic50 _ _ _ fact22 fact25 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact27 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic23 _ _ _ Shared03.fact14 Shared00.fact85 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact28 : TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared03.fact19 Shared00.fact91 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact29 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle))) :=
  propLogic85 _ _ _ Shared03.fact15 Shared02.fact14 («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact30 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic23 _ _ _ Shared03.fact18 Shared00.fact90 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact31 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic23 _ _ _ Shared03.fact10 Shared02.fact24 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact32 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle))) :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact33 : T1Space ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared03.fact26 Shared02.fact31 («conditional_rule.sum-t1» (X := (Bool)) (Y := (Circle)))
private theorem fact34 : T2Space ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared03.fact25 Shared02.fact30 («conditional_rule.sum-t2» (X := (Bool)) (Y := (Circle)))
private theorem fact35 : CompactSpace ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared03.fact4 Shared02.fact0 («conditional_rule.sum-compact» (X := (Bool)) (Y := (Circle)))
private theorem fact36 : TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared03.fact17 Shared02.fact18 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Circle)))
private theorem fact37 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
private theorem fact38 : ¬(Finite ((Bool) ⊕ (Circle))) :=
  propLogic84 _ _ _ fact37 («conditional_rule.sum-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact39 : T0Space ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared03.fact24 Shared02.fact25 («conditional_rule.sum-t0» (X := (Bool)) (Y := (Circle)))
private theorem fact40 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle))) :=
  propLogic66 _ _ _ fact1 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Circle)))
private theorem fact41 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic66 _ _ _ fact0 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact42 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic66 _ _ _ fact7 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact43 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic66 _ _ _ fact10 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact44 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic66 _ _ _ Shared02.fact34 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition45 : Nonempty Unit := by
  have h92 : Nonempty Unit := inferInstance
  exact h92
private theorem fact46 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle)) :=
  have _h93 : Nonempty Unit := condition45
  have _h94 : Nonempty Circle := condition17
  propLogic86 _ _ _ _ _ Shared03.fact37 Shared03.fact35 fact13 fact15 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Circle)))
private theorem fact47 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle))) :=
  have _h97 : Nonempty Unit := condition45
  have _h98 : Nontrivial Circle := condition19
  propLogic68 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact55 Shared02.fact5 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Circle)))
private theorem fact48 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact49 : ¬(PreconnectedSpace ((Unit) ⊕ (Circle))) :=
  have _h104 : Nonempty Unit := condition45
  have _h105 : Nonempty Circle := condition17
  propLogic57 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Circle)))
private theorem fact50 : ¬(TotallySeparatedSpace ((Unit) ⊕ (Circle))) :=
  propLogic69 _ _ _ Shared00.fact99 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Circle)))
private theorem fact51 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic59 _ _ _ fact49 fact50 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact52 : ¬(DiscreteTopology ((Unit) ⊕ (Circle))) :=
  propLogic69 _ _ _ fact5 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Circle)))
private theorem fact53 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic50 _ _ _ fact49 fact52 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact54 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic45 _ _ _ Shared03.fact43 Shared00.fact85 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact55 : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic67 _ _ _ Shared03.fact46 Shared00.fact91 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact56 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle)) :=
  have _h119 : Nonempty Unit := condition45
  have _h120 : Nonempty Circle := condition17
  propLogic87 _ _ _ _ Shared03.fact37 Shared03.fact44 fact15 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Circle)))
private theorem fact57 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic45 _ _ _ Shared03.fact50 Shared00.fact90 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact58 : TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic45 _ _ _ Shared03.fact38 Shared02.fact24 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact59 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle))) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact60 : T1Space ((Unit) ⊕ (Circle)) :=
  propLogic67 _ _ _ Shared03.fact53 Shared02.fact31 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Circle)))
private theorem fact61 : T2Space ((Unit) ⊕ (Circle)) :=
  propLogic67 _ _ _ Shared03.fact52 Shared02.fact30 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Circle)))
private theorem fact62 : CompactSpace ((Unit) ⊕ (Circle)) :=
  propLogic67 _ _ _ Shared03.fact34 Shared02.fact0 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Circle)))
private theorem fact63 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle)) :=
  propLogic67 _ _ _ Shared03.fact45 Shared02.fact18 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Circle)))
private theorem fact64 : ¬(Finite ((Unit) ⊕ (Circle))) :=
  propLogic69 _ _ _ fact37 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Circle)))
private theorem fact65 : T0Space ((Unit) ⊕ (Circle)) :=
  propLogic67 _ _ _ Shared03.fact51 Shared02.fact25 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Circle)))
private theorem fact66 : ¬(TopologyByExample.RigidSpace ((Bool) × (Circle))) :=
  have _h141 : Nonempty Bool := condition16
  have _h142 : Nonempty Circle := condition17
  propLogic53 _ _ _ fact1 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact67 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h145 : Nonempty Bool := condition16
  have _h146 : Nonempty Circle := condition17
  propLogic53 _ _ _ fact0 («conditional_rule.product-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact68 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h149 : Nonempty Bool := condition16
  have _h150 : Nonempty Circle := condition17
  propLogic53 _ _ _ fact7 («conditional_rule.product-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact69 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h153 : Nonempty Bool := condition16
  have _h154 : Nonempty Circle := condition17
  propLogic53 _ _ _ fact10 («conditional_rule.product-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact70 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h157 : Nonempty Bool := condition16
  have _h158 : Nonempty Circle := condition17
  propLogic53 _ _ _ Shared02.fact34 («conditional_rule.product-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact71 : CompactSpace ((Bool) × (Circle)) :=
  propLogic23 _ _ _ Shared03.fact4 Shared02.fact0 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact72 : T2Space ((Bool) × (Circle)) :=
  propLogic23 _ _ _ Shared03.fact25 Shared02.fact30 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact73 : TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle)) :=
  propLogic16 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((Bool) × (Circle))))
private theorem fact74 : TopologyByExample.HomogeneousSpace ((Bool) × (Circle)) :=
  propLogic23 _ _ _ Shared03.fact16 fact14 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact75 : TopologyByExample.BihomogeneousSpace ((Bool) × (Circle)) :=
  propLogic23 _ _ _ Shared03.fact2 fact9 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact76 : ¬(PreconnectedSpace ((Bool) × (Circle))) :=
  have _h172 : Nonempty Bool := condition16
  have _h173 : Nonempty Circle := condition17
  propLogic62 _ _ _ Shared03.fact9 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact77 : ¬(TotallySeparatedSpace ((Bool) × (Circle))) :=
  have _h176 : Nonempty Bool := condition16
  have _h177 : Nonempty Circle := condition17
  propLogic84 _ _ _ Shared00.fact99 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact78 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle))) :=
  propLogic59 _ _ _ fact76 fact77 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) × (Circle))) (h2 := h2))
private theorem fact79 : ¬(TopologyByExample.UniquelyHomogeneousSpace Circle) :=
  propLogic80 _ _ _ _ Shared02.fact0 Shared02.fact18 fact5 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (Circle)))
private theorem fact80 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle))) :=
  have _h183 : Nonempty Bool := condition16
  have _h184 : Nonempty Circle := condition17
  propLogic88 _ _ _ _ _ fact14 fact79 («conditional_rule.product-not-uniquely-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact81 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle)) :=
  propLogic23 _ _ _ Shared03.fact14 Shared00.fact85 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact82 : TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle)) :=
  propLogic23 _ _ _ Shared03.fact19 Shared00.fact91 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact83 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle))) :=
  have _h191 : Nonempty Bool := condition16
  have _h192 : Nonempty Circle := condition17
  propLogic53 _ _ _ Shared02.fact14 («conditional_rule.product-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact84 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic89 _ _ _ _ _ Shared03.fact5 Shared00.fact90 («conditional_rule.product-slh-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact85 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic90 _ _ _ _ _ Shared03.fact5 Shared02.fact24 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle)))
private theorem fact86 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle)) :=
  propLogic23 _ _ _ Shared03.fact1 Shared02.fact10 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle)))
private theorem fact87 : T1Space ((Bool) × (Circle)) :=
  propLogic23 _ _ _ Shared03.fact26 Shared02.fact31 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact88 : TopologicalSpace.MetrizableSpace ((Bool) × (Circle)) :=
  propLogic23 _ _ _ Shared03.fact17 Shared02.fact18 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact89 : ¬(DiscreteTopology ((Bool) × (Circle))) :=
  have _h205 : Nonempty Bool := condition16
  propLogic91 _ _ fact5 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle)))
private theorem fact90 : ¬(Finite ((Bool) × (Circle))) :=
  have _h208 : Nonempty Bool := condition16
  have _h209 : Nonempty Circle := condition17
  propLogic84 _ _ _ fact37 («conditional_rule.product-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact91 : T0Space ((Bool) × (Circle)) :=
  propLogic23 _ _ _ Shared03.fact24 Shared02.fact25 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact92 : TopologyByExample.StronglyTwoHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition93 : Nonempty unitInterval := by
  have h215 : Nonempty unitInterval := inferInstance
  exact h215
private theorem fact94 : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h214 : Nonempty Circle := condition17
  have _h216 : Nonempty unitInterval := condition93
  propLogic34 _ _ _ fact1 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact95 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval)) :=
  have _h219 : Nonempty Circle := condition17
  have _h220 : Nonempty unitInterval := condition93
  propLogic34 _ _ _ fact0 («conditional_rule.product-finite-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact96 : ¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval)) :=
  have _h223 : Nonempty Circle := condition17
  have _h224 : Nonempty unitInterval := condition93
  propLogic34 _ _ _ fact7 («conditional_rule.product-countable-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact97 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) :=
  have _h227 : Nonempty Circle := condition17
  have _h228 : Nonempty unitInterval := condition93
  propLogic34 _ _ _ fact10 («conditional_rule.product-abelian-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact98 : TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval) :=
  propLogic16 _ _ _ Shared02.fact2 Shared02.fact33 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle × unitInterval)))
private theorem fact99 : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogic2 _ _ Shared02.fact17 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact100 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval)) :=
  propLogic11 _ _ fact99 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact101 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic11 _ _ Shared02.fact17 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact102 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic11 _ _ Shared02.fact21 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle × unitInterval)))
private theorem fact103 : WeaklyLocallyCompactSpace Circle :=
  propLogic1 _ _ Shared02.fact0 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
private theorem fact104 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic23 _ _ _ Shared02.fact18 fact103 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
private theorem fact105 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic1 _ _ Shared03.fact81 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
private theorem fact106 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic23 _ _ _ Shared03.fact82 fact105 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
private theorem fact107 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × unitInterval) :=
  propLogic16 _ _ _ fact104 fact106 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact108 : TopologicalSpace.SeparableSpace (Circle × unitInterval) :=
  propLogic16 _ _ _ Shared02.fact23 Shared03.fact98 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact109 : LocallyCompactSpace Circle :=
  propLogic22 _ _ _ Shared02.fact22 Shared02.fact0 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
private theorem fact110 : LocallyCompactSpace unitInterval :=
  propLogic22 _ _ _ Shared03.fact88 Shared03.fact81 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
private theorem fact111 : LocallyCompactSpace (Circle × unitInterval) :=
  propLogic16 _ _ _ fact109 fact110 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem fact112 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogic92 _ _ _ _ _ _ fact107 fact108 Shared02.fact8 fact111 fact99 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact113 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact114 : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h263 : Nonempty unitInterval := condition93
  propLogic18 _ _ fact5 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact115 : ¬(Finite (Circle × unitInterval)) :=
  have _h266 : Nonempty Circle := condition17
  have _h267 : Nonempty unitInterval := condition93
  propLogic93 _ _ _ fact37 («conditional_rule.product-finite» (X := (Circle)) (Y := (unitInterval)))
private theorem fact116 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic53 _ _ _ Shared00.fact70 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact117 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ _ Shared00.fact60 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact118 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ _ Shared00.fact57 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact119 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ _ Shared00.fact42 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact120 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ _ Shared00.fact59 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition121 : Nontrivial TopologyByExample.RigidDendrite := by
  have h280 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty (ℕ → Bool) := by
  have h282 : Nonempty (ℕ → Bool) := inferInstance
  exact h282
private theorem fact123 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h281 : Nontrivial TopologyByExample.RigidDendrite := condition121
  have _h283 : Nonempty (ℕ → Bool) := condition122
  propLogic94 _ _ _ _ _ Shared02.fact95 Shared00.fact75 Shared02.fact92 Shared00.fact49 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact124 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h286 : Nontrivial TopologyByExample.RigidDendrite := condition121
  have _h287 : Nonempty (ℕ → Bool) := condition122
  propLogic95 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact95 Shared00.fact75 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact125 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact124 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition126 : Nonempty TopologyByExample.RigidDendrite := by
  have h293 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h293
private theorem fact127 : ¬(PreconnectedSpace (sp0)) :=
  have _h294 : Nonempty TopologyByExample.RigidDendrite := condition126
  have _h295 : Nonempty (ℕ → Bool) := condition122
  propLogic57 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact128 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic62 _ _ _ Shared02.fact116 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact129 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic59 _ _ _ fact127 fact128 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact130 : ¬(DiscreteTopology (sp0)) :=
  propLogic84 _ _ _ Shared00.fact41 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact131 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic50 _ _ _ fact127 fact130 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact132 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h305 : Nontrivial TopologyByExample.RigidDendrite := condition121
  have _h306 : Nonempty (ℕ → Bool) := condition122
  propLogic60 _ _ _ _ Shared02.fact95 Shared00.fact75 Shared02.fact107 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact133 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic62 _ _ _ Shared02.fact112 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact134 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h311 : Nontrivial TopologyByExample.RigidDendrite := condition121
  have _h312 : Nonempty (ℕ → Bool) := condition122
  propLogic61 _ _ _ _ Shared02.fact95 Shared00.fact75 Shared02.fact110 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact135 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact133 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact136 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic13 _ _ Shared03.fact23 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact137 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h319 : Nontrivial TopologyByExample.RigidDendrite := condition121
  have _h320 : Nonempty (ℕ → Bool) := condition122
  propLogic96 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact100 fact136 Shared02.fact95 Shared00.fact75 Shared02.fact101 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact138 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact139 : T1Space (sp0) :=
  propLogic54 _ _ _ Shared02.fact105 Shared00.fact72 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact140 : T2Space (sp0) :=
  propLogic54 _ _ _ Shared02.fact91 Shared00.fact48 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact141 : CompactSpace (sp0) :=
  propLogic54 _ _ _ Shared02.fact90 Shared00.fact45 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact142 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic54 _ _ _ Shared02.fact111 Shared00.fact64 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact143 : ¬(Finite (sp0)) :=
  propLogic84 _ _ _ Shared00.fact58 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact144 : T0Space (sp0) :=
  propLogic54 _ _ _ Shared02.fact113 Shared00.fact39 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
-- 00000100001101101110100: sum(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle)))) ∧ (T1Space ((Bool) ⊕ (Circle))) ∧ (T2Space ((Bool) ⊕ (Circle))) ∧ (CompactSpace ((Bool) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (Circle)))) ∧ (¬(Finite ((Bool) ⊕ (Circle)))) := ⟨fact2, fact3, fact8, fact11, fact12, fact18, fact20, fact21, fact24, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact22, fact36, fact25, fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((Bool) ⊕ (Circle)) = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  Core.mk_realises 1535008 (dec_false fact2) (dec_false fact3) (dec_false fact8) (dec_false fact11) (dec_false fact12) (dec_true fact18) (dec_false fact20) (dec_false fact21) (dec_false fact24) (dec_false fact26) (dec_true fact27) (dec_true fact28) (dec_false fact29) (dec_true fact30) (dec_true fact31) (dec_false fact32) (dec_true fact33) (dec_true fact34) (dec_true fact35) (dec_false fact22) (dec_true fact36) (dec_false fact25) (dec_false fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (Circle)), inferInstance, fact39, realises18⟩
-- 00000100001111101110100: sum(one-point-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle)))) ∧ (T1Space ((Unit) ⊕ (Circle))) ∧ (T2Space ((Unit) ⊕ (Circle))) ∧ (CompactSpace ((Unit) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Circle)))) ∧ (¬(Finite ((Unit) ⊕ (Circle)))) := ⟨fact40, fact41, fact42, fact43, fact44, fact46, fact47, fact48, fact51, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact49, fact63, fact52, fact64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((Unit) ⊕ (Circle)) = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  Core.mk_realises 1539104 (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_true fact46) (dec_false fact47) (dec_false fact48) (dec_false fact51) (dec_false fact53) (dec_true fact54) (dec_true fact55) (dec_true fact56) (dec_true fact57) (dec_true fact58) (dec_false fact59) (dec_true fact60) (dec_true fact61) (dec_true fact62) (dec_false fact49) (dec_true fact63) (dec_false fact52) (dec_false fact64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Circle)), inferInstance, fact65, realises20⟩
-- 00000111001101111110100: product(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(TopologyByExample.RigidSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle))) ∧ (T1Space ((Bool) × (Circle))) ∧ (T2Space ((Bool) × (Circle))) ∧ (CompactSpace ((Bool) × (Circle))) ∧ (¬(PreconnectedSpace ((Bool) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) × (Circle))) ∧ (¬(DiscreteTopology ((Bool) × (Circle)))) ∧ (¬(Finite ((Bool) × (Circle)))) := ⟨fact66, fact67, fact68, fact69, fact70, fact73, fact74, fact75, fact78, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact72, fact71, fact76, fact88, fact89, fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((Bool) × (Circle)) = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  Core.mk_realises 1567968 (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact73) (dec_true fact74) (dec_true fact75) (dec_false fact78) (dec_false fact80) (dec_true fact81) (dec_true fact82) (dec_false fact83) (dec_true fact84) (dec_true fact85) (dec_true fact86) (dec_true fact87) (dec_true fact72) (dec_true fact71) (dec_false fact76) (dec_true fact88) (dec_false fact89) (dec_false fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle)), inferInstance, fact91, realises23⟩
-- 00000111101101111111100: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup Circle)) ∧ (TopologyByExample.CompactOpenHomeoGroup Circle) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Circle) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Circle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Circle) ∧ (TopologyByExample.OpenOrbitsSpace Circle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Circle)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (T1Space Circle) ∧ (T2Space Circle) ∧ (CompactSpace Circle) ∧ (PreconnectedSpace Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(Finite Circle)) := ⟨fact1, fact0, fact7, fact10, Shared02.fact34, fact13, fact14, fact9, fact92, fact79, Shared00.fact85, Shared00.fact91, Shared02.fact14, Shared00.fact90, Shared02.fact24, Shared02.fact10, Shared02.fact31, Shared02.fact30, Shared02.fact0, Shared02.fact5, Shared02.fact18, fact5, fact37⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow (Circle) = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  Core.mk_realises 2092512 (dec_false fact1) (dec_false fact0) (dec_false fact7) (dec_false fact10) (dec_false Shared02.fact34) (dec_true fact13) (dec_true fact14) (dec_true fact9) (dec_true fact92) (dec_false fact79) (dec_true Shared00.fact85) (dec_true Shared00.fact91) (dec_false Shared02.fact14) (dec_true Shared00.fact90) (dec_true Shared02.fact24) (dec_true Shared02.fact10) (dec_true Shared02.fact31) (dec_true Shared02.fact30) (dec_true Shared02.fact0) (dec_true Shared02.fact5) (dec_true Shared02.fact18) (dec_false fact5) (dec_false fact37)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, Shared02.fact25, realises29⟩
-- 00000100001000001111100: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (T1Space (Circle × unitInterval)) ∧ (T2Space (Circle × unitInterval)) ∧ (CompactSpace (Circle × unitInterval)) ∧ (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(Finite (Circle × unitInterval))) := ⟨fact94, fact95, fact96, fact97, Shared02.fact35, fact98, Shared02.fact17, fact99, fact100, fact101, Shared02.fact9, Shared02.fact21, Shared02.fact16, fact102, fact112, fact113, Shared02.fact32, Shared02.fact33, Shared02.fact2, Shared02.fact8, Shared02.fact20, fact114, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  Core.mk_realises 2032672 (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false Shared02.fact35) (dec_true fact98) (dec_false Shared02.fact17) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true Shared02.fact9) (dec_false Shared02.fact21) (dec_false Shared02.fact16) (dec_false fact102) (dec_false fact112) (dec_false fact113) (dec_true Shared02.fact32) (dec_true Shared02.fact33) (dec_true Shared02.fact2) (dec_true Shared02.fact8) (dec_true Shared02.fact20) (dec_false fact114) (dec_false fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, Shared02.fact29, realises57⟩
-- 00000100000010001110100: sum(rigid-dendrite, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) := ⟨fact116, fact117, fact118, fact119, fact120, fact123, fact124, fact125, fact129, fact131, fact132, fact133, fact134, fact135, fact137, fact138, fact139, fact140, fact141, fact127, fact142, fact130, fact143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)) = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  Core.mk_realises 1511456 (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_true fact123) (dec_false fact124) (dec_false fact125) (dec_false fact129) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_false fact137) (dec_false fact138) (dec_true fact139) (dec_true fact140) (dec_true fact141) (dec_false fact127) (dec_true fact142) (dec_false fact130) (dec_false fact143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)), inferInstance, fact144, realises62⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
