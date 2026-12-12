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
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact3 : Finite Bool :=
  have h5 : Finite Bool := inferInstance
  let : Finite Bool := h5
  (by
    let X := Bool
    let h_finite := h5
    exact (inferInstance))
theorem fact4 : CompactSpace Bool :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact5 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact6 : TopologyByExample.CompactOpenHomeoGroup Bool :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Bool)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact8 : ¬(Subsingleton Bool) :=
  have h14 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h14
  (by
    let X := Bool
    let h_nontrivial := h14
    exact (not_subsingleton X))
theorem fact9 : ¬(PreconnectedSpace Bool) :=
  propLogic9 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact10 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact11 : TopologyByExample.FiniteHomeomorphismGroup Bool :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Bool)))
theorem fact12 : TopologyByExample.CountableHomeomorphismGroup Bool :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Bool)))
theorem fact13 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact14 : TopologyByExample.FinitelyManyOrbitsSpace Bool :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Bool)))
theorem fact15 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic4 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact16 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact17 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact18 : TopologyByExample.StronglyLocallyHomogeneousSpace Bool :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (Bool)))
theorem fact19 : TopologyByExample.OpenOrbitsSpace Bool :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Bool)))
theorem fact20 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic34 _ _ _ fact15 fact1 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact21 : TopologyByExample.ScatteredSpace Bool :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact22 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact23 : TopologicalSpace.SeparableSpace Bool :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact24 : T0Space Bool :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact25 : T2Space Bool :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact26 : T1Space Bool :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact27 : TopologyByExample.TorsionHomeomorphismGroup Bool :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Bool)))
theorem fact28 : TotallyDisconnectedSpace Bool :=
  propLogic23 _ _ _ _ fact4 fact13 fact10 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact29 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact30 : Finite TopologyByExample.FourPointCrown := inferInstance
theorem fact31 : CompactSpace TopologyByExample.FourPointCrown :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FourPointCrown)))
theorem fact32 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FourPointCrown)))
theorem fact33 : PreconnectedSpace TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.preconnectedSpace
theorem fact34 : Countable TopologyByExample.FourPointCrown :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.FourPointCrown)))
theorem fact35 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.FourPointCrown)))
theorem fact36 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.FourPointCrown)))
theorem fact37 : ¬(T1Space TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_t1Space
theorem fact38 : ¬(T2Space TopologyByExample.FourPointCrown) :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact39 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown) :=
  propLogic12 _ _ fact38 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem fact40 : ¬(DiscreteTopology TopologyByExample.FourPointCrown) :=
  propLogic12 _ _ fact39 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FourPointCrown)))
theorem fact41 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)))
theorem fact42 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_hfpp
theorem fact43 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.FourPointCrown)))
theorem fact44 : T0Space TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.t0Space
theorem fact45 : ¬(R0Space TopologyByExample.FourPointCrown) :=
  propLogic31 _ _ _ fact44 fact37 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact46 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown) :=
  propLogic35 _ _ _ fact43 fact45 (fun _ _ ↦ «conditional_rule.open-orbits-torsion-implies-r0» (X := (TopologyByExample.FourPointCrown)))
theorem fact47 : ¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_rigid
theorem fact48 : TopologyByExample.ScatteredSpace TopologyByExample.FourPointCrown :=
  propLogic0 _ _ _ fact30 fact44 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.FourPointCrown)))
theorem fact49 : SecondCountableTopology TopologyByExample.FourPointCrown :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FourPointCrown)))
theorem fact50 : ¬(TotallySeparatedSpace TopologyByExample.FourPointCrown) :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem fact51 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact52 : ¬(Finite ℕ) :=
  have h88 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h88
  (by
    let X := ℕ
    let h_infinite := h88
    exact (Infinite.not_finite))
theorem fact53 : ¬(CompactSpace ℕ) :=
  propLogic9 _ _ _ fact51 fact52 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact54 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic21 _ _ fact53 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact55 : Countable ℕ :=
  have h93 : Countable ℕ := inferInstance
  let : Countable ℕ := h93
  (by
    let X := ℕ
    let h_countable := h93
    exact (inferInstance))
theorem fact56 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic36 _ _ _ _ _ _ _ _ fact51 fact55 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact57 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact58 : T2Space ℕ :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact59 : WeaklyLocallyCompactSpace ℕ :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact60 : RegularSpace (OnePoint ℕ) :=
  propLogic37 _ _ _ _ fact58 fact59 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact61 : T2Space (OnePoint ℕ) :=
  propLogic38 _ _ _ fact58 fact59 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact62 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic1 _ _ fact56 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
theorem fact63 : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic39 _ _ _ _ fact60 fact61 fact62 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint ℕ)))
theorem fact64 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact65 : T0Space ℕ :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact66 : T0Space (OnePoint ℕ) :=
  propLogic40 _ _ fact65 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact67 : T1Space ℕ :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact68 : T1Space (OnePoint ℕ) :=
  propLogic40 _ _ fact67 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact69 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact70 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem fact71 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact72 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact73 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidDendrite :=
  propLogic0 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RigidDendrite)))
theorem fact74 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact75 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
theorem fact76 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact77 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact78 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact79 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h127 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h126 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic11 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact77 fact78 h127
  exact h126
theorem fact80 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogic16 _ _ _ _ fact71 fact72 fact79 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact81 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact82 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic41 _ _ _ _ fact81 fact70 fact80 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem fact83 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem fact84 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite)))
theorem fact85 : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogic12 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact86 : T1Space TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact87 : ¬(Finite TopologyByExample.RigidDendrite) :=
  propLogic35 _ _ _ fact86 fact79 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact88 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidDendrite) :=
  propLogic33 _ _ _ fact84 fact80 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem fact89 : ¬(Subsingleton TopologyByExample.RigidDendrite) :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact90 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite) :=
  propLogic16 _ _ _ _ fact76 fact86 fact89 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
theorem fact91 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidDendrite)))
theorem fact92 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact93 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidDendrite) :=
  propLogic42 _ _ _ _ fact83 fact86 fact85 (fun _ _ _ ↦ «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact94 : T0Space TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem fact95 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidDendrite)))
theorem fact96 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic29 _ _ _ fact76 fact85 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact97 : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
theorem fact98 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic15 _ _ fact71 fact71 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact99 : TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic15 _ _ fact92 fact92 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact100 : SecondCountableTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic15 _ _ fact77 fact77 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact101 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic15 _ _ fact81 fact81 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact102 : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic15 _ _ fact94 fact94 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact103 : T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic15 _ _ fact86 fact86 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact104 : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic15 _ _ fact72 fact72 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared03
