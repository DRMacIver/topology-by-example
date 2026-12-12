/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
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
public import TopologyByExample.Spaces.IncidenceActions
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.IncidenceTopology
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
import TopologyByExample.Theorems.PolishSpacesCore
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
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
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
private noncomputable abbrev sp0 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
private noncomputable abbrev sp1 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean
private noncomputable abbrev sp2 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary
private noncomputable abbrev sp3 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic
private noncomputable abbrev sp4 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
private theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact1 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact2 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
private theorem fact3 : TopologyByExample.StronglyTwoHomogeneousSpace Unit :=
  propLogic0 _ _ Shared03.fact36 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Unit)))
private theorem fact4 : TopologyByExample.UniquelyHomogeneousSpace Unit :=
  propLogic1 _ _ Shared03.fact36 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Unit)))
private theorem fact5 : PreconnectedSpace Unit :=
  propLogic0 _ _ Shared03.fact32 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact6 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  have h14 : ∃ g : TopologyByExample.Spaces.Incidence.cyclic.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := TopologyByExample.Spaces.Incidence.cyclic_order
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    let h_nontorsion := h14
    exact (TopologyByExample.Spaces.Incidence.Model.aperiodic M h_nontorsion))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := by
  have h15 : (TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp3) := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp3))
  have h12 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := propLogic2 (TopologyByExample.FiniteHomeomorphismGroup (sp3)) (TopologyByExample.TorsionHomeomorphismGroup (sp3)) fact6 h15
  exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : ¬(TopologyByExample.RigidSpace (sp3)) := by
  have h16 : (TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.RigidSpace (sp3) := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup (sp3))
  have h11 : ¬(TopologyByExample.RigidSpace (sp3)) := propLogic11 (TopologyByExample.FiniteHomeomorphismGroup (sp3)) (TopologyByExample.RigidSpace (sp3)) fact7 h16
  exact h11
private theorem fact9 : Countable (sp3) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (inferInstance))
private theorem fact10 : TopologyByExample.UniquelyHomogeneousSpace (sp3) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : TopologyByExample.CountableHomeomorphismGroup (sp3) := by
  have h20 : (Countable (sp3)) → (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (TopologyByExample.CountableHomeomorphismGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : Countable (sp3) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp3))
  have h17 : TopologyByExample.CountableHomeomorphismGroup (sp3) := propLogic16 (Countable (sp3)) (TopologyByExample.CountableHomeomorphismGroup (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) fact9 fact10 h20
  exact h17
private theorem fact12 : TopologyByExample.AbelianHomeomorphismGroup (sp3) :=
  have h22 : ∀ a b : TopologyByExample.Spaces.Incidence.cyclic.G, a * b = b * a := TopologyByExample.Spaces.Incidence.cyclic_comm
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    let h_abelian := h22
    exact (TopologyByExample.Spaces.Incidence.Model.comm M h_abelian))
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : TopologyByExample.HomogeneousSpace (sp3) := by
  have h25 : (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp3))
  have h24 : TopologyByExample.HomogeneousSpace (sp3) := propLogic0 (TopologyByExample.HomogeneousSpace (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) fact10 h25
  exact h24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := by
  have h27 : (TopologyByExample.BihomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp3))
  have h26 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := propLogic6 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.TorsionHomeomorphismGroup (sp3)) fact12 fact6 h27
  exact h26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := by
  have h29 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp3) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp3))
  have h28 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := propLogic11 (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) fact15 h29
  exact h28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := by
  have h31 : (TopologyByExample.HomogeneousSpace (sp3)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp3) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp3))
  have h30 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := propLogic0 (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) (TopologyByExample.HomogeneousSpace (sp3)) fact14 h31
  exact h30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : TopologyByExample.OpenOrbitsSpace (sp3) := by
  have h33 : (TopologyByExample.HomogeneousSpace (sp3)) → (TopologyByExample.OpenOrbitsSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp3) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp3))
  have h32 : TopologyByExample.OpenOrbitsSpace (sp3) := propLogic1 (TopologyByExample.HomogeneousSpace (sp3)) (TopologyByExample.OpenOrbitsSpace (sp3)) fact14 h33
  exact h32
private theorem fact19 : ¬(Finite (sp3)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : ¬(Subsingleton (sp3)) := by
  have h37 : (Subsingleton (sp3)) → (Finite (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : Subsingleton (sp3) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp3))
  have h35 : ¬(Subsingleton (sp3)) := propLogic11 (Finite (sp3)) (Subsingleton (sp3)) fact19 h37
  exact h35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := by
  have h38 : (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (Subsingleton (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp3) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp3))
  have h34 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := propLogic45 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) (Subsingleton (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) fact10 fact20 h38
  exact h34
private theorem fact22 : T1Space (sp3) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : T0Space (sp3) := by
  have h42 : (T1Space (sp3)) → (T0Space (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : T1Space (sp3) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp3))
  have h40 : T0Space (sp3) := propLogic0 (T0Space (sp3)) (T1Space (sp3)) fact22 h42
  exact h40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(DiscreteTopology (sp3)) := by
  have h44 : (DiscreteTopology (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (Finite (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : DiscreteTopology (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    exact («conditional_rule.discrete-abelian-homeo-implies-finite» (X := X) : Finite (sp3))
  have h43 : ¬(DiscreteTopology (sp3)) := propLogic6 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (DiscreteTopology (sp3)) (Finite (sp3)) fact12 fact19 h44
  exact h43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := by
  have h45 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (T0Space (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    let : T0Space (sp3) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h39 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := propLogic114 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (DiscreteTopology (sp3)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) (T0Space (sp3)) fact12 fact23 fact24 h45
  exact h39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := by
  have h47 : (Countable (sp3)) → (¬(DiscreteTopology (sp3))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3))) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : Countable (sp3) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)))
  have h46 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := propLogic81 (Countable (sp3)) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (DiscreteTopology (sp3)) fact9 fact24 h47
  exact h46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := by
  have h49 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp3))
  have h48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) fact15 h49
  exact h48
private theorem fact28 : TopologicalSpace.NoetherianSpace (sp3) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : CompactSpace (sp3) := by
  have h53 : (TopologicalSpace.NoetherianSpace (sp3)) → (CompactSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp3) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp3))
  have h51 : CompactSpace (sp3) := propLogic0 (CompactSpace (sp3)) (TopologicalSpace.NoetherianSpace (sp3)) fact28 h53
  exact h51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ¬(TopologyByExample.ScatteredSpace (sp3)) := by
  have h55 : (TopologyByExample.ScatteredSpace (sp3)) → (T1Space (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (Finite (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologyByExample.ScatteredSpace (sp3) := h1
    let : T1Space (sp3) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h3
    exact («conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp3))
  have h54 : ¬(TopologyByExample.ScatteredSpace (sp3)) := propLogic134 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (Finite (sp3)) (TopologyByExample.ScatteredSpace (sp3)) (T1Space (sp3)) fact22 fact12 fact19 h55
  exact h54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ¬(T2Space (sp3)) := by
  have h56 : (CompactSpace (sp3)) → (T2Space (sp3)) → (Countable (sp3)) → (TopologyByExample.ScatteredSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : CompactSpace (sp3) := h1
    let : T2Space (sp3) := h2
    let : Countable (sp3) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp3))
  have h50 : ¬(T2Space (sp3)) := propLogic135 (CompactSpace (sp3)) (Countable (sp3)) (TopologyByExample.ScatteredSpace (sp3)) (T2Space (sp3)) fact29 fact9 fact30 h56
  exact h50
private theorem fact32 : PreirreducibleSpace (sp3) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : TopologyByExample.StronglyConnectedSpace (sp3) := by
  have h60 : (PreirreducibleSpace (sp3)) → (TopologyByExample.StronglyConnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : PreirreducibleSpace (sp3) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp3))
  have h58 : TopologyByExample.StronglyConnectedSpace (sp3) := propLogic1 (PreirreducibleSpace (sp3)) (TopologyByExample.StronglyConnectedSpace (sp3)) fact32 h60
  exact h58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : PreconnectedSpace (sp3) := by
  have h61 : (TopologyByExample.StronglyConnectedSpace (sp3)) → (PreconnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp3) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp3))
  have h57 : PreconnectedSpace (sp3) := propLogic0 (PreconnectedSpace (sp3)) (TopologyByExample.StronglyConnectedSpace (sp3)) fact33 h61
  exact h57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := by
  have h63 : (CompactSpace (sp3)) → (TopologicalSpace.MetrizableSpace (sp3)) → (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : CompactSpace (sp3) := h1
    let : TopologicalSpace.MetrizableSpace (sp3) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h62 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := propLogic10 (CompactSpace (sp3)) (DiscreteTopology (sp3)) (TopologicalSpace.MetrizableSpace (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) fact29 fact10 fact24 h63
  exact h62
private theorem fact36 : TopologyByExample.UniquelyHomogeneousSpace (sp2) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : TopologyByExample.HomogeneousSpace (sp2) := by
  have h67 : (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp2))
  have h65 : TopologyByExample.HomogeneousSpace (sp2) := propLogic0 (TopologyByExample.HomogeneousSpace (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact36 h67
  exact h65
private theorem fact38 : ¬(Finite (sp2)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : ¬(Subsingleton (sp2)) := by
  have h70 : (Subsingleton (sp2)) → (Finite (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : Subsingleton (sp2) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp2))
  have h68 : ¬(Subsingleton (sp2)) := propLogic11 (Finite (sp2)) (Subsingleton (sp2)) fact38 h70
  exact h68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : ¬(TopologyByExample.RigidSpace (sp2)) := by
  have h71 : (TopologyByExample.HomogeneousSpace (sp2)) → (TopologyByExample.RigidSpace (sp2)) → (Subsingleton (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp2) := h1
    let : TopologyByExample.RigidSpace (sp2) := h2
    exact («conditional_rule.homogeneous-rigid-implies-subsingleton» (X := X) : Subsingleton (sp2))
  have h64 : ¬(TopologyByExample.RigidSpace (sp2)) := propLogic17 (TopologyByExample.HomogeneousSpace (sp2)) (TopologyByExample.RigidSpace (sp2)) (Subsingleton (sp2)) fact37 fact39 h71
  exact h64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := by
  have h73 : (TopologyByExample.HomogeneousSpace (sp2)) → (TopologyByExample.FiniteHomeomorphismGroup (sp2)) → (Finite (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp2) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp2) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (sp2))
  have h72 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := propLogic8 (Finite (sp2)) (TopologyByExample.FiniteHomeomorphismGroup (sp2)) (TopologyByExample.HomogeneousSpace (sp2)) fact37 fact38 h73
  exact h72
private theorem fact42 : Countable (sp2) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : TopologyByExample.CountableHomeomorphismGroup (sp2) := by
  have h76 : (Countable (sp2)) → (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (TopologyByExample.CountableHomeomorphismGroup (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : Countable (sp2) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp2))
  have h74 : TopologyByExample.CountableHomeomorphismGroup (sp2) := propLogic16 (Countable (sp2)) (TopologyByExample.CountableHomeomorphismGroup (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact42 fact36 h76
  exact h74
private theorem fact44 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  have h78 : ∀ a b : TopologyByExample.Spaces.Incidence.ternary.G, a * b = b * a := TopologyByExample.Spaces.Incidence.ternary_comm
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    let h_abelian := h78
    exact (TopologyByExample.Spaces.Incidence.Model.comm M h_abelian))
private theorem fact45 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  have h80 : ∀ g : TopologyByExample.Spaces.Incidence.ternary.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := TopologyByExample.Spaces.Incidence.ternary_torsion
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    let h_torsion := h80
    exact (TopologyByExample.Spaces.Incidence.torsion M.sharp h_torsion))
private theorem fact46 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
private theorem fact47 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  have h83 : ∃ x : TopologyByExample.Spaces.Incidence.ternary.G, x⁻¹ ≠ x := TopologyByExample.Spaces.Incidence.ternary_nonbool
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    let h_nonboolean := h83
    exact (TopologyByExample.Spaces.Incidence.Model.nonbool M h_nonboolean))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := by
  have h85 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) → (TopologyByExample.BihomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp2) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp2))
  have h84 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := propLogic11 (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) fact47 h85
  exact h84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := by
  have h87 : (TopologyByExample.HomogeneousSpace (sp2)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp2) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp2))
  have h86 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := propLogic0 (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) (TopologyByExample.HomogeneousSpace (sp2)) fact37 h87
  exact h86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : TopologyByExample.OpenOrbitsSpace (sp2) := by
  have h89 : (TopologyByExample.HomogeneousSpace (sp2)) → (TopologyByExample.OpenOrbitsSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp2) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp2))
  have h88 : TopologyByExample.OpenOrbitsSpace (sp2) := propLogic1 (TopologyByExample.HomogeneousSpace (sp2)) (TopologyByExample.OpenOrbitsSpace (sp2)) fact37 h89
  exact h88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := by
  have h91 : (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) → (Subsingleton (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp2))
  have h90 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := propLogic45 (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) (Subsingleton (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact36 fact39 h91
  exact h90
private theorem fact52 : T1Space (sp2) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : T0Space (sp2) := by
  have h95 : (T1Space (sp2)) → (T0Space (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : T1Space (sp2) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp2))
  have h93 : T0Space (sp2) := propLogic0 (T0Space (sp2)) (T1Space (sp2)) fact52 h95
  exact h93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(DiscreteTopology (sp2)) := by
  have h97 : (DiscreteTopology (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (Finite (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : DiscreteTopology (sp2) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h2
    exact («conditional_rule.discrete-abelian-homeo-implies-finite» (X := X) : Finite (sp2))
  have h96 : ¬(DiscreteTopology (sp2)) := propLogic6 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (DiscreteTopology (sp2)) (Finite (sp2)) fact44 fact38 h97
  exact h96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := by
  have h98 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (T0Space (sp2)) → (DiscreteTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h2
    let : T0Space (sp2) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp2))
  have h92 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := propLogic114 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (DiscreteTopology (sp2)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) (T0Space (sp2)) fact44 fact53 fact54 h98
  exact h92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := by
  have h100 : (Countable (sp2)) → (¬(DiscreteTopology (sp2))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2))) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : Countable (sp2) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)))
  have h99 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := propLogic81 (Countable (sp2)) (TopologyByExample.CountableDenseHomogeneousSpace (sp2)) (DiscreteTopology (sp2)) fact42 fact54 h100
  exact h99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := by
  have h102 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) → (TopologyByExample.BihomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp2) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp2))
  have h101 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) (TopologyByExample.BihomogeneousSpace (sp2)) fact47 h102
  exact h101
private theorem fact58 : TopologicalSpace.NoetherianSpace (sp2) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : CompactSpace (sp2) := by
  have h106 : (TopologicalSpace.NoetherianSpace (sp2)) → (CompactSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp2) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp2))
  have h104 : CompactSpace (sp2) := propLogic0 (CompactSpace (sp2)) (TopologicalSpace.NoetherianSpace (sp2)) fact58 h106
  exact h104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(TopologyByExample.ScatteredSpace (sp2)) := by
  have h108 : (TopologyByExample.ScatteredSpace (sp2)) → (T1Space (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (Finite (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : TopologyByExample.ScatteredSpace (sp2) := h1
    let : T1Space (sp2) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h3
    exact («conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp2))
  have h107 : ¬(TopologyByExample.ScatteredSpace (sp2)) := propLogic134 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (Finite (sp2)) (TopologyByExample.ScatteredSpace (sp2)) (T1Space (sp2)) fact52 fact44 fact38 h108
  exact h107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(T2Space (sp2)) := by
  have h109 : (CompactSpace (sp2)) → (T2Space (sp2)) → (Countable (sp2)) → (TopologyByExample.ScatteredSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : CompactSpace (sp2) := h1
    let : T2Space (sp2) := h2
    let : Countable (sp2) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp2))
  have h103 : ¬(T2Space (sp2)) := propLogic135 (CompactSpace (sp2)) (Countable (sp2)) (TopologyByExample.ScatteredSpace (sp2)) (T2Space (sp2)) fact59 fact42 fact60 h109
  exact h103
private theorem fact62 : PreirreducibleSpace (sp2) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : TopologyByExample.StronglyConnectedSpace (sp2) := by
  have h113 : (PreirreducibleSpace (sp2)) → (TopologyByExample.StronglyConnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : PreirreducibleSpace (sp2) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp2))
  have h111 : TopologyByExample.StronglyConnectedSpace (sp2) := propLogic1 (PreirreducibleSpace (sp2)) (TopologyByExample.StronglyConnectedSpace (sp2)) fact62 h113
  exact h111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : PreconnectedSpace (sp2) := by
  have h114 : (TopologyByExample.StronglyConnectedSpace (sp2)) → (PreconnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp2) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp2))
  have h110 : PreconnectedSpace (sp2) := propLogic0 (PreconnectedSpace (sp2)) (TopologyByExample.StronglyConnectedSpace (sp2)) fact63 h114
  exact h110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := by
  have h116 : (CompactSpace (sp2)) → (TopologicalSpace.MetrizableSpace (sp2)) → (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (DiscreteTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : CompactSpace (sp2) := h1
    let : TopologicalSpace.MetrizableSpace (sp2) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp2))
  have h115 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := propLogic10 (CompactSpace (sp2)) (DiscreteTopology (sp2)) (TopologicalSpace.MetrizableSpace (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact59 fact36 fact54 h116
  exact h115
private theorem fact66 : TopologyByExample.BihomogeneousSpace (sp1) :=
  have h120 : ∀ x : TopologyByExample.Spaces.Incidence.boolean.G, x⁻¹ = x := TopologyByExample.Spaces.Incidence.boolean_inv
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    let h_boolean := h120
    exact (TopologyByExample.Spaces.Incidence.bihomogeneous h_boolean))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : TopologyByExample.HomogeneousSpace (sp1) := by
  have h121 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp1))
  have h118 : TopologyByExample.HomogeneousSpace (sp1) := propLogic1 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact66 h121
  exact h118
private theorem fact68 : ¬(Finite (sp1)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(Subsingleton (sp1)) := by
  have h124 : (Subsingleton (sp1)) → (Finite (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : Subsingleton (sp1) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp1))
  have h122 : ¬(Subsingleton (sp1)) := propLogic11 (Finite (sp1)) (Subsingleton (sp1)) fact68 h124
  exact h122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h125 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.RigidSpace (sp1)) → (Subsingleton (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    let : TopologyByExample.RigidSpace (sp1) := h2
    exact («conditional_rule.homogeneous-rigid-implies-subsingleton» (X := X) : Subsingleton (sp1))
  have h117 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic17 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.RigidSpace (sp1)) (Subsingleton (sp1)) fact67 fact69 h125
  exact h117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h127 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (Finite (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp1) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (sp1))
  have h126 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic8 (Finite (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact67 fact68 h127
  exact h126
private theorem fact72 : Countable (sp1) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (inferInstance))
private theorem fact73 : TopologyByExample.UniquelyHomogeneousSpace (sp1) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : TopologyByExample.CountableHomeomorphismGroup (sp1) := by
  have h131 : (Countable (sp1)) → (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp1))
  have h128 : TopologyByExample.CountableHomeomorphismGroup (sp1) := propLogic16 (Countable (sp1)) (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact72 fact73 h131
  exact h128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := by
  have h133 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp1))
  have h132 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := propLogic42 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact73 fact66 h133
  exact h132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : TopologyByExample.TorsionHomeomorphismGroup (sp1) := by
  have h135 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp1))
  have h134 : TopologyByExample.TorsionHomeomorphismGroup (sp1) := propLogic25 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp1)) fact66 fact75 h135
  exact h134
private theorem fact77 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
private theorem fact78 : T1Space (sp1) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : T0Space (sp1) := by
  have h140 : (T1Space (sp1)) → (T0Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : T1Space (sp1) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp1))
  have h138 : T0Space (sp1) := propLogic0 (T0Space (sp1)) (T1Space (sp1)) fact78 h140
  exact h138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(DiscreteTopology (sp1)) := by
  have h142 : (DiscreteTopology (sp1)) → (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (Finite (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : DiscreteTopology (sp1) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h2
    exact («conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := X) : Finite (sp1))
  have h141 : ¬(DiscreteTopology (sp1)) := propLogic5 (DiscreteTopology (sp1)) (Finite (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact73 fact68 h142
  exact h141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h143 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (T0Space (sp1)) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h2
    let : T0Space (sp1) := h3
    exact («conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp1))
  have h137 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic114 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (DiscreteTopology (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) (T0Space (sp1)) fact75 fact79 fact80 h143
  exact h137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h145 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp1))
  have h144 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic0 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact67 h145
  exact h144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : TopologyByExample.OpenOrbitsSpace (sp1) := by
  have h147 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h146 : TopologyByExample.OpenOrbitsSpace (sp1) := propLogic1 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact67 h147
  exact h146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := by
  have h149 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (Subsingleton (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp1))
  have h148 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := propLogic45 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (Subsingleton (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact73 fact69 h149
  exact h148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h151 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (T0Space (sp1)) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h2
    let : T0Space (sp1) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp1))
  have h150 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic114 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (DiscreteTopology (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) (T0Space (sp1)) fact75 fact79 fact80 h151
  exact h150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h153 : (Countable (sp1)) → (¬(DiscreteTopology (sp1))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1))) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)))
  have h152 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic81 (Countable (sp1)) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (sp1)) fact72 fact80 h153
  exact h152
private theorem fact87 : TopologicalSpace.NoetherianSpace (sp1) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : ¬(TopologyByExample.KCSpace (sp1)) := by
  have h158 : (TopologicalSpace.NoetherianSpace (sp1)) → (TopologyByExample.KCSpace (sp1)) → (Finite (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp1) := h1
    let : TopologyByExample.KCSpace (sp1) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (sp1))
  have h156 : ¬(TopologyByExample.KCSpace (sp1)) := propLogic8 (Finite (sp1)) (TopologyByExample.KCSpace (sp1)) (TopologicalSpace.NoetherianSpace (sp1)) fact87 fact68 h158
  exact h156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : ¬(T2Space (sp1)) := by
  have h159 : (T2Space (sp1)) → (TopologyByExample.KCSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : T2Space (sp1) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (sp1))
  have h155 : ¬(T2Space (sp1)) := propLogic11 (TopologyByExample.KCSpace (sp1)) (T2Space (sp1)) fact88 h159
  exact h155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h160 : (T0Space (sp1)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (T2Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp1))
  have h154 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic21 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (T0Space (sp1)) (T2Space (sp1)) fact79 fact89 h160
  exact h154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : CompactSpace (sp1) := by
  have h162 : (TopologicalSpace.NoetherianSpace (sp1)) → (CompactSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp1) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp1))
  have h161 : CompactSpace (sp1) := propLogic0 (CompactSpace (sp1)) (TopologicalSpace.NoetherianSpace (sp1)) fact87 h162
  exact h161
private theorem fact92 : PreirreducibleSpace (sp1) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : TopologyByExample.StronglyConnectedSpace (sp1) := by
  have h166 : (PreirreducibleSpace (sp1)) → (TopologyByExample.StronglyConnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : PreirreducibleSpace (sp1) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp1))
  have h164 : TopologyByExample.StronglyConnectedSpace (sp1) := propLogic1 (PreirreducibleSpace (sp1)) (TopologyByExample.StronglyConnectedSpace (sp1)) fact92 h166
  exact h164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : PreconnectedSpace (sp1) := by
  have h167 : (TopologyByExample.StronglyConnectedSpace (sp1)) → (PreconnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp1) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp1))
  have h163 : PreconnectedSpace (sp1) := propLogic0 (PreconnectedSpace (sp1)) (TopologyByExample.StronglyConnectedSpace (sp1)) fact93 h167
  exact h163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h169 : (CompactSpace (sp1)) → (TopologicalSpace.MetrizableSpace (sp1)) → (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : CompactSpace (sp1) := h1
    let : TopologicalSpace.MetrizableSpace (sp1) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp1))
  have h168 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic10 (CompactSpace (sp1)) (DiscreteTopology (sp1)) (TopologicalSpace.MetrizableSpace (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact91 fact73 fact80 h169
  exact h168
private theorem fact96 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  have h172 : ∃ a b : TopologyByExample.Spaces.Incidence.mixed.G, a * b ≠ b * a := TopologyByExample.Spaces.Incidence.mixed_noncomm
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    let h_nonabelian := h172
    exact (TopologyByExample.Spaces.Incidence.Model.noncomm M h_nonabelian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(TopologyByExample.RigidSpace (sp4)) := by
  have h173 : (TopologyByExample.RigidSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.RigidSpace (sp4) := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp4))
  have h170 : ¬(TopologyByExample.RigidSpace (sp4)) := propLogic11 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (TopologyByExample.RigidSpace (sp4)) fact96 h173
  exact h170
private theorem fact98 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  have h176 : ∃ g : TopologyByExample.Spaces.Incidence.mixed.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := TopologyByExample.Spaces.Incidence.mixed_order
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    let h_nontorsion := h176
    exact (TopologyByExample.Spaces.Incidence.Model.aperiodic M h_nontorsion))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := by
  have h177 : (TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp4) := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp4))
  have h174 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := propLogic2 (TopologyByExample.FiniteHomeomorphismGroup (sp4)) (TopologyByExample.TorsionHomeomorphismGroup (sp4)) fact98 h177
  exact h174
private theorem fact100 : Countable (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (inferInstance))
private theorem fact101 : TopologyByExample.UniquelyHomogeneousSpace (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : TopologyByExample.CountableHomeomorphismGroup (sp4) := by
  have h181 : (Countable (sp4)) → (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.CountableHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : Countable (sp4) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp4))
  have h178 : TopologyByExample.CountableHomeomorphismGroup (sp4) := propLogic16 (Countable (sp4)) (TopologyByExample.CountableHomeomorphismGroup (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact100 fact101 h181
  exact h178
private theorem fact103 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : TopologyByExample.HomogeneousSpace (sp4) := by
  have h184 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.HomogeneousSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp4))
  have h183 : TopologyByExample.HomogeneousSpace (sp4) := propLogic0 (TopologyByExample.HomogeneousSpace (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact101 h184
  exact h183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := by
  have h186 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.BihomogeneousSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.BihomogeneousSpace (sp4) := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp4))
  have h185 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := propLogic8 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact101 fact96 h186
  exact h185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := by
  have h188 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) → (TopologyByExample.BihomogeneousSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp4) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp4))
  have h187 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := propLogic11 (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) fact105 h188
  exact h187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := by
  have h190 : (TopologyByExample.HomogeneousSpace (sp4)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp4) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp4))
  have h189 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := propLogic0 (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) (TopologyByExample.HomogeneousSpace (sp4)) fact104 h190
  exact h189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : TopologyByExample.OpenOrbitsSpace (sp4) := by
  have h192 : (TopologyByExample.HomogeneousSpace (sp4)) → (TopologyByExample.OpenOrbitsSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp4) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp4))
  have h191 : TopologyByExample.OpenOrbitsSpace (sp4) := propLogic1 (TopologyByExample.HomogeneousSpace (sp4)) (TopologyByExample.OpenOrbitsSpace (sp4)) fact104 h192
  exact h191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(Subsingleton (sp4)) := by
  have h195 : (Subsingleton (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : Subsingleton (sp4) := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp4))
  have h194 : ¬(Subsingleton (sp4)) := propLogic11 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (Subsingleton (sp4)) fact96 h195
  exact h194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) := by
  have h196 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) → (Subsingleton (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp4))
  have h193 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) := propLogic45 (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) (Subsingleton (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact101 fact109 h196
  exact h193
private theorem fact111 : T1Space (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : T0Space (sp4) := by
  have h200 : (T1Space (sp4)) → (T0Space (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : T1Space (sp4) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp4))
  have h198 : T0Space (sp4) := propLogic0 (T0Space (sp4)) (T1Space (sp4)) fact111 h200
  exact h198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(DiscreteTopology (sp4)) := by
  have h202 : (DiscreteTopology (sp4)) → (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : DiscreteTopology (sp4) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h2
    exact («conditional_rule.discrete-uniquely-homogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp4))
  have h201 : ¬(DiscreteTopology (sp4)) := propLogic79 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (DiscreteTopology (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact101 fact96 h202
  exact h201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := by
  have h203 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) → (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (T0Space (sp4)) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h2
    let : T0Space (sp4) := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology (sp4))
  have h197 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := propLogic136 (DiscreteTopology (sp4)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) (T0Space (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact101 fact112 fact113 h203
  exact h197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := by
  have h205 : (Countable (sp4)) → (¬(DiscreteTopology (sp4))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : Countable (sp4) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)))
  have h204 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := propLogic81 (Countable (sp4)) (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) (DiscreteTopology (sp4)) fact100 fact113 h205
  exact h204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := by
  have h207 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) → (TopologyByExample.BihomogeneousSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp4))
  have h206 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) (TopologyByExample.BihomogeneousSpace (sp4)) fact105 h207
  exact h206
private theorem fact117 : TopologicalSpace.NoetherianSpace (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.noetherian))
private theorem fact118 : ¬(Finite (sp4)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(TopologyByExample.KCSpace (sp4)) := by
  have h212 : (TopologicalSpace.NoetherianSpace (sp4)) → (TopologyByExample.KCSpace (sp4)) → (Finite (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp4) := h1
    let : TopologyByExample.KCSpace (sp4) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (sp4))
  have h209 : ¬(TopologyByExample.KCSpace (sp4)) := propLogic8 (Finite (sp4)) (TopologyByExample.KCSpace (sp4)) (TopologicalSpace.NoetherianSpace (sp4)) fact117 fact118 h212
  exact h209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : ¬(T2Space (sp4)) := by
  have h213 : (T2Space (sp4)) → (TopologyByExample.KCSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : T2Space (sp4) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (sp4))
  have h208 : ¬(T2Space (sp4)) := propLogic11 (TopologyByExample.KCSpace (sp4)) (T2Space (sp4)) fact119 h213
  exact h208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : CompactSpace (sp4) := by
  have h215 : (TopologicalSpace.NoetherianSpace (sp4)) → (CompactSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp4) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp4))
  have h214 : CompactSpace (sp4) := propLogic0 (CompactSpace (sp4)) (TopologicalSpace.NoetherianSpace (sp4)) fact117 h215
  exact h214
private theorem fact122 : PreirreducibleSpace (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : TopologyByExample.StronglyConnectedSpace (sp4) := by
  have h219 : (PreirreducibleSpace (sp4)) → (TopologyByExample.StronglyConnectedSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : PreirreducibleSpace (sp4) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp4))
  have h217 : TopologyByExample.StronglyConnectedSpace (sp4) := propLogic1 (PreirreducibleSpace (sp4)) (TopologyByExample.StronglyConnectedSpace (sp4)) fact122 h219
  exact h217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : PreconnectedSpace (sp4) := by
  have h220 : (TopologyByExample.StronglyConnectedSpace (sp4)) → (PreconnectedSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp4) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp4))
  have h216 : PreconnectedSpace (sp4) := propLogic0 (PreconnectedSpace (sp4)) (TopologyByExample.StronglyConnectedSpace (sp4)) fact123 h220
  exact h216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := by
  have h222 : (CompactSpace (sp4)) → (TopologicalSpace.MetrizableSpace (sp4)) → (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2 h3
    let : CompactSpace (sp4) := h1
    let : TopologicalSpace.MetrizableSpace (sp4) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp4))
  have h221 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := propLogic10 (CompactSpace (sp4)) (DiscreteTopology (sp4)) (TopologicalSpace.MetrizableSpace (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact121 fact101 fact113 h222
  exact h221
private theorem fact126 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  have h225 : ∃ a b : TopologyByExample.Spaces.Incidence.periodic.G, a * b ≠ b * a := TopologyByExample.Spaces.Incidence.periodic_noncomm
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    let h_nonabelian := h225
    exact (TopologyByExample.Spaces.Incidence.Model.noncomm M h_nonabelian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h226 : (TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.RigidSpace (sp0) := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp0))
  have h223 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic11 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.RigidSpace (sp0)) fact126 h226
  exact h223
private theorem fact128 : TopologyByExample.UniquelyHomogeneousSpace (sp0) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : TopologyByExample.HomogeneousSpace (sp0) := by
  have h230 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.HomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp0))
  have h228 : TopologyByExample.HomogeneousSpace (sp0) := propLogic0 (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact128 h230
  exact h228
private theorem fact130 : ¬(Finite (sp0)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h232 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp0) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (sp0))
  have h227 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic8 (Finite (sp0)) (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact129 fact130 h232
  exact h227
private theorem fact132 : Countable (sp0) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : TopologyByExample.CountableHomeomorphismGroup (sp0) := by
  have h235 : (Countable (sp0)) → (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : Countable (sp0) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp0))
  have h233 : TopologyByExample.CountableHomeomorphismGroup (sp0) := propLogic16 (Countable (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact132 fact128 h235
  exact h233
private theorem fact134 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  have h237 : ∀ g : TopologyByExample.Spaces.Incidence.periodic.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := TopologyByExample.Spaces.Incidence.periodic_order
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    let h_torsion := h237
    exact (TopologyByExample.Spaces.Incidence.torsion M.sharp h_torsion))
private theorem fact135 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h240 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp0))
  have h239 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic8 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact128 fact126 h240
  exact h239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h242 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp0))
  have h241 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic11 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) fact136 h242
  exact h241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h244 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp0))
  have h243 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic0 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact129 h244
  exact h243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : TopologyByExample.OpenOrbitsSpace (sp0) := by
  have h246 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h245 : TopologyByExample.OpenOrbitsSpace (sp0) := propLogic1 (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact129 h246
  exact h245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(Subsingleton (sp0)) := by
  have h249 : (Subsingleton (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : Subsingleton (sp0) := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp0))
  have h248 : ¬(Subsingleton (sp0)) := propLogic11 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (Subsingleton (sp0)) fact126 h249
  exact h248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) := by
  have h250 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (Subsingleton (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp0))
  have h247 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) := propLogic45 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (Subsingleton (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact128 fact140 h250
  exact h247
private theorem fact142 : T1Space (sp0) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : T0Space (sp0) := by
  have h254 : (T1Space (sp0)) → (T0Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : T1Space (sp0) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp0))
  have h252 : T0Space (sp0) := propLogic0 (T0Space (sp0)) (T1Space (sp0)) fact142 h254
  exact h252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(DiscreteTopology (sp0)) := by
  have h256 : (DiscreteTopology (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : DiscreteTopology (sp0) := h1
    let : TopologyByExample.TorsionHomeomorphismGroup (sp0) := h2
    exact («conditional_rule.discrete-torsion-homeo-implies-finite» (X := X) : Finite (sp0))
  have h255 : ¬(DiscreteTopology (sp0)) := propLogic5 (DiscreteTopology (sp0)) (Finite (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (sp0)) fact134 fact130 h256
  exact h255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h257 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) → (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (T0Space (sp0)) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h2
    let : T0Space (sp0) := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology (sp0))
  have h251 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic136 (DiscreteTopology (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) (T0Space (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact128 fact143 fact144 h257
  exact h251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h259 : (Countable (sp0)) → (¬(DiscreteTopology (sp0))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0))) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : Countable (sp0) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)))
  have h258 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic81 (Countable (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp0)) fact132 fact144 h259
  exact h258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h261 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp0))
  have h260 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (TopologyByExample.BihomogeneousSpace (sp0)) fact136 h261
  exact h260
private theorem fact148 : TopologicalSpace.NoetherianSpace (sp0) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(TopologyByExample.KCSpace (sp0)) := by
  have h265 : (TopologicalSpace.NoetherianSpace (sp0)) → (TopologyByExample.KCSpace (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp0) := h1
    let : TopologyByExample.KCSpace (sp0) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (sp0))
  have h263 : ¬(TopologyByExample.KCSpace (sp0)) := propLogic8 (Finite (sp0)) (TopologyByExample.KCSpace (sp0)) (TopologicalSpace.NoetherianSpace (sp0)) fact148 fact130 h265
  exact h263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(T2Space (sp0)) := by
  have h266 : (T2Space (sp0)) → (TopologyByExample.KCSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : T2Space (sp0) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (sp0))
  have h262 : ¬(T2Space (sp0)) := propLogic11 (TopologyByExample.KCSpace (sp0)) (T2Space (sp0)) fact149 h266
  exact h262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : CompactSpace (sp0) := by
  have h268 : (TopologicalSpace.NoetherianSpace (sp0)) → (CompactSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp0) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp0))
  have h267 : CompactSpace (sp0) := propLogic0 (CompactSpace (sp0)) (TopologicalSpace.NoetherianSpace (sp0)) fact148 h268
  exact h267
private theorem fact152 : PreirreducibleSpace (sp0) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : TopologyByExample.StronglyConnectedSpace (sp0) := by
  have h272 : (PreirreducibleSpace (sp0)) → (TopologyByExample.StronglyConnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : PreirreducibleSpace (sp0) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp0))
  have h270 : TopologyByExample.StronglyConnectedSpace (sp0) := propLogic1 (PreirreducibleSpace (sp0)) (TopologyByExample.StronglyConnectedSpace (sp0)) fact152 h272
  exact h270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : PreconnectedSpace (sp0) := by
  have h273 : (TopologyByExample.StronglyConnectedSpace (sp0)) → (PreconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp0) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp0))
  have h269 : PreconnectedSpace (sp0) := propLogic0 (PreconnectedSpace (sp0)) (TopologyByExample.StronglyConnectedSpace (sp0)) fact153 h273
  exact h269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h275 : (CompactSpace (sp0)) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : CompactSpace (sp0) := h1
    let : TopologicalSpace.MetrizableSpace (sp0) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp0))
  have h274 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic10 (CompactSpace (sp0)) (DiscreteTopology (sp0)) (TopologicalSpace.MetrizableSpace (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact151 fact128 fact144 h275
  exact h274
-- 11111111111111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (TopologyByExample.RigidSpace Unit) ∧ (TopologyByExample.FiniteHomeomorphismGroup Unit) ∧ (TopologyByExample.CountableHomeomorphismGroup Unit) ∧ (TopologyByExample.AbelianHomeomorphismGroup Unit) ∧ (TopologyByExample.TorsionHomeomorphismGroup Unit) ∧ (TopologyByExample.CompactOpenHomeoGroup Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Unit) ∧ (TopologyByExample.UniquelyHomogeneousSpace Unit) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (T1Space Unit) ∧ (T2Space Unit) ∧ (CompactSpace Unit) ∧ (PreconnectedSpace Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (DiscreteTopology Unit) ∧ (Finite Unit) := ⟨Shared03.fact30, Shared03.fact42, Shared03.fact39, Shared03.fact31, Shared03.fact54, Shared03.fact35, fact2, fact1, fact3, fact4, Shared03.fact43, Shared03.fact46, Shared03.fact44, Shared03.fact50, Shared03.fact38, fact0, Shared03.fact53, Shared03.fact52, Shared03.fact34, fact5, Shared03.fact45, Shared03.fact37, Shared03.fact41⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (Unit) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared03.fact30) (dec_true Shared03.fact42) (dec_true Shared03.fact39) (dec_true Shared03.fact31) (dec_true Shared03.fact54) (dec_true Shared03.fact35) (dec_true fact2) (dec_true fact1) (dec_true fact3) (dec_true fact4) (dec_true Shared03.fact43) (dec_true Shared03.fact46) (dec_true Shared03.fact44) (dec_true Shared03.fact50) (dec_true Shared03.fact38) (dec_true fact0) (dec_true Shared03.fact53) (dec_true Shared03.fact52) (dec_true Shared03.fact34) (dec_true fact5) (dec_true Shared03.fact45) (dec_true Shared03.fact37) (dec_true Shared03.fact41)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, Shared03.fact51, realises56⟩
-- 00110110011100001011000: incidence-abelian-nontorsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) := ⟨fact8, fact7, fact11, fact12, fact6, fact13, fact14, fact15, fact16, fact10, fact17, fact18, fact21, fact25, fact26, fact27, fact22, fact31, fact29, fact34, fact35, fact24, fact19⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic) = (fun i ↦ (855660 : Nat).testBit i.val) :=
  Core.mk_realises 855660 (dec_false fact8) (dec_false fact7) (dec_true fact11) (dec_true fact12) (dec_false fact6) (dec_true fact13) (dec_true fact14) (dec_false fact15) (dec_false fact16) (dec_true fact10) (dec_true fact17) (dec_true fact18) (dec_false fact21) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact22) (dec_false fact31) (dec_true fact29) (dec_true fact34) (dec_false fact35) (dec_false fact24) (dec_false fact19)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855660 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic), inferInstance, fact23, realises79⟩
-- 00111110011100001011000: incidence-abelian-torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) := ⟨fact40, fact41, fact43, fact44, fact45, fact46, fact37, fact47, fact48, fact36, fact49, fact50, fact51, fact55, fact56, fact57, fact52, fact61, fact59, fact64, fact65, fact54, fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary) = (fun i ↦ (855676 : Nat).testBit i.val) :=
  Core.mk_realises 855676 (dec_false fact40) (dec_false fact41) (dec_true fact43) (dec_true fact44) (dec_true fact45) (dec_true fact46) (dec_true fact37) (dec_false fact47) (dec_false fact48) (dec_true fact36) (dec_true fact49) (dec_true fact50) (dec_false fact51) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact52) (dec_false fact61) (dec_true fact59) (dec_true fact64) (dec_false fact65) (dec_false fact54) (dec_false fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855676 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary), inferInstance, fact53, realises80⟩
-- 00111111011100001011000: incidence-boolean
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) := ⟨fact70, fact71, fact74, fact75, fact76, fact77, fact67, fact66, fact81, fact73, fact82, fact83, fact84, fact85, fact86, fact90, fact78, fact89, fact91, fact94, fact95, fact80, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean) = (fun i ↦ (855804 : Nat).testBit i.val) :=
  Core.mk_realises 855804 (dec_false fact70) (dec_false fact71) (dec_true fact74) (dec_true fact75) (dec_true fact76) (dec_true fact77) (dec_true fact67) (dec_true fact66) (dec_false fact81) (dec_true fact73) (dec_true fact82) (dec_true fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact90) (dec_true fact78) (dec_false fact89) (dec_true fact91) (dec_true fact94) (dec_false fact95) (dec_false fact80) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855804 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean), inferInstance, fact79, realises81⟩
-- 00100110011100001011000: incidence-nonabelian-nontorsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := ⟨fact97, fact99, fact102, fact96, fact98, fact103, fact104, fact105, fact106, fact101, fact107, fact108, fact110, fact114, fact115, fact116, fact111, fact120, fact121, fact124, fact125, fact113, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) = (fun i ↦ (855652 : Nat).testBit i.val) :=
  Core.mk_realises 855652 (dec_false fact97) (dec_false fact99) (dec_true fact102) (dec_false fact96) (dec_false fact98) (dec_true fact103) (dec_true fact104) (dec_false fact105) (dec_false fact106) (dec_true fact101) (dec_true fact107) (dec_true fact108) (dec_false fact110) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_true fact111) (dec_false fact120) (dec_true fact121) (dec_true fact124) (dec_false fact125) (dec_false fact113) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855652 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed), inferInstance, fact112, realises82⟩
-- 00101110011100001011000: incidence-nonabelian-torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) := ⟨fact127, fact131, fact133, fact126, fact134, fact135, fact129, fact136, fact137, fact128, fact138, fact139, fact141, fact145, fact146, fact147, fact142, fact150, fact151, fact154, fact155, fact144, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) = (fun i ↦ (855668 : Nat).testBit i.val) :=
  Core.mk_realises 855668 (dec_false fact127) (dec_false fact131) (dec_true fact133) (dec_false fact126) (dec_true fact134) (dec_true fact135) (dec_true fact129) (dec_false fact136) (dec_false fact137) (dec_true fact128) (dec_true fact138) (dec_true fact139) (dec_false fact141) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact142) (dec_false fact150) (dec_true fact151) (dec_true fact154) (dec_false fact155) (dec_false fact144) (dec_false fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855668 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic), inferInstance, fact143, realises83⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
