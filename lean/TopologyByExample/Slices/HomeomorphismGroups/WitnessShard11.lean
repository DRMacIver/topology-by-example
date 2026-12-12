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
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofiniteRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLayeredSpace
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RefinementOrder
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSphereRP2
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.ReciprocalSubsets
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
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev sp0 := (Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)
private noncomputable abbrev sp1 := (Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)
private noncomputable abbrev sp2 := (TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)
private noncomputable abbrev sp3 := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogic137 _ _ _ Shared01.fact146 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic137 _ _ _ Shared01.fact138 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic137 _ _ _ Shared01.fact136 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic137 _ _ _ Shared01.fact127 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic137 _ _ _ Shared01.fact153 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5 : Nonempty ℕ := by
  have h13 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h13
  have h12 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h13
    exact (inferInstance))
  exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty unitInterval := by
  have h15 : Nonempty unitInterval := inferInstance
  exact h15
private theorem fact7 : TopologyByExample.CompactOpenHomeoGroup (ℕ ⊕ unitInterval) :=
  have _h14 : Nonempty ℕ := condition5
  have _h16 : Nonempty unitInterval := condition6
  propLogic207 _ _ _ _ _ Shared03.fact203 Shared01.fact131 Shared02.fact225 Shared02.fact234 («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have _h19 : Nonempty ℕ := condition5
  have _h20 : Nonempty unitInterval := condition6
  propLogic208 _ _ _ _ _ Shared01.fact156 Shared02.fact242 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact9 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic13 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact10 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h26 : Nonempty ℕ := condition5
  have _h27 : Nonempty unitInterval := condition6
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact11 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic138 _ _ _ Shared02.fact243 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact12 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic85 _ _ _ fact10 fact11 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℕ ⊕ unitInterval)) (h2 := h2))
private theorem fact13 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic138 _ _ _ Shared02.fact229 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact14 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic79 _ _ _ fact10 fact13 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ ⊕ unitInterval)) (h2 := h2))
private theorem fact15 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ ⊕ unitInterval) :=
  propLogic48 _ _ _ Shared01.fact140 Shared02.fact231 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact16 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ ⊕ unitInterval)) :=
  propLogic138 _ _ _ Shared02.fact237 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact17 : TopologyByExample.HomeomorphismFixedPointProperty (ℕ ⊕ unitInterval) :=
  have _h41 : Nonempty ℕ := condition5
  have _h42 : Nonempty unitInterval := condition6
  propLogic209 _ _ _ _ Shared03.fact203 Shared02.fact235 Shared02.fact234 («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact18 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic7 _ _ fact16 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ ⊕ unitInterval)))
private theorem fact19 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic210 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact149 Shared02.fact240 Shared03.fact203 Shared02.fact234 Shared02.fact228 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic13 _ _ fact9 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact21 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic196 _ _ _ Shared03.fact216 Shared02.fact232 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact22 : T2Space (ℕ ⊕ unitInterval) :=
  propLogic196 _ _ _ Shared03.fact215 Shared02.fact224 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact23 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic160 _ _ _ Shared03.fact205 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact24 : TopologicalSpace.MetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic196 _ _ _ Shared03.fact214 Shared02.fact223 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact25 : ¬(Finite (ℕ ⊕ unitInterval)) :=
  propLogic160 _ _ _ Shared03.fact204 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact26 : T0Space (ℕ ⊕ unitInterval) :=
  propLogic196 _ _ _ Shared03.fact212 Shared02.fact241 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact27 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic102 _ _ _ Shared01.fact146 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic102 _ _ _ Shared01.fact138 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact29 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic102 _ _ _ Shared01.fact136 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact30 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic102 _ _ _ Shared01.fact127 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact31 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic102 _ _ _ Shared01.fact153 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact32 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic34 _ _ _ Shared00.fact232 Shared00.fact235 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty ℝ := by
  have h75 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h75
private theorem fact34 : TopologyByExample.CompactOpenHomeoGroup ((ℝ) ⊕ (ℕ)) :=
  have _h76 : Nonempty ℝ := condition33
  have _h77 : Nonempty ℕ := condition5
  propLogic126 _ _ _ _ _ Shared03.fact203 Shared00.fact224 Shared01.fact131 fact32 («conditional_rule.sum-nd-compact-open» (X := (ℝ)) (Y := (ℕ)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  have _h80 : Nonempty ℝ := condition33
  have _h81 : Nonempty ℕ := condition5
  propLogic150 _ _ _ _ _ Shared00.fact254 Shared01.fact156 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic13 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact37 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h87 : Nonempty ℝ := condition33
  have _h88 : Nonempty ℕ := condition5
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact38 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic94 _ _ _ Shared00.fact255 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ)))
private theorem fact39 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic85 _ _ _ fact37 fact38 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℝ) ⊕ (ℕ))) (h2 := h2))
private theorem fact40 : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ))) :=
  propLogic94 _ _ _ Shared00.fact235 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ)))
private theorem fact41 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic79 _ _ _ fact37 fact40 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((ℝ) ⊕ (ℕ))) (h2 := h2))
private theorem fact42 : TopologyByExample.FinitelyManyOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic38 _ _ _ Shared00.fact239 Shared01.fact140 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem fact43 : TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic95 _ _ _ Shared00.fact246 Shared01.fact145 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem fact44 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ) ⊕ (ℕ))) :=
  propLogic106 _ _ _ Shared00.fact240 Shared01.fact141 («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact45 : TopologyByExample.StronglyLocallyHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic38 _ _ _ Shared00.fact245 Shared01.fact144 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact46 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
private theorem fact47 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic38 _ _ _ fact46 Shared01.fact135 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ))) :=
  propLogic13 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact49 : T1Space ((ℝ) ⊕ (ℕ)) :=
  propLogic95 _ _ _ Shared00.fact252 Shared03.fact216 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ)))
private theorem fact50 : T2Space ((ℝ) ⊕ (ℕ)) :=
  propLogic95 _ _ _ Shared00.fact251 Shared03.fact215 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℕ)))
private theorem fact51 : ¬(CompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic105 _ _ _ Shared03.fact205 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact52 : TopologicalSpace.MetrizableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic95 _ _ _ Shared00.fact244 Shared03.fact214 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℕ)))
private theorem fact53 : ¬(Finite ((ℝ) ⊕ (ℕ))) :=
  propLogic105 _ _ _ Shared03.fact204 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℕ)))
private theorem fact54 : T0Space ((ℝ) ⊕ (ℕ)) :=
  propLogic95 _ _ _ Shared00.fact253 Shared03.fact212 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℕ)))
private theorem fact55 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit)) :=
  propLogic137 _ _ _ Shared00.fact248 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact56 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic137 _ _ _ Shared00.fact238 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact57 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic137 _ _ _ Shared00.fact233 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact58 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic137 _ _ _ Shared00.fact221 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact59 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic137 _ _ _ Shared00.fact220 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition60 : Nonempty Unit := by
  have h133 : Nonempty Unit := inferInstance
  exact h133
private theorem fact61 : TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ Unit) :=
  have _h132 : Nonempty ℝ := condition33
  have _h134 : Nonempty Unit := condition60
  propLogic207 _ _ _ _ _ Shared00.fact164 Shared00.fact224 Shared00.fact162 fact32 («conditional_rule.sum-nd-compact-open» (X := (ℝ)) (Y := (Unit)))
private theorem fact62 : ¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit)) :=
  have _h137 : Nonempty ℝ := condition33
  have _h138 : Nonempty Unit := condition60
  propLogic150 _ _ _ _ _ Shared00.fact254 Shared00.fact183 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact63 : ¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic13 _ _ fact62 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact64 : ¬(PreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h144 : Nonempty ℝ := condition33
  have _h145 : Nonempty Unit := condition60
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact65 : ¬(TotallySeparatedSpace (ℝ ⊕ Unit)) :=
  propLogic160 _ _ _ Shared00.fact255 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (Unit)))
private theorem fact66 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic85 _ _ _ fact64 fact65 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℝ ⊕ Unit)) (h2 := h2))
private theorem fact67 : ¬(DiscreteTopology (ℝ ⊕ Unit)) :=
  propLogic160 _ _ _ Shared00.fact235 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (Unit)))
private theorem fact68 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic79 _ _ _ fact64 fact67 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℝ ⊕ Unit)) (h2 := h2))
private theorem fact69 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ Unit) :=
  propLogic48 _ _ _ Shared00.fact239 Shared00.fact170 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (Unit)))
private theorem fact70 : TopologyByExample.OpenOrbitsSpace (ℝ ⊕ Unit) :=
  propLogic196 _ _ _ Shared00.fact246 Shared00.fact174 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (Unit)))
private theorem fact71 : TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ Unit) :=
  have _h159 : Nonempty ℝ := condition33
  have _h160 : Nonempty Unit := condition60
  propLogic209 _ _ _ _ Shared00.fact164 Shared00.fact171 fact32 («conditional_rule.sum-nd-hfpp-right» (X := (ℝ)) (Y := (Unit)))
private theorem fact72 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic48 _ _ _ Shared00.fact245 Shared00.fact178 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact73 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic48 _ _ _ fact46 Shared00.fact165 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact74 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit)) :=
  propLogic13 _ _ fact63 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact75 : T1Space (ℝ ⊕ Unit) :=
  propLogic196 _ _ _ Shared00.fact252 Shared00.fact181 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (Unit)))
private theorem fact76 : T2Space (ℝ ⊕ Unit) :=
  propLogic196 _ _ _ Shared00.fact251 Shared00.fact180 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (Unit)))
private theorem fact77 : ¬(CompactSpace (ℝ ⊕ Unit)) :=
  propLogic160 _ _ _ Shared00.fact223 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact78 : TopologicalSpace.MetrizableSpace (ℝ ⊕ Unit) :=
  propLogic196 _ _ _ Shared00.fact244 Shared00.fact173 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (Unit)))
private theorem fact79 : ¬(Finite (ℝ ⊕ Unit)) :=
  propLogic160 _ _ _ Shared00.fact237 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (Unit)))
private theorem fact80 : T0Space (ℝ ⊕ Unit) :=
  propLogic196 _ _ _ Shared00.fact253 Shared00.fact179 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (Unit)))
private theorem fact81 : TopologyByExample.StronglyTwoHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_stronglyTwoHomogeneous
private theorem fact82 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℝ) :=
  propLogic211 _ _ _ _ Shared00.fact250 fact46 Shared00.fact235 (fun _ _ _ ↦ «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := (ℝ)))
private theorem fact83 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic31 _ _ Shared02.fact200 («conditional_rule.closed-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact84 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic31 _ _ Shared02.fact191 («conditional_rule.closed-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact85 : TopologyByExample.CountableHomeomorphismGroup (sp4) :=
  propLogic33 _ _ Shared02.fact187 («conditional_rule.closed-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact86 : TopologyByExample.AbelianHomeomorphismGroup (sp4) :=
  propLogic33 _ _ Shared02.fact177 («conditional_rule.closed-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact87 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic31 _ _ Shared02.fact190 («conditional_rule.closed-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact88 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  propLogic31 _ _ Shared02.fact179 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition89 : Nonempty TopologyByExample.RightOrderIntegers := by
  have h195 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  exact h195
private theorem fact90 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h196 : Nonempty TopologyByExample.RightOrderIntegers := condition89
  propLogic139 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact91 : T0Space (sp4) :=
  propLogic33 _ _ Shared02.fact180 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact92 : ¬(T1Space (sp4)) :=
  have _h202 : Nonempty TopologyByExample.RightOrderIntegers := condition89
  propLogic83 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact93 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic2 _ _ _ fact91 fact92 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp4)))
private theorem fact94 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact93 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp4)))
private theorem fact95 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact90 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact96 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic33 _ _ Shared02.fact194 («conditional_rule.closed-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact97 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  have _h212 : Nonempty TopologyByExample.RightOrderIntegers := condition89
  propLogic140 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact98 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  propLogic26 _ («conditional_rule.closed-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact99 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact97 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact100 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h219 : Nonempty TopologyByExample.RightOrderIntegers := condition89
  propLogic83 _ («conditional_rule.closed-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact101 : ¬(T2Space (sp4)) :=
  have _h223 : Nonempty TopologyByExample.RightOrderIntegers := condition89
  propLogic83 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact102 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic2 _ _ _ fact91 fact101 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp4)))
private theorem fact103 : ¬(CompactSpace (sp4)) :=
  propLogic31 _ _ Shared02.fact178 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact104 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact105 : PreconnectedSpace (sp4) :=
  propLogic14 _ _ fact104 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact106 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic13 _ _ fact101 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp4)))
private theorem fact107 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h236 : Nonempty TopologyByExample.RightOrderIntegers := condition89
  propLogic83 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact108 : ¬(DiscreteTopology (sp4)) :=
  propLogic13 _ _ fact107 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp4)))
private theorem fact109 : ¬(Finite (sp4)) :=
  propLogic31 _ _ Shared02.fact189 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact110 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic31 _ _ Shared02.fact200 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact111 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic31 _ _ Shared02.fact191 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact112 : TopologyByExample.CountableHomeomorphismGroup (sp5) :=
  propLogic33 _ _ Shared02.fact187 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact113 : TopologyByExample.AbelianHomeomorphismGroup (sp5) :=
  propLogic33 _ _ Shared02.fact177 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact114 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic31 _ _ Shared02.fact190 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact115 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic31 _ _ Shared02.fact179 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact116 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h254 : Nonempty TopologyByExample.RightOrderIntegers := condition89
  propLogic139 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact117 : T0Space (sp5) :=
  propLogic33 _ _ Shared02.fact180 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact118 : ¬(T1Space (sp5)) :=
  have _h260 : Nonempty TopologyByExample.RightOrderIntegers := condition89
  propLogic83 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact119 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic2 _ _ _ fact117 fact118 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp5)))
private theorem fact120 : ¬(DiscreteTopology (sp5)) :=
  have _h265 : Nonempty TopologyByExample.RightOrderIntegers := condition89
  propLogic83 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact121 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic149 _ _ _ _ fact113 fact117 fact120 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (sp5)))
private theorem fact122 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact116 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact123 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic33 _ _ Shared02.fact194 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact124 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  have _h273 : Nonempty TopologyByExample.RightOrderIntegers := condition89
  propLogic140 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact125 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  propLogic26 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact126 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact124 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact127 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h280 : Nonempty TopologyByExample.RightOrderIntegers := condition89
  propLogic183 _ _ Shared02.fact201 («conditional_rule.open-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact128 : ¬(CompletelyRegularSpace (sp5)) :=
  have _h284 : Nonempty TopologyByExample.RightOrderIntegers := condition89
  propLogic83 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact129 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic13 _ _ fact128 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact130 : ¬(T2Space (sp5)) :=
  have _h288 : Nonempty TopologyByExample.RightOrderIntegers := condition89
  propLogic83 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact131 : CompactSpace (sp5) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact132 : PreconnectedSpace (sp5) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact133 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h295 : Nonempty TopologyByExample.RightOrderIntegers := condition89
  propLogic83 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact134 : ¬(Finite (sp5)) :=
  propLogic31 _ _ Shared02.fact189 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact135 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ _ Shared02.fact180 Shared02.fact181 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact136 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic7 _ _ fact135 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact137 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic149 _ _ _ _ Shared02.fact177 Shared02.fact180 Shared02.fact188 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact138 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RightOrderIntegers) :=
  propLogic62 _ _ _ Shared02.fact192 Shared02.fact179 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact139 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic102 _ _ _ Shared01.fact30 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact140 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ Shared01.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact141 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ Shared01.fact22 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact142 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ Shared01.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact143 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic92 _ _ _ Shared00.fact274 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact144 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealProjectivePlane :=
  propLogic28 _ _ _ Shared00.fact257 Shared00.fact272 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition145 : Nontrivial TopologyByExample.RealProjectivePlane := by
  have h320 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  exact h320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition146 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h322 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h322
private theorem fact147 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h321 : Nontrivial TopologyByExample.RealProjectivePlane := condition145
  have _h323 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition146
  propLogic103 _ _ _ _ _ Shared00.fact259 Shared01.fact35 fact144 Shared01.fact10 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact148 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h326 : Nontrivial TopologyByExample.RealProjectivePlane := condition145
  have _h327 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition146
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact259 Shared01.fact35 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact149 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic13 _ _ fact148 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition150 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h333 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h333
private theorem fact151 : ¬(PreconnectedSpace (sp2)) :=
  have _h334 : Nonempty TopologyByExample.RealProjectivePlane := condition150
  have _h335 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition146
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact152 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic94 _ _ _ Shared00.fact276 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact153 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic85 _ _ _ fact151 fact152 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact154 : ¬(DiscreteTopology (sp2)) :=
  propLogic105 _ _ _ Shared01.fact23 («conditional_rule.sum-discrete» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact155 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic79 _ _ _ fact151 fact154 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact156 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic38 _ _ _ Shared00.fact263 Shared01.fact25 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact157 : TopologyByExample.OpenOrbitsSpace (sp2) :=
  propLogic95 _ _ _ Shared00.fact269 Shared01.fact29 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact158 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h349 : Nontrivial TopologyByExample.RealProjectivePlane := condition145
  have _h350 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition146
  propLogic100 _ _ _ _ Shared00.fact259 Shared01.fact35 Shared00.fact266 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact159 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) :=
  propLogic38 _ _ _ Shared00.fact268 Shared01.fact31 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact160 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic38 _ _ _ Shared00.fact260 Shared01.fact21 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact161 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic13 _ _ fact149 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact162 : T1Space (sp2) :=
  propLogic95 _ _ _ Shared00.fact273 Shared01.fact32 («conditional_rule.sum-t1» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact163 : T2Space (sp2) :=
  propLogic95 _ _ _ Shared00.fact272 Shared01.fact2 («conditional_rule.sum-t2» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact164 : CompactSpace (sp2) :=
  propLogic95 _ _ _ Shared00.fact257 Shared01.fact1 («conditional_rule.sum-compact» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact165 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic105 _ _ _ Shared01.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact166 : ¬(Finite (sp2)) :=
  propLogic105 _ _ _ Shared01.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact167 : T0Space (sp2) :=
  propLogic95 _ _ _ Shared00.fact271 Shared01.fact33 («conditional_rule.sum-t0» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact168 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic2 _ _ _ Shared00.fact256 Shared00.fact274 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact169 : ¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane) :=
  propLogic7 _ _ fact168 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact170 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic13 _ _ Shared00.fact274 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact171 : ¬(Countable TopologyByExample.RealProjectivePlane) :=
  propLogic13 _ _ Shared00.fact265 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact172 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic34 _ _ _ Shared00.fact262 fact171 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact173 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic212 _ _ _ _ _ Shared00.fact259 Shared00.fact257 Shared00.fact272 Shared00.fact268 (fun _ _ _ _ ↦ «conditional_rule.compact-connected-t2-slh-implies-strongly-2-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact174 : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) := TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
private theorem fact175 : ¬(DiscreteTopology TopologyByExample.RealProjectivePlane) :=
  propLogic13 _ _ fact174 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact176 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RealProjectivePlane) :=
  propLogic72 _ _ _ _ Shared00.fact257 Shared00.fact267 fact175 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact177 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
private theorem fact178 : ¬(Subsingleton TopologyByExample.RealProjectivePlane) :=
  have _h388 : Nonempty TopologyByExample.RealProjectivePlane := condition150
  propLogic7 _ _ fact177 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact179 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane) :=
  propLogic45 _ _ _ Shared00.fact266 fact178 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact180 : ¬(Finite TopologyByExample.RealProjectivePlane) := TopologyByExample.RealProjectivePlane.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : ¬(TopologyByExample.RigidSpace (sp3)) := by
  have h392 : (((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-rigid» (X := X) : ((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h391 : ¬(TopologyByExample.RigidSpace (sp3)) := propLogic25 (TopologyByExample.RigidSpace (sp3)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact225 h392
  exact h391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := by
  have h394 : (((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-finite-homeomorphism-group» (X := X) : ((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h393 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := propLogic25 (TopologyByExample.FiniteHomeomorphismGroup (sp3)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact218 h394
  exact h393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) := by
  have h396 : (((TopologyByExample.CountableHomeomorphismGroup (sp3)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-countable-homeomorphism-group» (X := X) : ((TopologyByExample.CountableHomeomorphismGroup (sp3)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h395 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) := propLogic25 (TopologyByExample.CountableHomeomorphismGroup (sp3)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact212 h396
  exact h395
private theorem fact184 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := TopologyByExample.Spaces.RealLayeredSpace.refined_abelian
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
  have h398 : (((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-torsion-homeomorphism-group» (X := X) : ((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h397 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := propLogic25 (TopologyByExample.TorsionHomeomorphismGroup (sp3)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact227 h398
  exact h397
private theorem fact186 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := TopologyByExample.Spaces.RealLayeredSpace.refined_not_cog
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : TopologyByExample.HomogeneousSpace (sp3) := by
  have h400 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.cofinite-refinement-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp3))
  have h399 : TopologyByExample.HomogeneousSpace (sp3) := propLogic14 (TopologyByExample.HomogeneousSpace (sp3)) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact208 h400
  exact h399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := by
  have h402 : (TopologyByExample.BihomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp3))
  have h401 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := propLogic30 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.TorsionHomeomorphismGroup (sp3)) fact184 fact185 h402
  exact h401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := by
  have h404 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp3) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp3))
  have h403 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := propLogic7 (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) fact188 h404
  exact h403
private theorem fact190 : TopologyByExample.UniquelyHomogeneousSpace (sp3) := TopologyByExample.Spaces.RealLayeredSpace.refined_unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := by
  have h406 : (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.cofinite-refinement-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp3))
  have h405 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := propLogic14 (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact219 h406
  exact h405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : TopologyByExample.OpenOrbitsSpace (sp3) := by
  have h408 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace (sp3)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.cofinite-refinement-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp3))
  have h407 : TopologyByExample.OpenOrbitsSpace (sp3) := propLogic14 (TopologyByExample.OpenOrbitsSpace (sp3)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact209 h408
  exact h407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := by
  have h410 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-homeomorphism-fixed-point-property» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h409 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := propLogic25 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact221 h410
  exact h409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : T1Space (sp3) := by
  have h414 : (((T1Space (sp3)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-t1» (X := X) : ((T1Space (sp3))))
  have h413 : T1Space (sp3) := propLogic26 (T1Space (sp3)) h414
  exact h413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : T0Space (sp3) := by
  have h415 : (T1Space (sp3)) → (T0Space (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : T1Space (sp3) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp3))
  have h412 : T0Space (sp3) := propLogic14 (T0Space (sp3)) (T1Space (sp3)) fact194 h415
  exact h412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(DiscreteTopology (sp3)) := by
  have h417 : (DiscreteTopology (sp3)) → (TopologyByExample.CompactOpenHomeoGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : DiscreteTopology (sp3) := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup (sp3))
  have h416 : ¬(DiscreteTopology (sp3)) := propLogic7 (TopologyByExample.CompactOpenHomeoGroup (sp3)) (DiscreteTopology (sp3)) fact186 h417
  exact h416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := by
  have h418 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (T0Space (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    let : T0Space (sp3) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h411 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := propLogic149 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (DiscreteTopology (sp3)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) (T0Space (sp3)) fact184 fact195 fact196 h418
  exact h411
private theorem fact198 : TopologicalSpace.SeparableSpace (sp3) := TopologyByExample.Spaces.RealLayeredSpace.refined_separable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := by
  have h420 : (TopologicalSpace.SeparableSpace (sp3)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace (sp3) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (sp3) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h3
    exact («conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h419 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := propLogic22 (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (DiscreteTopology (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) fact198 fact190 fact196 h420
  exact h419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := by
  have h422 : (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) → (TopologyByExample.CompactOpenHomeoGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) := h2
    exact («conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup (sp3))
  have h421 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := propLogic62 (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) (TopologyByExample.CompactOpenHomeoGroup (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) fact190 fact186 h422
  exact h421
private theorem fact201 : PreirreducibleSpace (sp3) := TopologyByExample.Spaces.RealLayeredSpace.refined_hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(Subsingleton (sp3)) := by
  have h425 : ((Subsingleton (sp3)) ↔ (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-subsingleton» (X := X) : (Subsingleton (sp3)) ↔ (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X))
  have h424 : ¬(Subsingleton (sp3)) := propLogic31 (Subsingleton (sp3)) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact220 h425
  exact h424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(T2Space (sp3)) := by
  have h426 : (PreirreducibleSpace (sp3)) → (T2Space (sp3)) → (Subsingleton (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : PreirreducibleSpace (sp3) := h1
    let : T2Space (sp3) := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton (sp3))
  have h423 : ¬(T2Space (sp3)) := propLogic60 (PreirreducibleSpace (sp3)) (Subsingleton (sp3)) (T2Space (sp3)) fact201 fact202 h426
  exact h423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(CompactSpace (sp3)) := by
  have h428 : ((CompactSpace (sp3)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-compact» (X := X) : (CompactSpace (sp3)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h427 : ¬(CompactSpace (sp3)) := propLogic31 (CompactSpace (sp3)) (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact216 h428
  exact h427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : TopologyByExample.StronglyConnectedSpace (sp3) := by
  have h431 : (PreirreducibleSpace (sp3)) → (TopologyByExample.StronglyConnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : PreirreducibleSpace (sp3) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp3))
  have h430 : TopologyByExample.StronglyConnectedSpace (sp3) := propLogic1 (PreirreducibleSpace (sp3)) (TopologyByExample.StronglyConnectedSpace (sp3)) fact201 h431
  exact h430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : PreconnectedSpace (sp3) := by
  have h432 : (TopologyByExample.StronglyConnectedSpace (sp3)) → (PreconnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp3) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp3))
  have h429 : PreconnectedSpace (sp3) := propLogic14 (PreconnectedSpace (sp3)) (TopologyByExample.StronglyConnectedSpace (sp3)) fact205 h432
  exact h429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ¬(SecondCountableTopology (sp3)) := by
  have h435 : (((SecondCountableTopology (sp3)) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-second-countable» (X := X) : ((SecondCountableTopology (sp3)) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h434 : ¬(SecondCountableTopology (sp3)) := propLogic25 (SecondCountableTopology (sp3)) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact226 h435
  exact h434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := by
  have h436 : (TopologicalSpace.MetrizableSpace (sp3)) → (TopologicalSpace.SeparableSpace (sp3)) → (SecondCountableTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace (sp3) := h1
    let : TopologicalSpace.SeparableSpace (sp3) := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology (sp3))
  have h433 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := propLogic53 (TopologicalSpace.MetrizableSpace (sp3)) (SecondCountableTopology (sp3)) (TopologicalSpace.SeparableSpace (sp3)) fact198 fact207 h436
  exact h433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(Finite (sp3)) := by
  have h438 : ((Finite (sp3)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-finite» (X := X) : (Finite (sp3)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X))
  have h437 : ¬(Finite (sp3)) := propLogic31 (Finite (sp3)) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact217 h438
  exact h437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h440 : (((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Bool)) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp3)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Bool)) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp3))))
  have h439 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic80 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace Bool) (TopologyByExample.RigidSpace (sp3)) Shared02.fact71 h440
  exact h439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h442 : (((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Bool)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp3)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Bool)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp3))))
  have h441 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic81 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup Bool) (TopologyByExample.FiniteHomeomorphismGroup (sp3)) fact182 h442
  exact h441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := by
  have h444 : (((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Bool)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp3)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Bool)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp3))))
  have h443 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := propLogic81 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup Bool) (TopologyByExample.CountableHomeomorphismGroup (sp3)) fact183 h444
  exact h443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) := by
  have h447 : (TopologyByExample.HomogeneousSpace (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp3) := h1
    let : TopologyByExample.HasIsolatedPoint (sp3) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h446 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) := propLogic34 (DiscreteTopology (sp3)) (TopologyByExample.HasIsolatedPoint (sp3)) (TopologyByExample.HomogeneousSpace (sp3)) fact187 fact196 h447
  exact h446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition214 : Nonempty Bool := by
  have h449 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h449
  have h448 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h449
    exact (inferInstance))
  exact h448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition215 : Nonempty (sp3) := by
  have h451 : Nonempty (sp3) := ⟨⟨⟨0, 0⟩⟩⟩
  exact h451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := by
  have h450 : Nonempty Bool := condition214
  have h452 : Nonempty (sp3) := condition215
  have h453 : (((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp0)))) := by
    clear * - h450 h452
    let X : Type _ := Bool
    let Y : Type _ := sp3
    let : Nonempty Bool := h450
    let : Nonempty (sp3) := h452
    exact («conditional_rule.sum-dn-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp0))))
  have h445 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := propLogic123 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup Bool) (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (DiscreteTopology Bool) (TopologyByExample.HasIsolatedPoint (sp3)) Shared03.fact35 Shared02.fact49 fact184 fact213 h453
  exact h445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := by
  have h455 : (((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup Bool)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup Bool)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3))))
  have h454 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := propLogic81 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup Bool) (TopologyByExample.TorsionHomeomorphismGroup (sp3)) fact185 h455
  exact h454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := by
  have h457 : (((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup Bool)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup (sp3)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup Bool)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup (sp3))))
  have h456 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := propLogic81 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup Bool) (TopologyByExample.CompactOpenHomeoGroup (sp3)) fact186 h457
  exact h456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : LocallyConnectedSpace (sp3) := by
  have h461 : (PreirreducibleSpace (sp3)) → (LocallyConnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : PreirreducibleSpace (sp3) := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace (sp3))
  have h460 : LocallyConnectedSpace (sp3) := propLogic1 (PreirreducibleSpace (sp3)) (LocallyConnectedSpace (sp3)) fact201 h461
  exact h460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : ¬(TotallyDisconnectedSpace (sp3)) := by
  have h462 : (LocallyConnectedSpace (sp3)) → (TotallyDisconnectedSpace (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : LocallyConnectedSpace (sp3) := h1
    let : TotallyDisconnectedSpace (sp3) := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h459 : ¬(TotallyDisconnectedSpace (sp3)) := propLogic42 (DiscreteTopology (sp3)) (LocallyConnectedSpace (sp3)) (TotallyDisconnectedSpace (sp3)) fact219 fact196 h462
  exact h459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h463 : Nonempty Bool := condition214
  have h464 : Nonempty (sp3) := condition215
  have h465 : (((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp3))) ∧ ((LocallyCompactSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp3))) ∧ ((TotallyDisconnectedSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Bool))) := by
    clear * - h463 h464
    let X : Type _ := Bool
    let Y : Type _ := sp3
    let : Nonempty Bool := h463
    let : Nonempty (sp3) := h464
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp3))) ∧ ((LocallyCompactSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp3))) ∧ ((TotallyDisconnectedSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Bool)))
  have h458 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic213 (TopologyByExample.HomogeneousSpace (sp0)) (LocallyCompactSpace Bool) (LocallyCompactSpace (sp3)) (TotallyDisconnectedSpace Bool) (TotallyDisconnectedSpace (sp3)) Shared03.fact76 fact220 h465
  exact h458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h467 : (TopologyByExample.BihomogeneousSpace (sp0)) → (TopologyByExample.HomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp0))
  have h466 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic13 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact221 h467
  exact h466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(PreconnectedSpace (sp0)) := by
  have h470 : Nonempty Bool := condition214
  have h471 : Nonempty (sp3) := condition215
  have h472 : (((PreconnectedSpace (sp0)) → False)) := by
    clear * - h470 h471
    let X : Type _ := Bool
    let Y : Type _ := sp3
    let : Nonempty Bool := h470
    let : Nonempty (sp3) := h471
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp0)) → False))
  have h469 : ¬(PreconnectedSpace (sp0)) := propLogic83 (PreconnectedSpace (sp0)) h472
  exact h469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(TotallySeparatedSpace (sp3)) := by
  have h475 : (TotallySeparatedSpace (sp3)) → (T2Space (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TotallySeparatedSpace (sp3) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (sp3))
  have h474 : ¬(TotallySeparatedSpace (sp3)) := propLogic7 (T2Space (sp3)) (TotallySeparatedSpace (sp3)) fact203 h475
  exact h474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(TotallySeparatedSpace (sp0)) := by
  have h476 : ((TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace Bool) ∧ (TotallySeparatedSpace (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace Bool) ∧ (TotallySeparatedSpace (sp3)))
  have h473 : ¬(TotallySeparatedSpace (sp0)) := propLogic84 (TotallySeparatedSpace (sp0)) (TotallySeparatedSpace Bool) (TotallySeparatedSpace (sp3)) fact224 h476
  exact h473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h477 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (TotallySeparatedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp0))
  have h468 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic85 (PreconnectedSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) (TotallySeparatedSpace (sp0)) fact223 fact225 h477
  exact h468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ¬(DiscreteTopology (sp0)) := by
  have h480 : ((DiscreteTopology (sp0)) ↔ (DiscreteTopology Bool) ∧ (DiscreteTopology (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp0)) ↔ (DiscreteTopology Bool) ∧ (DiscreteTopology (sp3)))
  have h479 : ¬(DiscreteTopology (sp0)) := propLogic84 (DiscreteTopology (sp0)) (DiscreteTopology Bool) (DiscreteTopology (sp3)) fact196 h480
  exact h479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h481 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp0))
  have h478 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic79 (PreconnectedSpace (sp0)) (DiscreteTopology (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact223 fact227 h481
  exact h478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h483 : (TopologyByExample.FinitelyManyOrbitsSpace Bool) → (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace Bool := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp0))
  have h482 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic29 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace Bool) (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) Shared02.fact64 fact191 h483
  exact h482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : TopologyByExample.OpenOrbitsSpace (sp0) := by
  have h485 : ((TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace (sp3)))
  have h484 : TopologyByExample.OpenOrbitsSpace (sp0) := propLogic89 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.OpenOrbitsSpace Bool) (TopologyByExample.OpenOrbitsSpace (sp3)) Shared02.fact70 fact192 h485
  exact h484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) := by
  have h487 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty Bool) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp3)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty Bool) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp3))))
  have h486 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) := propLogic88 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (TopologyByExample.HomeomorphismFixedPointProperty Bool) (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) Shared03.fact57 fact193 h487
  exact h486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : T0Space (sp0) := by
  have h490 : ((T0Space (sp0)) ↔ (T0Space Bool) ∧ (T0Space (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp0)) ↔ (T0Space Bool) ∧ (T0Space (sp3)))
  have h489 : T0Space (sp0) := propLogic89 (T0Space (sp0)) (T0Space Bool) (T0Space (sp3)) Shared03.fact37 fact195 h490
  exact h489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h491 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (T0Space (sp0)) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp0) := h2
    let : T0Space (sp0) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp0))
  have h488 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic149 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (DiscreteTopology (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) (T0Space (sp0)) fact216 fact232 fact227 h491
  exact h488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h493 : (((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Bool)) ∧ ((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (sp3))) ∧ ((DiscreteTopology Bool) → (TopologyByExample.RigidSpace Bool) → (TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.RigidSpace (sp0))) ∧ ((TopologyByExample.HasIsolatedPoint Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology (sp3))) ∧ ((TopologyByExample.HasIsolatedPoint (sp3)) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology Bool))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-discrete-crowded-symmetry» (X := X) (Y := Y) : ((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Bool)) ∧ ((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (sp3))) ∧ ((DiscreteTopology Bool) → (TopologyByExample.RigidSpace Bool) → (TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.RigidSpace (sp0))) ∧ ((TopologyByExample.HasIsolatedPoint Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology (sp3))) ∧ ((TopologyByExample.HasIsolatedPoint (sp3)) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology Bool)))
  have h492 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic214 (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace Bool) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (DiscreteTopology Bool) (DiscreteTopology (sp3)) (TopologyByExample.HasIsolatedPoint Bool) (TopologyByExample.HasIsolatedPoint (sp3)) (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace Bool) (TopologyByExample.RigidSpace (sp3)) (TopologicalSpace.SeparableSpace Bool) (TopologicalSpace.SeparableSpace (sp3)) Shared02.fact74 fact198 Shared03.fact35 fact213 fact199 h493
  exact h492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : ¬(TopologyByExample.FunctionallyHausdorffSpace (sp3)) := by
  have h498 : (TopologyByExample.StronglyConnectedSpace (sp3)) → (TopologyByExample.FunctionallyHausdorffSpace (sp3)) → (Subsingleton (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (sp3) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (sp3) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (sp3))
  have h497 : ¬(TopologyByExample.FunctionallyHausdorffSpace (sp3)) := propLogic2 (TopologyByExample.FunctionallyHausdorffSpace (sp3)) (TopologyByExample.StronglyConnectedSpace (sp3)) (Subsingleton (sp3)) fact205 fact202 h498
  exact h497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(CompletelyRegularSpace (sp3)) := by
  have h499 : (CompletelyRegularSpace (sp3)) → (T0Space (sp3)) → (TopologyByExample.FunctionallyHausdorffSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : CompletelyRegularSpace (sp3) := h1
    let : T0Space (sp3) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (sp3))
  have h496 : ¬(CompletelyRegularSpace (sp3)) := propLogic53 (CompletelyRegularSpace (sp3)) (TopologyByExample.FunctionallyHausdorffSpace (sp3)) (T0Space (sp3)) fact195 fact235 h499
  exact h496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : ¬(CompletelyRegularSpace (sp0)) := by
  have h500 : ((CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace Bool) ∧ (CompletelyRegularSpace (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace Bool) ∧ (CompletelyRegularSpace (sp3)))
  have h495 : ¬(CompletelyRegularSpace (sp0)) := propLogic84 (CompletelyRegularSpace (sp0)) (CompletelyRegularSpace Bool) (CompletelyRegularSpace (sp3)) fact236 h500
  exact h495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h501 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (CompletelyRegularSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp0))
  have h494 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (CompletelyRegularSpace (sp0)) fact237 h501
  exact h494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : T1Space (sp0) := by
  have h503 : ((T1Space (sp0)) ↔ (T1Space Bool) ∧ (T1Space (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp0)) ↔ (T1Space Bool) ∧ (T1Space (sp3)))
  have h502 : T1Space (sp0) := propLogic89 (T1Space (sp0)) (T1Space Bool) (T1Space (sp3)) Shared03.fact72 fact194 h503
  exact h502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(T2Space (sp0)) := by
  have h505 : ((T2Space (sp0)) ↔ (T2Space Bool) ∧ (T2Space (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp0)) ↔ (T2Space Bool) ∧ (T2Space (sp3)))
  have h504 : ¬(T2Space (sp0)) := propLogic84 (T2Space (sp0)) (T2Space Bool) (T2Space (sp3)) fact203 h505
  exact h504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(CompactSpace (sp0)) := by
  have h507 : ((CompactSpace (sp0)) ↔ (CompactSpace Bool) ∧ (CompactSpace (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp0)) ↔ (CompactSpace Bool) ∧ (CompactSpace (sp3)))
  have h506 : ¬(CompactSpace (sp0)) := propLogic84 (CompactSpace (sp0)) (CompactSpace Bool) (CompactSpace (sp3)) fact204 h507
  exact h506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h509 : ((TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace Bool) ∧ (TopologicalSpace.MetrizableSpace (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace Bool) ∧ (TopologicalSpace.MetrizableSpace (sp3)))
  have h508 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic84 (TopologicalSpace.MetrizableSpace (sp0)) (TopologicalSpace.MetrizableSpace Bool) (TopologicalSpace.MetrizableSpace (sp3)) fact208 h509
  exact h508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(Finite (sp0)) := by
  have h511 : ((Finite (sp0)) ↔ (Finite Bool) ∧ (Finite (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp0)) ↔ (Finite Bool) ∧ (Finite (sp3)))
  have h510 : ¬(Finite (sp0)) := propLogic84 (Finite (sp0)) (Finite Bool) (Finite (sp3)) fact209 h511
  exact h510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h513 : (((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace Unit)) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (sp3)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace Unit)) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (sp3))))
  have h512 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic102 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (sp3)) (TopologyByExample.RigidSpace Unit) fact181 h513
  exact h512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h515 : (((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (sp3)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (sp3))))
  have h514 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic102 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (sp3)) (TopologyByExample.FiniteHomeomorphismGroup Unit) fact182 h515
  exact h514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := by
  have h517 : (((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup Unit)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (sp3)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup Unit)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (sp3))))
  have h516 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := propLogic102 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup (sp3)) (TopologyByExample.CountableHomeomorphismGroup Unit) fact183 h517
  exact h516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := by
  have h519 : Nonempty Unit := condition60
  have h520 : Nonempty (sp3) := condition215
  have h521 : (((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp1)))) := by
    clear * - h519 h520
    let X : Type _ := Unit
    let Y : Type _ := sp3
    let : Nonempty Unit := h519
    let : Nonempty (sp3) := h520
    exact («conditional_rule.sum-dn-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp1))))
  have h518 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := propLogic126 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.AbelianHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp3)) Shared00.fact164 Shared00.fact158 fact184 fact213 h521
  exact h518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h523 : (((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup Unit)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup Unit)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3))))
  have h522 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic102 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp3)) (TopologyByExample.TorsionHomeomorphismGroup Unit) fact185 h523
  exact h522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := by
  have h525 : (((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup Unit)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (sp3)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup Unit)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (sp3))))
  have h524 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := propLogic102 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup (sp3)) (TopologyByExample.CompactOpenHomeoGroup Unit) fact186 h525
  exact h524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h527 : Nonempty Unit := condition60
  have h528 : Nonempty (sp3) := condition215
  have h529 : (((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (LocallyCompactSpace (sp3))) ∧ ((LocallyCompactSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp1)) → (LocallyCompactSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (TotallyDisconnectedSpace (sp3))) ∧ ((TotallyDisconnectedSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp1)) → (TotallyDisconnectedSpace Unit))) := by
    clear * - h527 h528
    let X : Type _ := Unit
    let Y : Type _ := sp3
    let : Nonempty Unit := h527
    let : Nonempty (sp3) := h528
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (LocallyCompactSpace (sp3))) ∧ ((LocallyCompactSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp1)) → (LocallyCompactSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (TotallyDisconnectedSpace (sp3))) ∧ ((TotallyDisconnectedSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp1)) → (TotallyDisconnectedSpace Unit)))
  have h526 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic208 (TopologyByExample.HomogeneousSpace (sp1)) (LocallyCompactSpace (sp3)) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace (sp3)) (TotallyDisconnectedSpace Unit) Shared00.fact183 fact220 h529
  exact h526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h531 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp1))
  have h530 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic13 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact250 h531
  exact h530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(PreconnectedSpace (sp1)) := by
  have h534 : Nonempty Unit := condition60
  have h535 : Nonempty (sp3) := condition215
  have h536 : (((PreconnectedSpace (sp1)) → False)) := by
    clear * - h534 h535
    let X : Type _ := Unit
    let Y : Type _ := sp3
    let : Nonempty Unit := h534
    let : Nonempty (sp3) := h535
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp1)) → False))
  have h533 : ¬(PreconnectedSpace (sp1)) := propLogic83 (PreconnectedSpace (sp1)) h536
  exact h533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(TotallySeparatedSpace (sp1)) := by
  have h538 : ((TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace Unit) ∧ (TotallySeparatedSpace (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace Unit) ∧ (TotallySeparatedSpace (sp3)))
  have h537 : ¬(TotallySeparatedSpace (sp1)) := propLogic105 (TotallySeparatedSpace (sp1)) (TotallySeparatedSpace (sp3)) (TotallySeparatedSpace Unit) fact224 h538
  exact h537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h539 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (TotallySeparatedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp1))
  have h532 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic85 (PreconnectedSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) (TotallySeparatedSpace (sp1)) fact252 fact253 h539
  exact h532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(DiscreteTopology (sp1)) := by
  have h542 : ((DiscreteTopology (sp1)) ↔ (DiscreteTopology Unit) ∧ (DiscreteTopology (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp1)) ↔ (DiscreteTopology Unit) ∧ (DiscreteTopology (sp3)))
  have h541 : ¬(DiscreteTopology (sp1)) := propLogic105 (DiscreteTopology (sp1)) (DiscreteTopology (sp3)) (DiscreteTopology Unit) fact196 h542
  exact h541
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h543 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp1))
  have h540 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic79 (PreconnectedSpace (sp1)) (DiscreteTopology (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact252 fact255 h543
  exact h540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h545 : (TopologyByExample.FinitelyManyOrbitsSpace Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace Unit := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp1))
  have h544 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic38 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) (TopologyByExample.FinitelyManyOrbitsSpace Unit) Shared00.fact170 fact191 h545
  exact h544
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : TopologyByExample.OpenOrbitsSpace (sp1) := by
  have h547 : ((TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace (sp3)))
  have h546 : TopologyByExample.OpenOrbitsSpace (sp1) := propLogic95 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp3)) (TopologyByExample.OpenOrbitsSpace Unit) Shared00.fact174 fact192 h547
  exact h546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := by
  have h549 : Nonempty Unit := condition60
  have h550 : Nonempty (sp3) := condition215
  have h551 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp1)))) := by
    clear * - h549 h550
    let X : Type _ := Unit
    let Y : Type _ := sp3
    let : Nonempty Unit := h549
    let : Nonempty (sp3) := h550
    exact («conditional_rule.sum-dn-hfpp-left» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp1))))
  have h548 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := propLogic97 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp3)) (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared00.fact164 Shared00.fact171 fact213 h551
  exact h548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : T0Space (sp1) := by
  have h554 : ((T0Space (sp1)) ↔ (T0Space Unit) ∧ (T0Space (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp1)) ↔ (T0Space Unit) ∧ (T0Space (sp3)))
  have h553 : T0Space (sp1) := propLogic95 (T0Space (sp1)) (T0Space (sp3)) (T0Space Unit) Shared00.fact179 fact195 h554
  exact h553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h555 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (T0Space (sp1)) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h2
    let : T0Space (sp1) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp1))
  have h552 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic149 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (DiscreteTopology (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) (T0Space (sp1)) fact247 fact260 fact255 h555
  exact h552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h557 : (((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Unit)) ∧ ((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (sp3))) ∧ ((DiscreteTopology Unit) → (TopologyByExample.RigidSpace Unit) → (TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.RigidSpace (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (DiscreteTopology (sp3))) ∧ ((TopologyByExample.HasIsolatedPoint (sp3)) → (TopologyByExample.HomogeneousSpace (sp1)) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-discrete-crowded-symmetry» (X := X) (Y := Y) : ((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Unit)) ∧ ((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (sp3))) ∧ ((DiscreteTopology Unit) → (TopologyByExample.RigidSpace Unit) → (TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.RigidSpace (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (DiscreteTopology (sp3))) ∧ ((TopologyByExample.HasIsolatedPoint (sp3)) → (TopologyByExample.HomogeneousSpace (sp1)) → (DiscreteTopology Unit)))
  have h556 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic215 (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (TopologyByExample.CountableDenseHomogeneousSpace Unit) (DiscreteTopology (sp3)) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp3)) (TopologyByExample.HasIsolatedPoint Unit) (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (sp3)) (TopologyByExample.RigidSpace Unit) (TopologicalSpace.SeparableSpace (sp3)) (TopologicalSpace.SeparableSpace Unit) Shared00.fact177 fact198 Shared00.fact164 fact213 fact199 h557
  exact h556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ¬(CompletelyRegularSpace (sp1)) := by
  have h560 : ((CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace Unit) ∧ (CompletelyRegularSpace (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace Unit) ∧ (CompletelyRegularSpace (sp3)))
  have h559 : ¬(CompletelyRegularSpace (sp1)) := propLogic105 (CompletelyRegularSpace (sp1)) (CompletelyRegularSpace (sp3)) (CompletelyRegularSpace Unit) fact236 h560
  exact h559
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h561 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (CompletelyRegularSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp1))
  have h558 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (CompletelyRegularSpace (sp1)) fact263 h561
  exact h558
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : T1Space (sp1) := by
  have h563 : ((T1Space (sp1)) ↔ (T1Space Unit) ∧ (T1Space (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp1)) ↔ (T1Space Unit) ∧ (T1Space (sp3)))
  have h562 : T1Space (sp1) := propLogic95 (T1Space (sp1)) (T1Space (sp3)) (T1Space Unit) Shared00.fact181 fact194 h563
  exact h562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ¬(T2Space (sp1)) := by
  have h565 : ((T2Space (sp1)) ↔ (T2Space Unit) ∧ (T2Space (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp1)) ↔ (T2Space Unit) ∧ (T2Space (sp3)))
  have h564 : ¬(T2Space (sp1)) := propLogic105 (T2Space (sp1)) (T2Space (sp3)) (T2Space Unit) fact203 h565
  exact h564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : ¬(CompactSpace (sp1)) := by
  have h567 : ((CompactSpace (sp1)) ↔ (CompactSpace Unit) ∧ (CompactSpace (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp1)) ↔ (CompactSpace Unit) ∧ (CompactSpace (sp3)))
  have h566 : ¬(CompactSpace (sp1)) := propLogic105 (CompactSpace (sp1)) (CompactSpace (sp3)) (CompactSpace Unit) fact204 h567
  exact h566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h569 : ((TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace Unit) ∧ (TopologicalSpace.MetrizableSpace (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace Unit) ∧ (TopologicalSpace.MetrizableSpace (sp3)))
  have h568 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic105 (TopologicalSpace.MetrizableSpace (sp1)) (TopologicalSpace.MetrizableSpace (sp3)) (TopologicalSpace.MetrizableSpace Unit) fact208 h569
  exact h568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : ¬(Finite (sp1)) := by
  have h571 : ((Finite (sp1)) ↔ (Finite Unit) ∧ (Finite (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp1)) ↔ (Finite Unit) ∧ (Finite (sp3)))
  have h570 : ¬(Finite (sp1)) := propLogic105 (Finite (sp1)) (Finite (sp3)) (Finite Unit) fact209 h571
  exact h570
-- 00000100001010001100100: reciprocal-sequence-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval))) ∧ (T1Space (ℕ ⊕ unitInterval)) ∧ (T2Space (ℕ ⊕ unitInterval)) ∧ (¬(CompactSpace (ℕ ⊕ unitInterval))) ∧ (¬(PreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (TopologicalSpace.MetrizableSpace (ℕ ⊕ unitInterval)) ∧ (¬(DiscreteTopology (ℕ ⊕ unitInterval))) ∧ (¬(Finite (ℕ ⊕ unitInterval))) := ⟨fact0, fact1, fact2, fact3, fact4, fact7, fact8, fact9, fact12, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact10, fact24, fact13, fact25⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (ℕ ⊕ unitInterval) = (fun i ↦ (1250336 : Nat).testBit i.val) :=
  Core.mk_realises 1250336 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact7) (dec_false fact8) (dec_false fact9) (dec_false fact12) (dec_false fact14) (dec_true fact15) (dec_false fact16) (dec_true fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_true fact21) (dec_true fact22) (dec_false fact23) (dec_false fact10) (dec_true fact24) (dec_false fact13) (dec_false fact25)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1250336 : Nat).testBit i.val) :=
  ⟨(ℕ ⊕ unitInterval), inferInstance, fact26, realises13⟩
-- 00000100001101101100100: sum(real-line, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ)))) ∧ (T1Space ((ℝ) ⊕ (ℕ))) ∧ (T2Space ((ℝ) ⊕ (ℕ))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ)))) ∧ (¬(Finite ((ℝ) ⊕ (ℕ)))) := ⟨fact27, fact28, fact29, fact30, fact31, fact34, fact35, fact36, fact39, fact41, fact42, fact43, fact44, fact45, fact47, fact48, fact49, fact50, fact51, fact37, fact52, fact40, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((ℝ) ⊕ (ℕ)) = (fun i ↦ (1272864 : Nat).testBit i.val) :=
  Core.mk_realises 1272864 (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_true fact34) (dec_false fact35) (dec_false fact36) (dec_false fact39) (dec_false fact41) (dec_true fact42) (dec_true fact43) (dec_false fact44) (dec_true fact45) (dec_true fact47) (dec_false fact48) (dec_true fact49) (dec_true fact50) (dec_false fact51) (dec_false fact37) (dec_true fact52) (dec_false fact40) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1272864 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ)), inferInstance, fact54, realises17⟩
-- 00000100001111101100100: real-line-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.OpenOrbitsSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ Unit)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit))) ∧ (T1Space (ℝ ⊕ Unit)) ∧ (T2Space (ℝ ⊕ Unit)) ∧ (¬(CompactSpace (ℝ ⊕ Unit))) ∧ (¬(PreconnectedSpace (ℝ ⊕ Unit))) ∧ (TopologicalSpace.MetrizableSpace (ℝ ⊕ Unit)) ∧ (¬(DiscreteTopology (ℝ ⊕ Unit))) ∧ (¬(Finite (ℝ ⊕ Unit))) := ⟨fact55, fact56, fact57, fact58, fact59, fact61, fact62, fact63, fact66, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact64, fact78, fact67, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (ℝ ⊕ Unit) = (fun i ↦ (1276960 : Nat).testBit i.val) :=
  Core.mk_realises 1276960 (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_false fact66) (dec_false fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_false fact74) (dec_true fact75) (dec_true fact76) (dec_false fact77) (dec_false fact64) (dec_true fact78) (dec_false fact67) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1276960 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ Unit), inferInstance, fact80, realises19⟩
-- 00000111101101111101100: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(TopologyByExample.RigidSpace ℝ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℝ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℝ) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℝ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℝ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℝ) ∧ (TopologyByExample.OpenOrbitsSpace ℝ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (T1Space ℝ) ∧ (T2Space ℝ) ∧ (¬(CompactSpace ℝ)) ∧ (PreconnectedSpace ℝ) ∧ (TopologicalSpace.MetrizableSpace ℝ) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(Finite ℝ)) := ⟨Shared00.fact248, Shared00.fact238, Shared00.fact233, Shared00.fact221, Shared00.fact220, Shared00.fact224, Shared00.fact232, Shared00.fact219, fact81, fact82, Shared00.fact239, Shared00.fact246, Shared00.fact240, Shared00.fact245, fact46, Shared00.fact218, Shared00.fact252, Shared00.fact251, Shared00.fact223, Shared00.fact227, Shared00.fact244, Shared00.fact235, Shared00.fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow (ℝ) = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  Core.mk_realises 1830368 (dec_false Shared00.fact248) (dec_false Shared00.fact238) (dec_false Shared00.fact233) (dec_false Shared00.fact221) (dec_false Shared00.fact220) (dec_true Shared00.fact224) (dec_true Shared00.fact232) (dec_true Shared00.fact219) (dec_true fact81) (dec_false fact82) (dec_true Shared00.fact239) (dec_true Shared00.fact246) (dec_false Shared00.fact240) (dec_true Shared00.fact245) (dec_true fact46) (dec_true Shared00.fact218) (dec_true Shared00.fact252) (dec_true Shared00.fact251) (dec_false Shared00.fact223) (dec_true Shared00.fact227) (dec_true Shared00.fact244) (dec_false Shared00.fact235) (dec_false Shared00.fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, Shared00.fact253, realises27⟩
-- 00110000001010000001000: closed-extension(right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) := ⟨fact83, fact84, fact85, fact86, fact87, fact88, fact90, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact102, fact92, fact101, fact103, fact105, fact106, fact108, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (529420 : Nat).testBit i.val) :=
  Core.mk_realises 529420 (dec_false fact83) (dec_false fact84) (dec_true fact85) (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact90) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_false fact102) (dec_false fact92) (dec_false fact101) (dec_false fact103) (dec_true fact105) (dec_false fact106) (dec_false fact108) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529420 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)), inferInstance, fact91, realises30⟩
-- 00110000001010000011000: open-extension(right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) := ⟨fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact119, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact129, fact118, fact130, fact131, fact132, fact133, fact120, fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (791564 : Nat).testBit i.val) :=
  Core.mk_realises 791564 (dec_false fact110) (dec_false fact111) (dec_true fact112) (dec_true fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact119) (dec_false fact121) (dec_false fact122) (dec_true fact123) (dec_false fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_false fact129) (dec_false fact118) (dec_false fact130) (dec_true fact131) (dec_true fact132) (dec_false fact133) (dec_false fact120) (dec_false fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791564 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)), inferInstance, fact117, realises31⟩
-- 00110010011100000001000: right-order-integers
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RightOrderIntegers)) ∧ (¬(T1Space TopologyByExample.RightOrderIntegers)) ∧ (¬(T2Space TopologyByExample.RightOrderIntegers)) ∧ (¬(CompactSpace TopologyByExample.RightOrderIntegers)) ∧ (PreconnectedSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(DiscreteTopology TopologyByExample.RightOrderIntegers)) ∧ (¬(Finite TopologyByExample.RightOrderIntegers)) := ⟨Shared02.fact200, Shared02.fact191, Shared02.fact187, Shared02.fact177, Shared02.fact190, Shared02.fact179, Shared02.fact193, fact135, fact136, Shared02.fact192, Shared02.fact194, Shared02.fact199, Shared02.fact196, fact137, Shared02.fact186, fact138, Shared02.fact181, Shared02.fact197, Shared02.fact178, Shared02.fact185, Shared02.fact198, Shared02.fact188, Shared02.fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (TopologyByExample.RightOrderIntegers) = (fun i ↦ (527948 : Nat).testBit i.val) :=
  Core.mk_realises 527948 (dec_false Shared02.fact200) (dec_false Shared02.fact191) (dec_true Shared02.fact187) (dec_true Shared02.fact177) (dec_false Shared02.fact190) (dec_false Shared02.fact179) (dec_true Shared02.fact193) (dec_false fact135) (dec_false fact136) (dec_true Shared02.fact192) (dec_true Shared02.fact194) (dec_true Shared02.fact199) (dec_false Shared02.fact196) (dec_false fact137) (dec_false Shared02.fact186) (dec_false fact138) (dec_false Shared02.fact181) (dec_false Shared02.fact197) (dec_false Shared02.fact178) (dec_true Shared02.fact185) (dec_false Shared02.fact198) (dec_false Shared02.fact188) (dec_false Shared02.fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527948 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RightOrderIntegers), inferInstance, Shared02.fact180, realises32⟩
-- 00000100001111101110000: sum(real-projective-plane, cantor-cube-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (T1Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T2Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (CompactSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(Finite ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) := ⟨fact139, fact140, fact141, fact142, fact143, fact147, fact148, fact149, fact153, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact151, fact165, fact154, fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)) = (fun i ↦ (490528 : Nat).testBit i.val) :=
  Core.mk_realises 490528 (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_true fact147) (dec_false fact148) (dec_false fact149) (dec_false fact153) (dec_false fact155) (dec_true fact156) (dec_true fact157) (dec_true fact158) (dec_true fact159) (dec_true fact160) (dec_false fact161) (dec_true fact162) (dec_true fact163) (dec_true fact164) (dec_false fact151) (dec_false fact165) (dec_false fact154) (dec_false fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (490528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)), inferInstance, fact167, realises73⟩
-- 00000111101111101111100: real-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane)) ∧ (T1Space TopologyByExample.RealProjectivePlane) ∧ (T2Space TopologyByExample.RealProjectivePlane) ∧ (CompactSpace TopologyByExample.RealProjectivePlane) ∧ (PreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane) ∧ (¬(DiscreteTopology TopologyByExample.RealProjectivePlane)) ∧ (¬(Finite TopologyByExample.RealProjectivePlane)) := ⟨fact169, fact170, fact172, fact168, Shared00.fact274, fact144, Shared00.fact262, Shared00.fact256, fact173, fact176, Shared00.fact263, Shared00.fact269, Shared00.fact266, Shared00.fact268, Shared00.fact260, fact179, Shared00.fact273, Shared00.fact272, Shared00.fact257, Shared00.fact259, Shared00.fact267, fact175, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (TopologyByExample.RealProjectivePlane) = (fun i ↦ (2063840 : Nat).testBit i.val) :=
  Core.mk_realises 2063840 (dec_false fact169) (dec_false fact170) (dec_false fact172) (dec_false fact168) (dec_false Shared00.fact274) (dec_true fact144) (dec_true Shared00.fact262) (dec_true Shared00.fact256) (dec_true fact173) (dec_false fact176) (dec_true Shared00.fact263) (dec_true Shared00.fact269) (dec_true Shared00.fact266) (dec_true Shared00.fact268) (dec_true Shared00.fact260) (dec_false fact179) (dec_true Shared00.fact273) (dec_true Shared00.fact272) (dec_true Shared00.fact257) (dec_true Shared00.fact259) (dec_true Shared00.fact267) (dec_false fact175) (dec_false fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2063840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealProjectivePlane), inferInstance, Shared00.fact271, realises74⟩
-- 00010010011100001001000: refined-real-layers
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (PreconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := ⟨fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact197, fact199, fact200, fact194, fact203, fact204, fact206, fact208, fact196, fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) = (fun i ↦ (593480 : Nat).testBit i.val) :=
  Core.mk_realises 593480 (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_true fact184) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_false fact188) (dec_false fact189) (dec_true fact190) (dec_true fact191) (dec_true fact192) (dec_false fact193) (dec_false fact197) (dec_false fact199) (dec_false fact200) (dec_true fact194) (dec_false fact203) (dec_false fact204) (dec_true fact206) (dec_false fact208) (dec_false fact196) (dec_false fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (593480 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X), inferInstance, fact195, realises77⟩
-- 00010000001100001000000: sum(finite-discrete, refined-real-layers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(T2Space ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(CompactSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨fact210, fact211, fact212, fact216, fact217, fact218, fact221, fact222, fact226, fact228, fact229, fact230, fact231, fact233, fact234, fact238, fact239, fact240, fact241, fact223, fact242, fact227, fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (68616 : Nat).testBit i.val) :=
  Core.mk_realises 68616 (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact221) (dec_false fact222) (dec_false fact226) (dec_false fact228) (dec_true fact229) (dec_true fact230) (dec_false fact231) (dec_false fact233) (dec_false fact234) (dec_false fact238) (dec_true fact239) (dec_false fact240) (dec_false fact241) (dec_false fact223) (dec_false fact242) (dec_false fact227) (dec_false fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68616 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, fact232, realises157⟩
-- 00010000001110001000000: sum(one-point-space, refined-real-layers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(T2Space ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact254, fact256, fact257, fact258, fact259, fact261, fact262, fact264, fact265, fact266, fact267, fact252, fact268, fact255, fact269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (72712 : Nat).testBit i.val) :=
  Core.mk_realises 72712 (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact254) (dec_false fact256) (dec_true fact257) (dec_true fact258) (dec_true fact259) (dec_false fact261) (dec_false fact262) (dec_false fact264) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_false fact252) (dec_false fact268) (dec_false fact255) (dec_false fact269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (72712 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, fact260, realises170⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
