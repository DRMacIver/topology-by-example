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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CountableCofinalityTopology
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Sierpinski
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClopenExamples
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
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
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PointGames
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
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.RightRayArcs
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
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
import TopologyByExample.Theorems.UpperMetacompactness
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
public import TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals
/-!
Generated shared intermediate witness facts (shard 01).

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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared01
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
theorem fact0 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
theorem fact1 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact2 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact3 : T0Space ℕ :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact4 : T0Space (ℕ → ℕ) :=
  propLogic33 _ _ fact3 («conditional_rule.countable-power-t0» (X := (ℕ)))
theorem fact5 : ¬(Finite ℕ) :=
  have h12 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h12
  (by
    let X := ℕ
    let h_infinite := h12
    exact (Infinite.not_finite))
theorem fact6 : ¬(Subsingleton ℕ) :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact7 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic34 _ _ fact6 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact8 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic20 _ _ _ _ fact0 fact4 fact7 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → ℕ)))
theorem fact9 : ¬(CompactSpace ℕ) :=
  propLogic13 _ _ _ fact1 fact5 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact10 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic35 _ _ fact9 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact11 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
theorem fact12 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact13 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic33 _ _ fact12 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact14 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact15 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact16 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic33 _ _ fact15 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact17 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact18 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic33 _ _ fact17 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact19 : ¬(Finite (ℕ → ℕ)) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact20 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic36 _ _ _ _ _ fact13 fact16 fact18 fact19 (fun _ _ _ _ ↦ «conditional_rule.zero-dimensional-polish-countable-homeo-implies-finite» (X := (ℕ → ℕ)))
theorem fact21 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_torsion
theorem fact22 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → ℕ)))
theorem fact23 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact24 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact25 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic0 _ _ fact24 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact26 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
theorem fact27 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact26 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → ℕ)))
theorem fact28 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic18 _ _ _ fact1 fact6 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact29 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ)) :=
  propLogic24 _ _ fact28 («conditional_rule.countable-power-hfpp-reflects» (X := (ℕ)))
theorem fact30 : ¬(PreconnectedSpace ℕ) :=
  propLogic13 _ _ _ fact1 fact6 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact31 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic37 _ _ _ fact30 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact32 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact33 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic33 _ _ fact32 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact34 : TopologyByExample.OpenOrbitsSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → ℕ)))
theorem fact35 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact36 : Countable ℕ :=
  have h65 : Countable ℕ := inferInstance
  let : Countable ℕ := h65
  (by
    let X := ℕ
    let h_countable := h65
    exact (inferInstance))
theorem fact37 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact38 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic33 _ _ fact37 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact39 : T2Space ℕ :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact40 : T1Space ℕ :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact41 : T1Space (ℕ → ℕ) :=
  propLogic33 _ _ fact40 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact42 : T2Space (ℕ → ℕ) :=
  propLogic33 _ _ fact39 («conditional_rule.countable-power-t2» (X := (ℕ)))
theorem fact43 : TotallySeparatedSpace ℕ :=
  propLogic7 _ _ _ fact17 fact3 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact44 : TotallyDisconnectedSpace ℕ :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact45 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic33 _ _ fact44 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact46 : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
theorem fact47 : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact48 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h85 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h84 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic0 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) fact47 h85
    exact h84
theorem fact49 : T1Space TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact50 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
theorem fact51 : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.finite-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact52 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic5 _ _ _ _ fact46 fact49 fact51 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact53 : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
theorem fact54 : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact55 : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic38 _ _ _ _ fact54 fact48 fact46 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact56 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
theorem fact57 : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact58 : ¬(IndiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact59 : ¬(PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ _ fact55 fact58 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact60 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h102 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h101 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic39 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact53 fact47 fact50 h102
  exact h101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact61 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h103 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h100 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic40 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact47 fact60 h103
  exact h100
theorem fact62 : WeaklyLocallyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact63 : RegularSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic14 _ _ _ fact48 fact62 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact64 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic5 _ _ _ _ fact63 fact46 fact51 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact65 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_finiteRank
theorem fact66 : ¬(DiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact67 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 _ _ _ _ fact46 fact49 fact51 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact68 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact69 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 _ _ _ _ fact46 fact49 fact66 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact70 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic4 _ _ fact61 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact71 : T0Space TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact72 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic12 _ _ _ _ fact63 fact46 fact51 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact73 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact74 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact75 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact76 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact77 : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact78 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic5 _ _ _ _ fact73 fact75 fact77 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact79 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic41 _ _ fact78 («conditional_rule.one-point-compactification-abelian-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact80 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic42 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact81 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact82 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic27 _ _ _ fact74 fact81 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact83 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CompactFranklinRajagopalan :=
  propLogic9 _ _ _ fact80 fact82 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact84 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic14 _ _ _ fact74 fact81 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact85 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic5 _ _ _ _ fact84 fact73 fact77 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact86 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic41 _ _ fact85 («conditional_rule.one-point-compactification-countable-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact87 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact88 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact87 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact89 : ∀ s : Set TopologyByExample.FranklinRajagopalan, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact90 : ∀ s : Set TopologyByExample.FranklinRajagopalan, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  propLogic1 _ _ fact89 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.FranklinRajagopalan)) (h1 := h1))
theorem fact91 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic23 _ _ _ fact88 fact76 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact92 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ _ fact90 fact91 (fun _ h2 ↦ «conditional_rule.finite-cantor-bendixson-rank-countable-extent-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (h2 := h2))
theorem fact93 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic43 _ _ fact92 («conditional_rule.one-point-compactification-finite-cantor-bendixson-rank» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact94 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic8 _ _ _ _ fact73 fact75 fact77 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact95 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic41 _ _ fact94 («conditional_rule.one-point-compactification-finite-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact96 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic26 _ _ fact73 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact97 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic10 _ _ _ fact96 fact93 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact98 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact99 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic41 _ _ fact98 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact100 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact101 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact102 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic26 _ _ fact101 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact103 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact104 : T0Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic26 _ _ fact103 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact105 : T1Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic26 _ _ fact75 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact106 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic12 _ _ _ _ fact84 fact73 fact77 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact107 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic41 _ _ fact106 («conditional_rule.one-point-compactification-torsion-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact108 : TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic44 _ _ _ fact96 fact105 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact109 : TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.scatteredSpace
theorem fact110 : T2Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
theorem fact111 : T1Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic1 _ _ fact110 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact112 : ¬(WeaklyLocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) := TopologyByExample.OpenProblemFrontierSpaces.countableCofinalityOrdinals_not_wlc
theorem fact113 : ¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact114 : ¬(Finite TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic4 _ _ fact113 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact115 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic5 _ _ _ _ fact109 fact111 fact114 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact116 : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.countableCofinality_zeroDimensional
theorem fact117 : CompletelyRegularSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic1 _ _ fact116 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact118 : RegularSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact119 : FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.firstCountableTopology
theorem fact120 : FrechetUrysohnSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact121 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic45 _ _ _ _ _ fact109 fact118 fact120 fact112 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact122 : SeqCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
theorem fact123 : CountablyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact124 : ∀ s : Set TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic0 _ _ fact123 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact125 : ∀ s : Set TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  propLogic1 _ _ fact124 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) (h1 := h1))
theorem fact126 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic5 _ _ _ _ fact118 fact109 fact114 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact127 : ¬(DiscreteTopology TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact128 : ¬(LindelofSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic23 _ _ _ fact123 fact113 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact129 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic29 _ _ _ fact125 fact128 (fun _ h2 ↦ «conditional_rule.finite-cantor-bendixson-rank-countable-extent-implies-lindelof» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) (h2 := h2))
theorem fact130 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic8 _ _ _ _ fact109 fact111 fact114 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact131 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic10 _ _ _ fact109 fact129 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact132 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic10 _ _ _ fact109 fact127 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact133 : ¬(TopologyByExample.RigidSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic8 _ _ _ _ fact109 fact111 fact127 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact134 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic4 _ _ fact132 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact135 : T0Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact136 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic12 _ _ _ _ fact118 fact109 fact114 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact137 : TotallyDisconnectedSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic44 _ _ _ fact109 fact111 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact138 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact139 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact140 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact141 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact142 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact143 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact144 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact143 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact145 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact146 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic5 _ _ _ _ fact138 fact142 fact145 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact147 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
theorem fact148 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact149 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FortTwoToC.Space :=
  propLogic9 _ _ _ fact148 fact141 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact150 : TopologyByExample.EmbedsInWGroup TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.corson-compact-implies-embeds-in-w-group» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact151 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact152 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact143 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact153 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic22 _ _ _ fact147 fact152 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact154 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact155 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic17 _ _ _ fact154 fact152 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact156 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ fact147 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact157 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic17 _ _ _ fact138 fact152 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact158 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact155 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact159 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact160 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic22 _ _ _ fact148 fact157 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact161 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ fact147 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact162 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact163 : ¬(TopologyByExample.RigidSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic46 _ _ _ fact154 fact145 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact164 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact153 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact165 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact161 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact166 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact167 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic12 _ _ _ _ fact162 fact138 fact145 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact168 : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space :=
  propLogic44 _ _ _ fact138 fact142 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact169 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact170 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact171 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact172 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact173 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact174 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact173 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact175 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic14 _ _ _ fact172 fact174 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact176 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact177 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact178 : ¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_countableHomeo
theorem fact179 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact180 : ¬(Finite (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact171 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact181 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact178 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact182 : TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_finitelyManyOrbits
theorem fact183 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact184 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic14 _ _ _ fact183 fact174 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact185 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact169 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact186 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact187 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact188 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact187 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact189 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact190 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_torsion
theorem fact191 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact192 : TopologyByExample.AbelianHomeomorphismGroup Unit :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Unit)))
theorem fact193 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact194 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact195 : CompactSpace Unit :=
  propLogic47 _ _ _ fact193 fact194 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact196 : TopologyByExample.CompactOpenHomeoGroup Unit :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Unit)))
theorem fact197 : Subsingleton Unit := inferInstance
theorem fact198 : DiscreteTopology Unit :=
  propLogic1 _ _ fact197 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact199 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic1 _ _ fact198 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact200 : TopologyByExample.CountableHomeomorphismGroup Unit :=
  propLogic1 _ _ fact197 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Unit)))
theorem fact201 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact202 : Finite Unit :=
  propLogic1 _ _ fact197 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact203 : TopologyByExample.FiniteHomeomorphismGroup Unit :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Unit)))
theorem fact204 : TopologyByExample.FinitelyManyOrbitsSpace Unit :=
  propLogic1 _ _ fact197 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (Unit)))
theorem fact205 : TopologyByExample.HomeomorphismFixedPointProperty Unit :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (Unit)))
theorem fact206 : LocallyConnectedSpace Unit :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact207 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (Unit)))
theorem fact208 : TopologyByExample.OpenOrbitsSpace Unit :=
  propLogic1 _ _ fact197 (fun _ ↦ «conditional_rule.subsingleton-implies-open-orbits» (X := (Unit)))
theorem fact209 : TopologyByExample.PunctiformSpace Unit :=
  propLogic48 _ _ _ fact194 fact191 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact210 : SecondCountableTopology Unit :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact211 : TopologicalSpace.SeparableSpace Unit :=
  propLogic0 _ _ fact210 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact212 : TopologyByExample.StronglyLocallyHomogeneousSpace Unit :=
  propLogic1 _ _ fact197 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Unit)))
theorem fact213 : T0Space Unit :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact214 : T2Space Unit :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact215 : T1Space Unit :=
  propLogic1 _ _ fact214 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact216 : TopologyByExample.TorsionHomeomorphismGroup Unit :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Unit)))
theorem fact217 : TotallyDisconnectedSpace Unit :=
  propLogic44 _ _ _ fact195 fact209 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact218 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact219 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact220 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) := TopologyByExample.HomeoGroups.real_not_torsion
theorem fact221 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℝ) :=
  propLogic13 _ _ _ fact219 fact220 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact222 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact223 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact224 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact225 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact226 : PreconnectedSpace ℝ :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact227 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition228 : Nonempty ℝ := by
  have h360 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h360
theorem fact229 : ¬(Subsingleton ℝ) :=
  have _h361 : Nonempty ℝ := condition228
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact230 : ¬(Countable ℝ) :=
  propLogic29 _ _ _ fact222 fact229 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact231 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact232 : ¬(TopologyByExample.CountableHomeomorphismGroup ℝ) :=
  propLogic10 _ _ _ fact231 fact230 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℝ)))
theorem fact233 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact234 : ¬(DiscreteTopology ℝ) :=
  propLogic29 _ _ _ fact226 fact229 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact235 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact236 : ¬(Finite ℝ) :=
  propLogic4 _ _ fact223 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact237 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℝ) :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact238 : TopologyByExample.FinitelyManyOrbitsSpace ℝ :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℝ)))
theorem fact239 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) :=
  propLogic18 _ _ _ fact218 fact229 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℝ)))
theorem fact240 : LocallyCompactSpace ℝ :=
  propLogic44 _ _ _ fact226 fact235 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact241 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact242 : LocallyConnectedSpace ℝ :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact243 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact244 : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_slh
theorem fact245 : TopologyByExample.OpenOrbitsSpace ℝ :=
  propLogic1 _ _ fact244 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ)))
theorem fact246 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact247 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic49 _ _ _ fact235 fact246 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact248 : SecondCountableTopology ℝ :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact249 : T2Space ℝ :=
  propLogic0 _ _ fact233 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact250 : T1Space ℝ :=
  propLogic1 _ _ fact249 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact251 : T0Space ℝ :=
  propLogic1 _ _ fact250 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact252 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact253 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic4 _ _ fact252 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact254 : TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ) := TopologyByExample.HomeoGroups.rightOrderReal_slh
theorem fact255 : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact256 : ¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_compactOpenHomeoGroup
theorem fact257 : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact256 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
theorem fact258 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic20 _ _ _ _ fact254 fact255 fact257 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
theorem fact259 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
theorem fact260 : ¬(CountablyCompactSpace (Topology.WithUpper ℝ)) :=
  have h407 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h407
  have h408 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h407
    exact (inferInstance))
  let : Nonempty ℝ := h408
  have h409 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h409
  have h410 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h411 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h407
    let h_nonempty := h408
    let h_no_bot := h409
    let h_embeds_in_reals := h410
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h407
    let h_nonempty := h408
    let h_no_bot := h409
    let h_embeds_in_reals := h410
    let h_countable_coinitial := h411
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact261 : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
theorem fact262 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_cdh
theorem fact263 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogic3 _ _ _ fact254 fact262 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (Topology.WithUpper ℝ)))
theorem fact264 : SecondCountableTopology (Topology.WithUpper ℝ) :=
  have h419 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  (by
    let X := ℝ
    let h_embeds_in_reals := h419
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact265 : TopologyByExample.SigmaLocallyFiniteBase (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (Topology.WithUpper ℝ)))
theorem fact266 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℝ)) :=
  have h423 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h423
  have h424 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h423
    exact (inferInstance))
  let : Nonempty ℝ := h424
  have h425 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h425
  have h426 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h427 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h423
    let h_nonempty := h424
    let h_no_bot := h425
    let h_embeds_in_reals := h426
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h423
    let h_nonempty := h424
    let h_no_bot := h425
    let h_embeds_in_reals := h426
    let h_countable_coinitial := h427
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact267 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact266 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℝ)))
theorem fact268 : ¬(RegularSpace (Topology.WithUpper ℝ)) :=
  propLogic17 _ _ _ fact265 fact267 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem fact269 : ¬(CompletelyRegularSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℝ)))
theorem fact270 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact259 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact271 : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact270 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
theorem fact272 : ¬(Countable (Topology.WithUpper ℝ)) := TopologyByExample.CardinalitySpaceCoverage.rightOrderReals_not_countable
theorem fact273 : TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact254 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℝ)))
theorem fact274 : TopologyByExample.HomogeneousSpace (Topology.WithUpper ℝ) :=
  propLogic7 _ _ _ fact273 fact271 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Topology.WithUpper ℝ)))
theorem fact275 : ¬(TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic10 _ _ _ fact274 fact272 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (Topology.WithUpper ℝ)))
theorem fact276 : ¬(Finite (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact272 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Topology.WithUpper ℝ)))
theorem fact277 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_torsion
theorem fact278 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact277 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℝ)))
theorem fact279 : TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact274 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Topology.WithUpper ℝ)))
theorem fact280 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact281 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_hfpp
theorem fact282 : PreirreducibleSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℝ)))
theorem fact283 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℝ)))
theorem fact284 : ∀ s : Set (Topology.WithUpper ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic1 _ _ fact283 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (Topology.WithUpper ℝ)))
theorem fact285 : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.local_arc
theorem fact286 : LocallyPathConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact287 : WeaklyLocallyCompactSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem fact288 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogic17 _ _ _ fact287 fact263 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Topology.WithUpper ℝ)))
theorem fact289 : ¬(TopologyByExample.RigidSpace (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact256 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
theorem fact290 : ¬(Subsingleton (Topology.WithUpper ℝ)) :=
  have h462 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h462
  (by
    let X := ℝ
    let h_nontrivial := h462
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact291 : ¬(T1Space (Topology.WithUpper ℝ)) :=
  propLogic23 _ _ _ fact284 fact260 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
theorem fact292 : ¬(T2Space (Topology.WithUpper ℝ)) :=
  propLogic22 _ _ _ fact282 fact290 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℝ)))
theorem fact293 : ¬(TotallySeparatedSpace (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpper ℝ)))
theorem fact294 : TopologyByExample.AlmostDiscreteSpace Prop := TopologyByExample.sierpinski_almost
theorem fact295 : T0Space Prop := inferInstance
theorem fact296 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact297 : ¬(R0Space Prop) :=
  propLogic28 _ _ _ fact295 fact296 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact298 : ¬(RegularSpace Prop) :=
  propLogic4 _ _ fact297 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact299 : ¬(CompletelyRegularSpace Prop) :=
  propLogic2 _ _ fact298 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact300 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact301 : PreconnectedSpace Prop :=
  propLogic1 _ _ fact300 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact302 : ¬(DiscreteTopology Prop) :=
  propLogic11 _ _ fact294 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (Prop)))
theorem fact303 : Finite Prop := inferInstance
theorem fact304 : TopologyByExample.FinitelyManyOrbitsSpace Prop :=
  propLogic0 _ _ fact294 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (Prop)))
theorem fact305 : ¬(T2Space Prop) :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact306 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic2 _ _ fact305 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact307 : ¬(TopologyByExample.OpenOrbitsSpace Prop) :=
  propLogic11 _ _ fact294 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (Prop)))
theorem fact308 : TopologyByExample.RigidSpace Prop := TopologyByExample.HomeoGroups.sierpinski_rigid
theorem fact309 : TopologyByExample.ScatteredSpace Prop :=
  propLogic0 _ _ fact294 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (Prop)))
theorem fact310 : SecondCountableTopology Prop :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact311 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop) :=
  propLogic4 _ _ fact307 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Prop)))
theorem fact312 : ¬(TotallySeparatedSpace Prop) :=
  propLogic4 _ _ fact305 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared01
