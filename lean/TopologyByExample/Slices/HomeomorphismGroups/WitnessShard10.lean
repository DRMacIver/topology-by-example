/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CardinalitySpaceCoverage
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
public import TopologyByExample.Theorems.RightOrderTopologies
import TopologyByExample.Theorems.RightRayArcs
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
Generated witness proof shard 10 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
private theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_torsion
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℝ)))
private theorem fact4 : TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ) := TopologyByExample.HomeoGroups.rightOrderReal_slh
private theorem fact5 : TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℝ)))
private theorem fact6 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
private theorem fact7 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
private theorem fact8 : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
private theorem fact9 : TopologyByExample.HomogeneousSpace (Topology.WithUpper ℝ) :=
  propLogic22 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact10 : ¬(Countable (Topology.WithUpper ℝ)) := TopologyByExample.CardinalitySpaceCoverage.rightOrderReals_not_countable
private theorem fact11 : ¬(TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic18 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (Topology.WithUpper ℝ)))
private theorem fact12 : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
private theorem fact13 : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
private theorem fact14 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic34 _ _ _ _ fact4 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_bihomogeneous
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogic89 _ _ _ _ fact4 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Topology.WithUpper ℝ)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_hfpp
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_cdh
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℝ)) :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact22 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact23 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact22 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℝ)))
private theorem fact24 : ∀ s : Set (Topology.WithUpper ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (Topology.WithUpper ℝ)))
private theorem fact25 : ¬(CountablyCompactSpace (Topology.WithUpper ℝ)) :=
  have h35 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h35
  have h36 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h35
    exact (inferInstance))
  let : Nonempty ℝ := h36
  have h37 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h37
  have h38 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h39 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h35
    let h_nonempty := h36
    let h_no_bot := h37
    let h_embeds_in_reals := h38
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h35
    let h_nonempty := h36
    let h_no_bot := h37
    let h_embeds_in_reals := h38
    let h_countable_coinitial := h39
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
private theorem fact26 : ¬(T1Space (Topology.WithUpper ℝ)) :=
  propLogic121 _ _ _ fact24 fact25 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
private theorem fact27 : PreirreducibleSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact22 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℝ)))
private theorem fact28 : ¬(Subsingleton (Topology.WithUpper ℝ)) :=
  have h45 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h45
  (by
    let X := ℝ
    let h_nontrivial := h45
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact29 : ¬(T2Space (Topology.WithUpper ℝ)) :=
  propLogic28 _ _ _ fact27 fact28 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℝ)))
private theorem fact30 : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogic3 _ _ fact25 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
private theorem fact31 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℝ)))
private theorem fact32 : ¬(Finite (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Topology.WithUpper ℝ)))
private theorem fact33 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
private theorem fact34 : ¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact35 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic109 _ _ fact34 («conditional_rule.closed-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact36 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_torsion
private theorem fact37 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers) :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact38 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic109 _ _ fact37 («conditional_rule.closed-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact39 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.countableHomeo
private theorem fact40 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic16 _ _ fact39 («conditional_rule.closed-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact41 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.abelian
private theorem fact42 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  propLogic16 _ _ fact41 («conditional_rule.closed-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact43 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic109 _ _ fact36 («conditional_rule.closed-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact44 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic109 _ _ fact33 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition45 : Nonempty TopologyByExample.RightOrderIntegers := by
  have h70 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  exact h70
private theorem fact46 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h71 : Nonempty TopologyByExample.RightOrderIntegers := condition45
  propLogic104 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact47 : T0Space TopologyByExample.RightOrderIntegers := inferInstance
private theorem fact48 : T0Space (sp0) :=
  propLogic16 _ _ fact47 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact49 : ¬(T1Space (sp0)) :=
  have _h77 : Nonempty TopologyByExample.RightOrderIntegers := condition45
  propLogic62 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact50 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic10 _ _ _ fact48 fact49 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact51 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact52 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact53 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
private theorem fact54 : TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact55 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact56 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic16 _ _ fact55 («conditional_rule.closed-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact57 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h91 : Nonempty TopologyByExample.RightOrderIntegers := condition45
  propLogic105 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact58 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic106 _ («conditional_rule.closed-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact59 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact60 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h98 : Nonempty TopologyByExample.RightOrderIntegers := condition45
  propLogic62 _ («conditional_rule.closed-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact61 : ¬(T2Space (sp0)) :=
  have _h102 : Nonempty TopologyByExample.RightOrderIntegers := condition45
  propLogic62 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact62 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic10 _ _ _ fact48 fact61 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact63 : ¬(CompactSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compact
private theorem fact64 : ¬(CompactSpace (sp0)) :=
  propLogic109 _ _ fact63 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact65 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic106 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact66 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact67 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact68 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h115 : Nonempty TopologyByExample.RightOrderIntegers := condition45
  propLogic62 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact69 : ¬(DiscreteTopology (sp0)) :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact70 : ¬(Finite TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact71 : ¬(Finite (sp0)) :=
  propLogic109 _ _ fact70 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact72 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic109 _ _ fact34 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact73 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic109 _ _ fact37 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact74 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic16 _ _ fact39 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact75 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  propLogic16 _ _ fact41 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact76 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic109 _ _ fact36 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact77 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  propLogic109 _ _ fact33 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact78 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h135 : Nonempty TopologyByExample.RightOrderIntegers := condition45
  propLogic104 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact79 : T0Space (sp1) :=
  propLogic16 _ _ fact47 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact80 : ¬(T1Space (sp1)) :=
  have _h141 : Nonempty TopologyByExample.RightOrderIntegers := condition45
  propLogic62 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact81 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic10 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact82 : ¬(DiscreteTopology (sp1)) :=
  have _h146 : Nonempty TopologyByExample.RightOrderIntegers := condition45
  propLogic62 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact83 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic122 _ _ _ _ fact75 fact79 fact82 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (sp1)))
private theorem fact84 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact85 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic16 _ _ fact55 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact86 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h154 : Nonempty TopologyByExample.RightOrderIntegers := condition45
  propLogic105 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact87 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic106 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact88 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact89 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_cdh
private theorem fact90 : TopologicalSpace.SeparableSpace TopologyByExample.RightOrderIntegers :=
  propLogic46 _ _ fact89 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RightOrderIntegers)) (h1 := h1))
private theorem fact91 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h163 : Nonempty TopologyByExample.RightOrderIntegers := condition45
  propLogic132 _ _ fact90 («conditional_rule.open-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact92 : ¬(CompletelyRegularSpace (sp1)) :=
  have _h167 : Nonempty TopologyByExample.RightOrderIntegers := condition45
  propLogic62 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact93 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact94 : ¬(T2Space (sp1)) :=
  have _h171 : Nonempty TopologyByExample.RightOrderIntegers := condition45
  propLogic62 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact95 : CompactSpace (sp1) :=
  propLogic106 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact96 : PreconnectedSpace (sp1) :=
  propLogic106 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact97 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h178 : Nonempty TopologyByExample.RightOrderIntegers := condition45
  propLogic62 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact98 : ¬(Finite (sp1)) :=
  propLogic109 _ _ fact70 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact99 : ¬(T1Space TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_t1
private theorem fact100 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic10 _ _ _ fact47 fact99 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact101 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact100 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact102 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic4 _ _ fact54 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact103 : ¬(Subsingleton TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact104 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers) :=
  propLogic100 _ _ _ fact53 fact103 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact105 : ¬(DiscreteTopology TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact106 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic122 _ _ _ _ fact41 fact47 fact105 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact107 : ¬(T2Space TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact108 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RightOrderIntegers) :=
  propLogic10 _ _ _ fact47 fact107 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact109 : PreconnectedSpace TopologyByExample.RightOrderIntegers := inferInstance
private theorem fact110 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RightOrderIntegers) :=
  propLogic3 _ _ fact107 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact111 : TopologyByExample.RigidSpace (Topology.WithUpper ℕ) := TopologyByExample.HomeoGroups.rightOrderNat_rigid
private theorem fact112 : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕ)))
private theorem fact113 : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕ)))
private theorem fact114 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕ)))
private theorem fact115 : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕ)))
private theorem fact116 : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕ)))
private theorem fact117 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h214 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h214
  (by
    let X := ℕ
    let h_nontrivial := h214
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact118 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ _ fact111 fact117 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact119 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic3 _ _ fact118 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact120 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact121 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) := TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
private theorem fact122 : ¬(DiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact123 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic122 _ _ _ _ fact114 fact120 fact122 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℕ)))
private theorem fact124 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact125 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h230 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h230
  have h231 : Countable ℕ := inferInstance
  let : Countable ℕ := h231
  have h232 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h230
    let h_countable := h231
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h230
    let h_countable := h231
    let h_countable_cofinal := h232
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition126 : Nonempty (Topology.WithUpper ℕ) := by
  have h234 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h235 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h234
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h235
  have h233 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h234
    let h_nonempty := h235
    exact (inferInstance))
  exact h233
private theorem fact127 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have _h236 : Nonempty (Topology.WithUpper ℕ) := condition126
  propLogic3 _ _ fact125 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
private theorem fact128 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ fact127 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
private theorem fact129 : ¬(Finite (Topology.WithUpper ℕ)) :=
  propLogic31 _ _ _ fact120 fact128 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper ℕ)))
private theorem fact130 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕ)) :=
  propLogic25 _ _ _ fact112 fact129 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕ)))
private theorem fact131 : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ _ fact111 fact117 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact132 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕ) :=
  propLogic123 _ _ _ fact111 fact117 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕ)) (h2 := h2))
private theorem fact133 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ fact131 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕ)))
private theorem fact134 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ _ fact132 fact117 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact135 : Countable (Topology.WithUpper ℕ) :=
  have h251 : Countable ℕ := inferInstance
  let : Countable ℕ := h251
  (by
    let X := ℕ
    let h_countable := h251
    exact (TopologyByExample.RightOrderTopologies.countable))
private theorem fact136 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact137 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact138 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic121 _ _ _ fact137 fact122 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℕ)))
private theorem fact139 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic19 _ _ _ fact135 fact138 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper ℕ)))
private theorem fact140 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
private theorem fact141 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic28 _ _ _ fact140 fact117 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact142 : CompactSpace (Topology.WithUpper ℕ) :=
  have h263 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h263
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
private theorem fact143 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
private theorem fact144 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact145 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact146 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕ)) :=
  propLogic3 _ _ fact141 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕ)))
-- 00000010001101000001000: right-order-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(TopologyByExample.RigidSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ))) ∧ (TopologyByExample.HomogeneousSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℝ))) ∧ (¬(T1Space (Topology.WithUpper ℝ))) ∧ (¬(T2Space (Topology.WithUpper ℝ))) ∧ (¬(CompactSpace (Topology.WithUpper ℝ))) ∧ (PreconnectedSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℝ))) ∧ (¬(Finite (Topology.WithUpper ℝ))) := ⟨fact1, fact3, fact11, fact14, fact2, fact0, fact9, fact15, fact16, fact17, fact18, fact5, fact19, fact4, fact20, fact21, fact26, fact29, fact30, fact8, fact31, fact13, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow (Topology.WithUpper ℝ) = (fun i ↦ (535616 : Nat).testBit i.val) :=
  Core.mk_realises 535616 (dec_false fact1) (dec_false fact3) (dec_false fact11) (dec_false fact14) (dec_false fact2) (dec_false fact0) (dec_true fact9) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_true fact5) (dec_false fact19) (dec_true fact4) (dec_false fact20) (dec_false fact21) (dec_false fact26) (dec_false fact29) (dec_false fact30) (dec_true fact8) (dec_false fact31) (dec_false fact13) (dec_false fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (535616 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℝ), inferInstance, fact12, realises2⟩
-- 00110000001010000001000: closed-extension(right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) := ⟨fact35, fact38, fact40, fact42, fact43, fact44, fact46, fact50, fact51, fact52, fact56, fact57, fact58, fact59, fact60, fact62, fact49, fact61, fact64, fact66, fact67, fact69, fact71⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (529420 : Nat).testBit i.val) :=
  Core.mk_realises 529420 (dec_false fact35) (dec_false fact38) (dec_true fact40) (dec_true fact42) (dec_false fact43) (dec_false fact44) (dec_false fact46) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_true fact56) (dec_false fact57) (dec_true fact58) (dec_false fact59) (dec_false fact60) (dec_false fact62) (dec_false fact49) (dec_false fact61) (dec_false fact64) (dec_true fact66) (dec_false fact67) (dec_false fact69) (dec_false fact71)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529420 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)), inferInstance, fact48, realises30⟩
-- 00110000001010000011000: open-extension(right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) := ⟨fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact81, fact83, fact84, fact85, fact86, fact87, fact88, fact91, fact93, fact80, fact94, fact95, fact96, fact97, fact82, fact98⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (791564 : Nat).testBit i.val) :=
  Core.mk_realises 791564 (dec_false fact72) (dec_false fact73) (dec_true fact74) (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact81) (dec_false fact83) (dec_false fact84) (dec_true fact85) (dec_false fact86) (dec_true fact87) (dec_false fact88) (dec_false fact91) (dec_false fact93) (dec_false fact80) (dec_false fact94) (dec_true fact95) (dec_true fact96) (dec_false fact97) (dec_false fact82) (dec_false fact98)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791564 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)), inferInstance, fact79, realises31⟩
-- 00110010011100000001000: right-order-integers
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RightOrderIntegers)) ∧ (¬(T1Space TopologyByExample.RightOrderIntegers)) ∧ (¬(T2Space TopologyByExample.RightOrderIntegers)) ∧ (¬(CompactSpace TopologyByExample.RightOrderIntegers)) ∧ (PreconnectedSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(DiscreteTopology TopologyByExample.RightOrderIntegers)) ∧ (¬(Finite TopologyByExample.RightOrderIntegers)) := ⟨fact34, fact37, fact39, fact41, fact36, fact33, fact54, fact100, fact101, fact53, fact55, fact102, fact104, fact106, fact89, fact108, fact99, fact107, fact63, fact109, fact110, fact105, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (TopologyByExample.RightOrderIntegers) = (fun i ↦ (527948 : Nat).testBit i.val) :=
  Core.mk_realises 527948 (dec_false fact34) (dec_false fact37) (dec_true fact39) (dec_true fact41) (dec_false fact36) (dec_false fact33) (dec_true fact54) (dec_false fact100) (dec_false fact101) (dec_true fact53) (dec_true fact55) (dec_true fact102) (dec_false fact104) (dec_false fact106) (dec_false fact89) (dec_false fact108) (dec_false fact99) (dec_false fact107) (dec_false fact63) (dec_true fact109) (dec_false fact110) (dec_false fact105) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527948 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RightOrderIntegers), inferInstance, fact47, realises32⟩
-- 11111100000010000011000: right-order-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ))) ∧ (¬(T1Space (Topology.WithUpper ℕ))) ∧ (¬(T2Space (Topology.WithUpper ℕ))) ∧ (CompactSpace (Topology.WithUpper ℕ)) ∧ (PreconnectedSpace (Topology.WithUpper ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕ))) ∧ (¬(Finite (Topology.WithUpper ℕ))) := ⟨fact111, fact112, fact113, fact114, fact115, fact116, fact118, fact119, fact123, fact124, fact130, fact131, fact132, fact133, fact121, fact134, fact139, fact141, fact142, fact145, fact146, fact122, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (Topology.WithUpper ℕ) = (fun i ↦ (790591 : Nat).testBit i.val) :=
  Core.mk_realises 790591 (dec_true fact111) (dec_true fact112) (dec_true fact113) (dec_true fact114) (dec_true fact115) (dec_true fact116) (dec_false fact118) (dec_false fact119) (dec_false fact123) (dec_false fact124) (dec_false fact130) (dec_false fact131) (dec_true fact132) (dec_false fact133) (dec_false fact121) (dec_false fact134) (dec_false fact139) (dec_false fact141) (dec_true fact142) (dec_true fact145) (dec_false fact146) (dec_false fact122) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790591 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕ), inferInstance, fact120, realises49⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
